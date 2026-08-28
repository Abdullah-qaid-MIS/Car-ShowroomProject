<?php
require_once 'db.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'GET') {
    if (isset($_GET['id'])) {
        $stmt = $db->prepare("SELECT * FROM suppliers WHERE id = ?");
        $stmt->execute([$_GET['id']]);
        echo json_encode($stmt->fetch());
    } else {
        $stmt = $db->query("SELECT * FROM suppliers ORDER BY created_at DESC");
        echo json_encode($stmt->fetchAll());
    }
} elseif ($method === 'POST') {
    $data = json_decode(file_get_contents('php://input'), true);
    
    if (isset($data['id'])) {
        try {
            $stmt = $db->prepare("UPDATE suppliers SET name=?, company_name=?, phone=?, email=?, address=? WHERE id=?");
            $stmt->execute([
                $data['name'], $data['company_name'], $data['phone'], $data['email'], 
                $data['address'], $data['id']
            ]);
            echo json_encode(["success" => true]);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(["error" => $e->getMessage()]);
        }
    } else {
        try {
            $stmt = $db->prepare("INSERT INTO suppliers (name, company_name, phone, email, address) VALUES (?, ?, ?, ?, ?)");
            $stmt->execute([
                $data['name'], $data['company_name'], $data['phone'], $data['email'], 
                $data['address']
            ]);
            echo json_encode(["success" => true, "id" => $db->lastInsertId()]);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(["error" => $e->getMessage()]);
        }
    }
} elseif ($method === 'DELETE') {
    $id = $_GET['id'];
    $stmt = $db->prepare("DELETE FROM suppliers WHERE id = ?");
    $stmt->execute([$id]);
    echo json_encode(["success" => true]);
}
?>
