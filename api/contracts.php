<?php
require_once 'db.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    if (!$input && !empty($_POST)) {
        $input = $_POST;
    }
    
    $client_id = !empty($input['client_id']) ? $input['client_id'] : null;
    $car_id = !empty($input['car_id']) ? $input['car_id'] : null;
    $sale_date = !empty($input['sale_date']) ? str_replace('T', ' ', $input['sale_date']) : date('Y-m-d H:i:s');
    if (strlen($sale_date) == 16) $sale_date .= ':00'; // Add seconds if missing (YYYY-MM-DD HH:MM)
    $total_price = (float)($input['total'] ?? 0);
    $paid_amount = (float)($input['paid'] ?? 0);
    $remaining_amount = $total_price - $paid_amount;
    $payment_method = $input['payment_method'] ?? 'cash';
    $notes = $input['notes'] ?? '';

    $attachmentPath = null;
    if (isset($_FILES['attachment']) && $_FILES['attachment']['error'] === UPLOAD_ERR_OK) {
        $uploadDir = '../uploads/contracts/';
        if (!is_dir($uploadDir)) {
            mkdir($uploadDir, 0777, true);
        }
        $fileName = time() . '_' . basename($_FILES['attachment']['name']);
        $targetFilePath = $uploadDir . $fileName;
        if (move_uploaded_file($_FILES['attachment']['tmp_name'], $targetFilePath)) {
            $attachmentPath = 'uploads/contracts/' . $fileName;
        }
    }

    $full_contract_data = $input['full_contract_data'] ?? null;
    if (is_array($full_contract_data)) {
        $full_contract_data = json_encode($full_contract_data, JSON_UNESCAPED_UNICODE);
    }

    $contract_id = $input['id'] ?? null;

    try {
        $db->beginTransaction();
        
        if ($contract_id) {
            $stmt = $db->prepare("UPDATE sales_contracts SET client_id=?, car_id=?, sale_date=?, total_price=?, paid_amount=?, remaining_amount=?, payment_method=?, attachment=COALESCE(?, attachment), notes=?, full_contract_data=? WHERE id=?");
            $stmt->execute([$client_id, $car_id, $sale_date, $total_price, $paid_amount, $remaining_amount, $payment_method, $attachmentPath, $notes, $full_contract_data, $contract_id]);
        } else {
            $stmt = $db->prepare("INSERT INTO sales_contracts (client_id, car_id, sale_date, total_price, paid_amount, remaining_amount, payment_method, attachment, notes, full_contract_data) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
            $stmt->execute([$client_id, $car_id, $sale_date, $total_price, $paid_amount, $remaining_amount, $payment_method, $attachmentPath, $notes, $full_contract_data]);
            $contract_id = $db->lastInsertId();
        }

        // Update car status
        if ($car_id) {
            $newStatus = ($payment_method === 'deposit') ? 'pending' : 'sold';
            $updateCar = $db->prepare("UPDATE cars SET status = ? WHERE id = ?");
            $updateCar->execute([$newStatus, $car_id]);
        }

        $db->commit();
        echo json_encode(['id' => $contract_id, 'message' => 'Sales contract completed successfully', 'attachment' => $attachmentPath]);
    } catch (PDOException $e) {
        $db->rollBack();
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} elseif ($method === 'GET') {
    try {
        $stmt = $db->query("
            SELECT sales_contracts.*, clients.name as client_name, clients.phone as client_phone, clients.id_number as id_number, cars.brand as car_brand, cars.model as car_model, cars.color as car_color, cars.plate_number as car_plate, cars.purchase_price as cost_price,
            sales_contracts.total_price as total, sales_contracts.paid_amount as paid, sales_contracts.remaining_amount as remaining,
            sales_contracts.full_contract_data
            FROM sales_contracts 
            LEFT JOIN clients ON sales_contracts.client_id = clients.id
            LEFT JOIN cars ON sales_contracts.car_id = cars.id
            ORDER BY sales_contracts.id DESC
        ");
        $contracts = $stmt->fetchAll();
        foreach ($contracts as &$c) {
            if (empty($c['cost_price']) && !empty($c['full_contract_data'])) {
                $fd = json_decode($c['full_contract_data'], true);
                if (isset($fd['manual_cost']) && $fd['manual_cost'] > 0) {
                    $c['cost_price'] = $fd['manual_cost'];
                }
            }
        }
        echo json_encode($contracts);
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} elseif ($method === 'DELETE') {
    $input = json_decode(file_get_contents('php://input'), true);
    $id = $input['id'] ?? null;
    if (!$id) {
        http_response_code(400);
        echo json_encode(['error' => 'ID is required']);
        exit;
    }
    try {
        $db->beginTransaction();
        
        // Get car_id first to update its status
        $stmtCar = $db->prepare("SELECT car_id FROM sales_contracts WHERE id = ?");
        $stmtCar->execute([$id]);
        $car = $stmtCar->fetch();
        
        if ($car && $car['car_id']) {
            $updateCar = $db->prepare("UPDATE cars SET status = 'available' WHERE id = ?");
            $updateCar->execute([$car['car_id']]);
        }
        
        $stmt = $db->prepare("DELETE FROM sales_contracts WHERE id = ?");
        $stmt->execute([$id]);
        
        $db->commit();
        echo json_encode(['message' => 'Sales contract deleted and car status reverted to available']);
    } catch (PDOException $e) {
        $db->rollBack();
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
}
?>
