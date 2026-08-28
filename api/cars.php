<?php
require_once 'db.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'POST') {
    $id = $_POST['id'] ?? null;
    $brand = $_POST['brand'] ?? null;
    $color = $_POST['color'] ?? null;
    $year = $_POST['year'] ?? null;
    $mileage = !empty($_POST['mileage']) ? $_POST['mileage'] : 0;
    $car_condition = $_POST['car_condition'] ?? 'new';
    $chassis_number = $_POST['chassis_number'] ?? null;
    $model = $_POST['model'] ?? null;
    $plate_number = $_POST['plate_number'] ?? null;
    $purchase_source = $_POST['purchase_source'] ?? null;
    $purchase_date = !empty($_POST['purchase_date']) ? $_POST['purchase_date'] : null;
    $purchase_price = !empty($_POST['purchase_price']) ? $_POST['purchase_price'] : 0;
    $payment_type = $_POST['payment_type'] ?? null;

    $sell_price = !empty($_POST['sell_price']) ? $_POST['sell_price'] : 0;
    
    $image_path = null;
    $uploaded_images = [];
    if (isset($_FILES['images'])) {
        $upload_dir = '../uploads/';
        if (!is_dir($upload_dir)) mkdir($upload_dir, 0777, true);
        if (is_array($_FILES['images']['name'])) {
            for ($i = 0; $i < count($_FILES['images']['name']); $i++) {
                if ($_FILES['images']['error'][$i] === UPLOAD_ERR_OK) {
                    $file_ext = pathinfo($_FILES['images']['name'][$i], PATHINFO_EXTENSION);
                    $file_name = uniqid() . '_' . $i . '.' . $file_ext;
                    move_uploaded_file($_FILES['images']['tmp_name'][$i], $upload_dir . $file_name);
                    $uploaded_images[] = 'uploads/' . $file_name;
                }
            }
        }
    }
    // Fallback for single 'image' input
    if (isset($_FILES['image']) && !is_array($_FILES['image']['name']) && $_FILES['image']['error'] === UPLOAD_ERR_OK) {
        $upload_dir = '../uploads/';
        if (!is_dir($upload_dir)) mkdir($upload_dir, 0777, true);
        $file_ext = pathinfo($_FILES['image']['name'], PATHINFO_EXTENSION);
        $file_name = uniqid() . '.' . $file_ext;
        move_uploaded_file($_FILES['image']['tmp_name'], $upload_dir . $file_name);
        $uploaded_images[] = 'uploads/' . $file_name;
    }
    
    if (count($uploaded_images) > 0) {
        $image_path = json_encode($uploaded_images);
    }

    try {
        if ($id) {
            // Update existing car
            if ($image_path) {
                $stmt = $db->prepare("UPDATE cars SET brand=?, color=?, year=?, mileage=?, car_condition=?, chassis_number=?, model=?, plate_number=?, purchase_source=?, purchase_date=?, purchase_price=?, payment_type=?, sell_price=?, image=? WHERE id=?");
                $stmt->execute([$brand, $color, $year, $mileage, $car_condition, $chassis_number, $model, $plate_number, $purchase_source, $purchase_date, $purchase_price, $payment_type, $sell_price, $image_path, $id]);
            } else {
                $stmt = $db->prepare("UPDATE cars SET brand=?, color=?, year=?, mileage=?, car_condition=?, chassis_number=?, model=?, plate_number=?, purchase_source=?, purchase_date=?, purchase_price=?, payment_type=?, sell_price=? WHERE id=?");
                $stmt->execute([$brand, $color, $year, $mileage, $car_condition, $chassis_number, $model, $plate_number, $purchase_source, $purchase_date, $purchase_price, $payment_type, $sell_price, $id]);
            }
            echo json_encode(['success' => true, 'message' => 'Car updated successfully']);
        } else {
            // Insert new car
            $stmt = $db->prepare("INSERT INTO cars (brand, color, year, mileage, car_condition, chassis_number, model, plate_number, purchase_source, purchase_date, purchase_price, payment_type, sell_price, image, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'available')");
            $stmt->execute([$brand, $color, $year, $mileage, $car_condition, $chassis_number, $model, $plate_number, $purchase_source, $purchase_date, $purchase_price, $payment_type, $sell_price, $image_path]);
            echo json_encode(['id' => $db->lastInsertId(), 'message' => 'Car added to inventory successfully']);
        }
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} elseif ($method === 'GET') {
    try {
        $stmt = $db->query("SELECT * FROM cars ORDER BY id DESC");
        $cars = $stmt->fetchAll();
        echo json_encode($cars);
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => $e->getMessage()]);
    }
} elseif ($method === 'DELETE') {
    $data = json_decode(file_get_contents("php://input"), true);
    $id = $data['id'] ?? null;
    if ($id) {
        try {
            $stmt = $db->prepare("DELETE FROM cars WHERE id = ?");
            $stmt->execute([$id]);
            echo json_encode(['success' => true]);
        } catch (PDOException $e) {
            http_response_code(500);
            echo json_encode(['error' => $e->getMessage()]);
        }
    } else {
        http_response_code(400);
        echo json_encode(['error' => 'Missing ID']);
    }
} else {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
}
?>
