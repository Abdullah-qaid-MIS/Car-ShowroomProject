<?php
require_once 'db.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'POST') {
    $id = $_POST['id'] ?? null;
    $username = $_POST['username'] ?? '';
    $password = $_POST['password'] ?? '';
    $name = $_POST['name'] ?? null;
    $identity_number = $_POST['identity_number'] ?? null;
    $phone = $_POST['phone'] ?? null;
    $email = $_POST['email'] ?? null;
    $job_title = $_POST['job_title'] ?? null;
    $salary = (isset($_POST['salary']) && $_POST['salary'] !== '') ? $_POST['salary'] : 0;
    $hire_date = (!empty($_POST['hire_date'])) ? $_POST['hire_date'] : null;
    $address = $_POST['address'] ?? null;
    $status = $_POST['status'] ?? 'active';
    $role = $_POST['role'] ?? 'employee';

    $image = null;
    if (isset($_FILES['image']) && $_FILES['image']['error'] === UPLOAD_ERR_OK) {
        $uploadDir = '../uploads/';
        if (!is_dir($uploadDir)) mkdir($uploadDir, 0777, true);
        
        $fileName = time() . '_' . basename($_FILES['image']['name']);
        $targetFilePath = $uploadDir . $fileName;
        
        if (move_uploaded_file($_FILES['image']['tmp_name'], $targetFilePath)) {
            $image = 'uploads/' . $fileName;
        }
    }

    try {
        $db->beginTransaction();
        
        if ($id) {
            // Update
            if ($image) {
                if (!empty($password)) {
                    $stmt = $db->prepare("UPDATE employees SET username=?, password=?, name=?, identity_number=?, phone=?, email=?, job_title=?, salary=?, hire_date=?, address=?, status=?, role=?, image=? WHERE id=?");
                    $stmt->execute([$username, $password, $name, $identity_number, $phone, $email, $job_title, $salary, $hire_date, $address, $status, $role, $image, $id]);
                } else {
                    $stmt = $db->prepare("UPDATE employees SET username=?, name=?, identity_number=?, phone=?, email=?, job_title=?, salary=?, hire_date=?, address=?, status=?, role=?, image=? WHERE id=?");
                    $stmt->execute([$username, $name, $identity_number, $phone, $email, $job_title, $salary, $hire_date, $address, $status, $role, $image, $id]);
                }
            } else {
                if (!empty($password)) {
                    $stmt = $db->prepare("UPDATE employees SET username=?, password=?, name=?, identity_number=?, phone=?, email=?, job_title=?, salary=?, hire_date=?, address=?, status=?, role=? WHERE id=?");
                    $stmt->execute([$username, $password, $name, $identity_number, $phone, $email, $job_title, $salary, $hire_date, $address, $status, $role, $id]);
                } else {
                    $stmt = $db->prepare("UPDATE employees SET username=?, name=?, identity_number=?, phone=?, email=?, job_title=?, salary=?, hire_date=?, address=?, status=?, role=? WHERE id=?");
                    $stmt->execute([$username, $name, $identity_number, $phone, $email, $job_title, $salary, $hire_date, $address, $status, $role, $id]);
                }
            }
            $db->commit();
            echo json_encode(['message' => 'Employee updated successfully', 'success' => true]);
        } else {
            // Insert
            $stmt = $db->prepare("INSERT INTO employees (username, password, name, identity_number, phone, email, job_title, salary, hire_date, address, status, role, image) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
            $stmt->execute([$username, $password, $name, $identity_number, $phone, $email, $job_title, $salary, $hire_date, $address, $status, $role, $image]);
            $emp_id = $db->lastInsertId();
            $db->commit();
            echo json_encode(['id' => $emp_id, 'message' => 'Employee added successfully', 'success' => true]);
        }
    } catch (PDOException $e) {
        $db->rollBack();
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} elseif ($method === 'GET') {
    try {
        $stmt = $db->query("SELECT id, username, password, name, identity_number, phone, email, job_title, salary, hire_date, address, image, status, role, created_at FROM employees ORDER BY id DESC");
        $employees = $stmt->fetchAll();
        echo json_encode($employees);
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
    try {
        $stmt = $db->prepare("DELETE FROM employees WHERE id = ?");
        $stmt->execute([$id]);
        echo json_encode(['message' => 'Employee deleted successfully', 'success' => true]);
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
}
?>
