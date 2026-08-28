<?php
require 'db.php';

// Create table if not exists
try {
    $db->exec("CREATE TABLE IF NOT EXISTS transactions (
        id INT AUTO_INCREMENT PRIMARY KEY,
        amount DECIMAL(10,2) NOT NULL,
        type ENUM('income', 'expense') NOT NULL,
        description TEXT,
        payment_method VARCHAR(50) DEFAULT 'cash',
        date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;");
} catch (PDOException $e) {
    // Ignore error if table exists or cannot be created
}

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'GET') {
    try {
        $stmt = $db->query("SELECT * FROM transactions ORDER BY date DESC");
        echo json_encode($stmt->fetchAll());
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} elseif ($method === 'POST') {
    try {
        $data = json_decode(file_get_contents('php://input'), true);
        if (!$data) $data = $_POST;
        
        $amount = $data['amount'] ?? 0;
        $type = $data['type'] ?? 'income';
        $description = $data['description'] ?? '';
        $payment_method = $data['payment_method'] ?? 'cash';
        
        $stmt = $db->prepare("INSERT INTO transactions (amount, type, description, payment_method) VALUES (?, ?, ?, ?)");
        $stmt->execute([$amount, $type, $description, $payment_method]);
        
        echo json_encode(['success' => true, 'id' => $db->lastInsertId()]);
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
}
?>
