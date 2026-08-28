<?php
require_once 'db.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id = $_POST['id'] ?? null;
    $username = $_POST['username'] ?? '';
    $name = $_POST['name'] ?? '';
    $email = $_POST['email'] ?? '';
    $password = $_POST['password'] ?? '';

    if (!$id) {
        http_response_code(400);
        echo json_encode(['error' => 'ID is required']);
        exit;
    }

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
        
        if ($image) {
            if (!empty($password)) {
                $stmt = $db->prepare("UPDATE employees SET username=?, name=?, email=?, password=?, image=? WHERE id=?");
                $stmt->execute([$username, $name, $email, $password, $image, $id]);
            } else {
                $stmt = $db->prepare("UPDATE employees SET username=?, name=?, email=?, image=? WHERE id=?");
                $stmt->execute([$username, $name, $email, $image, $id]);
            }
        } else {
            if (!empty($password)) {
                $stmt = $db->prepare("UPDATE employees SET username=?, name=?, email=?, password=? WHERE id=?");
                $stmt->execute([$username, $name, $email, $password, $id]);
            } else {
                $stmt = $db->prepare("UPDATE employees SET username=?, name=?, email=? WHERE id=?");
                $stmt->execute([$username, $name, $email, $id]);
            }
        }
        
        // Fetch updated user to return
        $stmt = $db->prepare("SELECT id, username, name, email, role, image FROM employees WHERE id=?");
        $stmt->execute([$id]);
        $updatedUser = $stmt->fetch();
        
        $db->commit();
        echo json_encode(['message' => 'Profile updated successfully', 'user' => $updatedUser, 'success' => true]);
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
