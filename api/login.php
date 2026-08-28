<?php
require_once 'db.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'POST') {
    $input = json_decode(file_get_contents('php://input'), true);
    
    $username = $input['username'] ?? null; 
    $password = $input['password'] ?? null;

    if (!$username || !$password) {
        http_response_code(400);
        echo json_encode(['success' => false, 'message' => 'اسم المستخدم وكلمة المرور مطلوبان']);
        exit;
    }

    // 1. Check for initial admin setup
    if ($username === 'abood' && $password === '12345') {
        echo json_encode([
            'success' => true, 
            'user' => [
                'id' => 1, 
                'username' => 'abood', 
                'name' => 'عبدالله', 
                'job_title' => 'مدير', 
                'permissions' => 'cars,contracts,clients,financials,employees,reports,settings',
                'role' => 'admin'
            ]
        ]);
        exit;
    }

    try {
        // 1. Check Employees table
        $stmtEmp = $db->prepare("
            SELECT e.id, e.username, e.name, e.email, e.job_title, e.role, e.image,
            (SELECT GROUP_CONCAT(perm_key) FROM employee_permissions_map WHERE employee_id = e.id) as permissions 
            FROM employees e 
            WHERE e.username = ? AND e.password = ?
        ");
        $stmtEmp->execute([$username, $password]);
        $user = $stmtEmp->fetch();

        if ($user) {
            if (empty($user['role'])) $user['role'] = 'employee';
            echo json_encode(['success' => true, 'user' => $user]);
            exit;
        }



        // 3. Check Clients table (using email or phone as username)
        try {
            $stmtClient = $db->prepare("SELECT id, name, email, phone, client_type FROM clients WHERE (email = ? OR phone = ?) AND password = ?");
            $stmtClient->execute([$username, $username, $password]);
            $client = $stmtClient->fetch();

            if ($client) {
                $client['role'] = 'customer';
                echo json_encode(['success' => true, 'user' => $client]);
                exit;
            }
        } catch (PDOException $e) {
            // Ignore client check if table is missing columns
        }

        http_response_code(401);
        echo json_encode(['success' => false, 'message' => 'اسم المستخدم أو كلمة المرور غير صحيحة']);

    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
}
?>
