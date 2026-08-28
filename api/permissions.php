<?php
require_once 'db.php';

$action = $_GET['action'] ?? '';

if ($action === 'get_employees') {
    $stmt = $db->query("SELECT id, name, username, job_title, role, image FROM employees ORDER BY name ASC");
    echo json_encode($stmt->fetchAll());
    exit;
}

if ($action === 'get_permissions') {
    $employee_id = $_GET['employee_id'] ?? 0;
    $stmt = $db->prepare("SELECT perm_key FROM employee_permissions_map WHERE employee_id = ?");
    $stmt->execute([$employee_id]);
    $perms = $stmt->fetchAll(PDO::FETCH_COLUMN);
    echo json_encode($perms);
    exit;
}

if ($action === 'save_permissions') {
    $data = json_decode(file_get_contents('php://input'), true);
    $employee_id = $data['employee_id'] ?? 0;
    $permissions = $data['permissions'] ?? [];

    if (!$employee_id) {
        echo json_encode(['success' => false, 'error' => 'Employee ID is required']);
        exit;
    }

    $db->beginTransaction();
    try {
        // Delete existing permissions for this employee
        $stmt = $db->prepare("DELETE FROM employee_permissions_map WHERE employee_id = ?");
        $stmt->execute([$employee_id]);

        // Insert new permissions
        if (!empty($permissions)) {
            $stmt = $db->prepare("INSERT INTO employee_permissions_map (employee_id, perm_key) VALUES (?, ?)");
            foreach ($permissions as $perm_key) {
                $stmt->execute([$employee_id, $perm_key]);
            }
        }
        
        $db->commit();
        echo json_encode(['success' => true]);
    } catch (Exception $e) {
        $db->rollBack();
        echo json_encode(['success' => false, 'error' => $e->getMessage()]);
    }
    exit;
}

echo json_encode(['success' => false, 'error' => 'Invalid action']);
?>
