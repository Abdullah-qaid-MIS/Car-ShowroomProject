<?php
require_once 'db.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    if (!$input && !empty($_POST)) {
        $input = $_POST;
    }
    
    $party_id = $input['party_id'] ?? $input['client_id'] ?? null;
    $party_type = $input['party_type'] ?? 'client';
    
    $client_id = ($party_type === 'client') ? $party_id : null;
    $supplier_id = ($party_type === 'supplier') ? $party_id : null;
    
    $car_id = $input['car_id'] ?? null;
    $contract_number = $input['contract_number'] ?? '';
    $purchase_date = $input['purchase_date'] ?? date('Y-m-d H:i:s');
    $total_price = $input['total'] ?? 0;
    $paid_amount = $input['paid'] ?? 0;
    $remaining_amount = $input['remaining'] ?? ($total_price - $paid_amount);
    $payment_method = $input['payment_method'] ?? 'cash';
    $notes = $input['notes'] ?? '';

    $attachmentPath = null;
    if (isset($_FILES['attachment']) && $_FILES['attachment']['error'] === UPLOAD_ERR_OK) {
        $uploadDir = '../uploads/purchases/';
        if (!is_dir($uploadDir)) {
            mkdir($uploadDir, 0777, true);
        }
        $fileName = time() . '_' . basename($_FILES['attachment']['name']);
        $targetFilePath = $uploadDir . $fileName;
        if (move_uploaded_file($_FILES['attachment']['tmp_name'], $targetFilePath)) {
            $attachmentPath = 'uploads/purchases/' . $fileName;
        }
    }

    $full_contract_data = $input['full_contract_data'] ?? null;
    if (is_array($full_contract_data)) {
        $full_contract_data = json_encode($full_contract_data, JSON_UNESCAPED_UNICODE);
    }

    $stmt = $db->prepare("INSERT INTO purchase_contracts (client_id, supplier_id, car_id, contract_number, purchase_date, total_price, paid_amount, remaining_amount, payment_method, attachment, notes, full_contract_data) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
    
    try {
        $db->beginTransaction();
        $stmt->execute([$client_id, $supplier_id, $car_id, $contract_number, $purchase_date, $total_price, $paid_amount, $remaining_amount, $payment_method, $attachmentPath, $notes, $full_contract_data]);
        $contract_id = $db->lastInsertId();

        // Update car status if needed, usually purchases add a car to available status
        if ($car_id) {
            $updateCar = $db->prepare("UPDATE cars SET status = 'available' WHERE id = ?");
            $updateCar->execute([$car_id]);
        }

        $db->commit();
        echo json_encode(['id' => $contract_id, 'message' => 'Purchase contract completed successfully', 'attachment' => $attachmentPath]);
    } catch (PDOException $e) {
        $db->rollBack();
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} elseif ($method === 'GET') {
    try {
        $stmt = $db->query("
            SELECT purchase_contracts.*, COALESCE(clients.name, suppliers.name) as client_name, cars.brand as car_brand, cars.model as car_model, cars.plate_number as car_plate
            FROM purchase_contracts 
            LEFT JOIN clients ON purchase_contracts.client_id = clients.id
            LEFT JOIN suppliers ON purchase_contracts.supplier_id = suppliers.id
            LEFT JOIN cars ON purchase_contracts.car_id = cars.id
            ORDER BY purchase_contracts.id DESC
        ");
        $contracts = $stmt->fetchAll();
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
        $stmt = $db->prepare("DELETE FROM purchase_contracts WHERE id = ?");
        $stmt->execute([$id]);
        echo json_encode(['message' => 'Purchase contract deleted successfully']);
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
}
?>
