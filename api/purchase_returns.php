<?php
require_once 'db.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    if (!$input && !empty($_POST)) {
        $input = $_POST;
    }
    
    $contract_id = $input['contract_id'] ?? null;
    $return_date = $input['return_date'] ?? date('Y-m-d H:i:s');
    $refund_amount = $input['refund_amount'] ?? 0;
    $reason = $input['reason'] ?? '';

    $stmt = $db->prepare("INSERT INTO purchase_returns (contract_id, return_date, refund_amount, reason) VALUES (?, ?, ?, ?)");
    
    try {
        $db->beginTransaction();
        $stmt->execute([$contract_id, $return_date, $refund_amount, $reason]);
        $return_id = $db->lastInsertId();

        // Update car status (maybe to 'sold' or just remove it)
        // Usually purchase return means the car is returned to supplier, so it's no longer in stock
        $stmtContract = $db->prepare("SELECT car_id FROM purchase_contracts WHERE id = ?");
        $stmtContract->execute([$contract_id]);
        $contract = $stmtContract->fetch();
        if ($contract && $contract['car_id']) {
            $updateCar = $db->prepare("UPDATE cars SET status = 'sold' WHERE id = ?"); // Or another status
            $updateCar->execute([$contract['car_id']]);
        }

        $db->commit();
        echo json_encode(['id' => $return_id, 'message' => 'Purchase return processed successfully']);
    } catch (PDOException $e) {
        $db->rollBack();
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} elseif ($method === 'GET') {
    try {
        $stmt = $db->query("
            SELECT purchase_returns.*, purchase_contracts.contract_number, clients.name as client_name
            FROM purchase_returns 
            LEFT JOIN purchase_contracts ON purchase_returns.contract_id = purchase_contracts.id
            LEFT JOIN clients ON purchase_contracts.client_id = clients.id
            ORDER BY purchase_returns.id DESC
        ");
        $returns = $stmt->fetchAll();
        echo json_encode($returns);
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
}
?>
