<?php
require_once 'db.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    
    $name = $input['name'] ?? null;
    $email = $input['email'] ?? null;
    $phone = $input['phone'] ?? null;
    $password = $input['password'] ?? null;

    if (!$name || !$email || !$phone || !$password) {
        http_response_code(400);
        echo json_encode(['success' => false, 'message' => 'جميع الخانات مطلوبة']);
        exit;
    }

    try {
        // Check if email or phone already exists
        $stmtCheck = $db->prepare("SELECT id FROM clients WHERE email = ? OR phone = ?");
        $stmtCheck->execute([$email, $phone]);
        if ($stmtCheck->fetch()) {
            http_response_code(409);
            echo json_encode(['success' => false, 'message' => 'البريد الإلكتروني أو رقم الجوال مسجل مسبقاً']);
            exit;
        }

        $stmtInsert = $db->prepare("INSERT INTO clients (name, email, phone, password, client_type) VALUES (?, ?, ?, ?, ?)");
        $stmtInsert->execute([$name, $email, $phone, $password, 'عليه']);
        $newId = $db->lastInsertId();
        
        echo json_encode([
            'success' => true, 
            'message' => 'تم إنشاء الحساب بنجاح',
            'user' => [
                'id' => $newId, 
                'name' => $name, 
                'email' => $email, 
                'phone' => $phone, 
                'role' => 'customer'
            ]
        ]);
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
}
?>
