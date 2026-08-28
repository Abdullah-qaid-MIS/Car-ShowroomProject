<?php
require_once 'db.php';

$method = $_SERVER['REQUEST_METHOD'];

// Ensure table exists
$db->exec("
    CREATE TABLE IF NOT EXISTS sales_returns (
        id INT AUTO_INCREMENT PRIMARY KEY,
        contract_id INT,
        return_date DATETIME DEFAULT CURRENT_TIMESTAMP,
        refund_amount DECIMAL(10,2),
        reason TEXT,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (contract_id) REFERENCES sales_contracts(id) ON DELETE CASCADE
    )
");

if ($method === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    if (!$input && !empty($_POST)) {
        $input = $_POST;
    }
    
    $contract_id = $input['contract_id'] ?? null;
    $return_date = $input['return_date'] ?? date('Y-m-d H:i:s');
    $refund_amount = $input['refund_amount'] ?? 0;
    $reason = $input['reason'] ?? '';

    if (!$contract_id) {
        http_response_code(400);
        echo json_encode(['error' => 'Contract ID is required']);
        exit;
    }

    $stmt = $db->prepare("INSERT INTO sales_returns (contract_id, return_date, refund_amount, reason) VALUES (?, ?, ?, ?)");
    
    try {
        $db->beginTransaction();
        $stmt->execute([$contract_id, $return_date, $refund_amount, $reason]);
        $return_id = $db->lastInsertId();

        // Update car status back to 'available'
        $stmtContract = $db->prepare("SELECT car_id FROM sales_contracts WHERE id = ?");
        $stmtContract->execute([$contract_id]);
        $contract = $stmtContract->fetch();
        if ($contract && $contract['car_id']) {
            $updateCar = $db->prepare("UPDATE cars SET status = 'available' WHERE id = ?");
            $updateCar->execute([$contract['car_id']]);
        }

        $db->commit();
        echo json_encode(['id' => $return_id, 'message' => 'Sales return processed successfully']);
    } catch (PDOException $e) {
        $db->rollBack();
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} elseif ($method === 'GET') {
    try {
        // Safe query that checks if columns exist or uses fallback
        $stmt = $db->query("
            SELECT sales_returns.*, sales_contracts.id as contract_number, clients.name as client_name,
            cars.brand as car_brand, cars.model as car_model, sales_contracts.full_contract_data
            FROM sales_returns 
            LEFT JOIN sales_contracts ON sales_returns.contract_id = sales_contracts.id
            LEFT JOIN clients ON sales_contracts.client_id = clients.id
            LEFT JOIN cars ON sales_contracts.car_id = cars.id
            ORDER BY sales_returns.id DESC
        ");
        $returns = $stmt->fetchAll();
        foreach ($returns as &$r) {
            if (!empty($r['full_contract_data'])) {
                $fd = json_decode($r['full_contract_data'], true);
                if (empty($r['client_name']) && !empty($fd['manual_client'])) {
                    $r['client_name'] = $fd['manual_client'];
                }
                if (empty($r['car_brand']) && !empty($fd['manual_car'])) {
                    $r['car_brand'] = $fd['manual_car'];
                }
            }
        }
        echo json_encode($returns);
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} elseif ($method === 'DELETE') {
    $id = $_GET['id'] ?? null;
    if (!$id) {
        http_response_code(400);
        echo json_encode(['error' => 'ID is required']);
        exit;
    }
    $stmt = $db->prepare("DELETE FROM sales_returns WHERE id = ?");
    $stmt->execute([$id]);
    echo json_encode(['message' => 'Sales return deleted successfully']);
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
}
?>
