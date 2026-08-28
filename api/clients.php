<?php
require_once 'db.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'POST') {
    $id = $_POST['id'] ?? null;
    $id_number = $_POST['id_number'] ?? null;
    $name = $_POST['name'] ?? null;
    $address = $_POST['address'] ?? null;
    $phone = $_POST['phone'] ?? null;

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

    if ($id) {
        // Update client
        try {
            if ($image) {
                $stmt = $db->prepare("UPDATE clients SET name=?, phone=?, id_number=?, address=?, image=? WHERE id=?");
                $stmt->execute([$name, $phone, $id_number, $address, $image, $id]);
            } elseif (isset($_POST['remove_image']) && $_POST['remove_image'] == '1') {
                $stmt = $db->prepare("UPDATE clients SET name=?, phone=?, id_number=?, address=?, image=NULL WHERE id=?");
                $stmt->execute([$name, $phone, $id_number, $address, $id]);
            } else {
                $stmt = $db->prepare("UPDATE clients SET name=?, phone=?, id_number=?, address=? WHERE id=?");
                $stmt->execute([$name, $phone, $id_number, $address, $id]);
            }
            echo json_encode(['success' => true]);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => $e->getMessage()]);
        }
    } else {
        // Add client
        $stmt = $db->prepare("INSERT INTO clients (id_number, name, address, phone, image) VALUES (?, ?, ?, ?, ?)");
        try {
            $stmt->execute([$id_number, $name, $address, $phone, $image]);
            echo json_encode(['id' => $db->lastInsertId(), 'message' => 'Client added successfully']);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => $e->getMessage()]);
        }
    }
} elseif ($method === 'DELETE') {
    $id = $_GET['id'] ?? null;
    if ($id) {
        try {
            $stmt = $db->prepare("DELETE FROM clients WHERE id=?");
            $stmt->execute([$id]);
            echo json_encode(['success' => true]);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => $e->getMessage()]);
        }
    } else {
        http_response_code(400);
        echo json_encode(['error' => 'Invalid ID']);
    }
} elseif ($method === 'GET') {
    try {
        $stmt = $db->query("SELECT * FROM clients ORDER BY id DESC");
        $clients = $stmt->fetchAll();
        echo json_encode($clients);
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
}
?>
