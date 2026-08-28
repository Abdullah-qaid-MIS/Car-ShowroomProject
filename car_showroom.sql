-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 01, 2026 at 03:01 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `car_showroom`
--

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `id` int(11) NOT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `year` varchar(4) DEFAULT NULL,
  `mileage` int(11) DEFAULT 0,
  `car_condition` enum('new','used') DEFAULT 'new',
  `chassis_number` varchar(100) DEFAULT NULL,
  `model` varchar(100) DEFAULT NULL,
  `plate_number` varchar(50) DEFAULT NULL,
  `purchase_source` varchar(100) DEFAULT NULL,
  `purchase_date` date DEFAULT NULL,
  `purchase_price` decimal(10,2) DEFAULT NULL,
  `payment_type` varchar(50) DEFAULT NULL,
  `sell_price` decimal(10,2) DEFAULT NULL,
  `image` text DEFAULT NULL,
  `status` enum('available','sold','reserved') DEFAULT 'available',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`id`, `brand`, `color`, `year`, `mileage`, `car_condition`, `chassis_number`, `model`, `plate_number`, `purchase_source`, `purchase_date`, `purchase_price`, `payment_type`, `sell_price`, `image`, `status`, `created_at`) VALUES
(1, 'تويوتا', 'أبيض', '2023', 0, 'new', 'CAMRY33280', 'كامري', 'ك م ر 123', 'وكالة تويوتا', '2026-06-08', 25000.00, 'cash', 28000.00, 'uploads/6a2635f7e765d_419.jpg', 'available', '2026-06-08 06:20:59'),
(2, 'تويوتا', 'فضي', '2024', 0, 'new', 'COROLLA14546', 'كورولا', 'ك ر ل 456', 'وكالة تويوتا', '2026-06-08', 20000.00, 'cash', 22000.00, 'uploads/6a2635fca0ad8_619.jpg', 'available', '2026-06-08 06:20:59'),
(3, 'تويوتا', 'أسود', '2023', 1000, 'used', 'LC49364', 'لاند كروزر', 'ل ك ر 789', 'مورد محلي', '2026-06-08', 80000.00, 'bank_transfer', 85000.00, 'uploads/6a2636003a4c2_409.jpg', 'available', '2026-06-08 06:20:59'),
(4, 'تويوتا', 'أحمر', '2022', 5000, 'used', 'HILUX96164', 'هايلوكس', 'هـ ل س 321', 'مورد محلي', '2026-06-08', 30000.00, 'cash', 33000.00, 'uploads/6a26360200137_690.jpg', 'available', '2026-06-08 06:20:59'),
(6, 'مرسيدس', 'أسود', '2024', 0, 'new', 'MB-S74118', 'إس كلاس', 'م ر س 111', 'وكالة مرسيدس', '2026-06-08', 120000.00, 'bank_transfer', 135000.00, 'uploads/6a26368778e2c_949.jpg', 'available', '2026-06-08 06:27:03'),
(7, 'مرسيدس', 'رمادي', '2023', 5000, 'used', 'MB-E44956', 'إي كلاس', 'م ر س 222', 'مورد محلي', '2026-06-08', 70000.00, 'cash', 78000.00, 'uploads/6a26368ccb46b_620.jpg', 'available', '2026-06-08 06:27:08'),
(9, 'مرسيدس', 'أسود', '2023', 10000, 'used', 'MB-G16040', 'جي كلاس', 'م ر س 444', 'مستورد', '2026-06-08', 160000.00, 'bank_transfer', 180000.00, 'uploads/6a263695a2fcf_473.jpg', 'available', '2026-06-08 06:27:17'),
(10, 'مرسيدس', 'فضي', '2024', 0, 'new', 'MB-GLE71275', 'جي إل إي', 'م ر س 555', 'وكالة مرسيدس', '2026-06-08', 85000.00, 'cash', 95000.00, 'uploads/6a26369bb6706_476.jpg', 'available', '2026-06-08 06:27:23'),
(12, 'بي إم دبليو', 'أسود', '2023', 15000, 'used', 'BMW-X5-49004', 'إكس 5', 'ب م و 102', 'مورد محلي', '2026-06-08', 75000.00, 'cash', 82000.00, 'uploads/6a26375e3b655_386.jpg', 'available', '2026-06-08 06:30:38'),
(16, 'فورد', 'أبيض', '2023', 8000, 'used', 'FRD-EXP-89996', 'إكسبلورر', 'ف ر د 302', 'مورد محلي', '2026-06-08', 38000.00, 'cash', 43000.00, 'uploads/6a26376e342f3_971.jpg', 'available', '2026-06-08 06:30:54'),
(17, 'شيفروليه', 'أصفر', '2024', 0, 'new', 'CHV-CAM-55675', 'كامارو', 'ش ف ر 401', 'وكالة', '2026-06-08', 48000.00, 'bank_transfer', 55000.00, 'uploads/6a263772214ba_266.jpg', 'available', '2026-06-08 06:30:58'),
(18, 'شيفروليه', 'أسود', '2023', 20000, 'used', 'CHV-TAH-69693', 'تاهو', 'ش ف ر 402', 'مستورد', '2026-06-08', 55000.00, 'cash', 61000.00, 'uploads/6a263775c4c34_558.jpg', 'available', '2026-06-08 06:31:01'),
(19, 'هيونداي', 'رمادي', '2024', 0, 'new', 'HYU-TUC-87292', 'توسان', 'هـ ي د 501', 'وكالة', '2026-06-08', 28000.00, 'cash', 32000.00, 'uploads/6a263777b3479_334.jpg', 'available', '2026-06-08 06:31:03'),
(20, 'نيسان', 'أبيض', '2024', 0, 'new', 'NIS-PAT-59867', 'باترول', 'ن ي س 601', 'مورد: وكالة', '2026-06-08', 70000.00, 'bank_transfer', 80000.00, 'uploads/6a26377da6e16_493.jpg', 'available', '2026-06-08 06:31:09'),
(21, 'Toyota', 'أسود', '2024', 0, 'new', 'CAM123456789', 'Camry', 'أ ب ج 1234', 'مورد محلي', '2026-06-09', 95000.00, 'cash', 110000.00, 'uploads/toyota_camry.png', 'available', '2026-06-09 21:16:42'),
(22, 'Mercedes-Benz', 'فضي', '2024', 0, 'new', 'MER987654321', 'S-Class', 'س ص ع 9876', 'مورد دولي', '2026-06-09', 450000.00, 'cash', 500000.00, 'uploads/mercedes_sclass.png', 'available', '2026-06-09 21:16:42'),
(23, 'Ford', 'أحمر', '2024', 0, 'new', 'FOR112233445', 'Mustang', 'د هـ و 5678', 'مورد محلي', '2026-06-09', 180000.00, 'cash', 210000.00, 'uploads/ford_mustang.png', 'sold', '2026-06-09 21:16:42'),
(24, 'BMW', 'أزرق', '2024', 0, 'new', 'BMW556677889', 'M4', 'ر ز ط 9012', 'مورد دولي', '2026-06-09', 320000.00, 'cash', 360000.00, 'uploads/bmw_m4.png', 'available', '2026-06-09 21:16:42'),
(26, 'مازدا (Mazda)', 'أحمر', '2016', 2, 'new', '2CE71434E67B62C35', 'CX-9', '1620 - LOD', 'وكيل محلي', '2026-05-19', 89933.00, NULL, 97192.00, 'uploads/suv_car_1782107052785.png', 'available', '2026-06-22 08:47:16'),
(27, 'لكزس (Lexus)', 'أسود', '2020', 39, 'new', '7DF05EF517E316A90', 'LS', '3637 - SMG', 'وكيل محلي', '2025-12-03', 90912.00, NULL, 102143.00, 'uploads/luxury_car_1782107184429.png', 'available', '2026-06-22 08:47:16'),
(28, 'تويوتا (Toyota)', 'أزرق', '2024', 52578, 'used', 'B74DD6A89F36731BD', 'Hilux', '9540 - XZK', 'مزاد', '2025-09-08', 66670.00, NULL, 79179.00, 'uploads/pickup_truck_1782107147877.png', 'available', '2026-06-22 08:47:16'),
(29, 'ايسوزو (Isuzu)', 'أحمر', '2020', 50, 'new', 'B4D94AD3408516D75', 'D-Max', '2946 - BEE', 'شراء من مالك', '2026-01-28', 98364.00, NULL, 111222.00, 'uploads/pickup_truck_1782107147877.png', 'available', '2026-06-22 08:47:16'),
(30, 'نيسان (Nissan)', 'أزرق', '2018', 94692, 'used', '6A0B517E1892653BA', 'Altima', '6781 - JSN', 'استيراد مباشر', '2026-06-12', 29551.00, NULL, 38829.00, 'uploads/sedan_car_1782107038462.png', 'available', '2026-06-22 08:47:16'),
(31, 'فورد (Ford)', 'أسود', '2015', 35, 'new', '20DEE222D9C7F1DF1', 'Mustang', '9715 - MRV', 'وكيل محلي', '2025-07-13', 85696.00, NULL, 95357.00, 'uploads/sports_car_1782107098111.png', 'available', '2026-06-22 08:47:16'),
(32, 'ايسوزو (Isuzu)', 'أبيض', '2024', 47, 'new', 'B61351F07EC779166', 'D-Max', '3794 - ULA', 'استيراد مباشر', '2025-07-22', 34288.00, NULL, 37173.00, 'uploads/pickup_truck_1782107147877.png', 'available', '2026-06-22 08:47:16'),
(33, 'فورد (Ford)', 'أسود', '2020', 40, 'new', 'B3464C968B3FE6F82', 'Mustang', '7952 - QHJ', 'شراء من مالك', '2026-03-11', 50285.00, NULL, 54424.00, 'uploads/sports_car_1782107098111.png', 'available', '2026-06-22 08:47:16'),
(34, 'لكزس (Lexus)', 'رمادي', '2016', 32547, 'used', 'F03B02E1518A60CC7', 'LS', '7192 - TXP', 'وكيل محلي', '2026-05-07', 50056.00, NULL, 64404.00, 'uploads/luxury_car_1782107184429.png', 'available', '2026-06-22 08:47:16'),
(35, 'بي إم دبليو (BMW)', 'فضي', '2022', 83612, 'used', 'DC9CEB72BC6E448CC', '7 Series', '6424 - LDR', 'استيراد مباشر', '2025-12-28', 30497.00, NULL, 35537.00, 'uploads/luxury_car_1782107184429.png', 'available', '2026-06-22 08:47:16'),
(36, 'فورد (Ford)', 'أبيض', '2020', 35, 'new', '26924966C5A41ED0A', 'F-150', '6610 - YKG', 'وكيل محلي', '2025-10-16', 40511.00, NULL, 44655.00, 'uploads/pickup_truck_1782107147877.png', 'available', '2026-06-22 08:47:16'),
(37, 'شيفروليه (Chevrolet)', 'أحمر', '2020', 66960, 'used', 'EC6F36A47B49611A3', 'Corvette', '1896 - HYG', 'شراء من مالك', '2025-12-12', 38030.00, NULL, 46763.00, 'uploads/sports_car_1782107098111.png', 'available', '2026-06-22 08:47:16'),
(38, 'فيراري (Ferrari)', 'أبيض', '2018', 23915, 'used', '11BD65E9C2E1B35BC', 'F8', '1217 - QPW', 'وكيل محلي', '2026-04-11', 20649.00, NULL, 26448.00, 'uploads/sports_car_1782107098111.png', 'available', '2026-06-22 08:47:16'),
(39, 'تويوتا (Toyota)', 'أحمر', '2021', 6, 'new', 'CAAD06144743E349D', 'Land Cruiser', '4427 - KQE', 'شراء من مالك', '2025-08-09', 44060.00, NULL, 55111.00, 'uploads/suv_car_1782107052785.png', 'available', '2026-06-22 08:47:16'),
(40, 'مازدا (Mazda)', 'رمادي', '2016', 81584, 'used', 'F6B48A59E7F7589DC', 'CX-9', '2238 - PLX', 'وكيل محلي', '2026-01-21', 85988.00, NULL, 98011.00, 'uploads/suv_car_1782107052785.png', 'available', '2026-06-22 08:47:16'),
(41, 'فورد (Ford)', 'أزرق', '2018', 0, 'new', '57C75137155588560', 'Mustang', '3493 - CWE', 'وكيل محلي', '2025-10-12', 40799.00, NULL, 53712.00, 'uploads/sports_car_1782107098111.png', 'available', '2026-06-22 08:47:16'),
(42, 'مرسيدس (Mercedes)', 'أزرق', '2016', 16, 'new', '4AFE045FC552D196F', 'S-Class', '5827 - TRM', 'استيراد مباشر', '2026-04-22', 61564.00, NULL, 75761.00, 'uploads/luxury_car_1782107184429.png', 'available', '2026-06-22 08:47:16'),
(43, 'بي إم دبليو (BMW)', 'ذهبي', '2020', 150272, 'used', 'F8B27502732CD14F0', '7 Series', '8389 - LFZ', 'استيراد مباشر', '2026-03-25', 85590.00, NULL, 98572.00, 'uploads/luxury_car_1782107184429.png', 'available', '2026-06-22 08:47:16'),
(44, 'لامبورغيني (Lamborghini)', 'أبيض', '2015', 55475, 'used', '508ECB725FFE44328', 'Huracan', '3231 - MAD', 'شراء من مالك', '2026-05-28', 83711.00, NULL, 89226.00, 'uploads/sports_car_1782107098111.png', 'available', '2026-06-22 08:47:16'),
(45, 'تويوتا (Toyota)', 'رمادي', '2017', 195439, 'used', '55E9C4E2F810A5979', 'Hilux', '7248 - NFE', 'استيراد مباشر', '2025-11-04', 35896.00, NULL, 40616.00, 'uploads/pickup_truck_1782107147877.png', 'available', '2026-06-22 08:47:16'),
(46, 'هيونداي (Hyundai)', 'أحمر', '2017', 145217, 'used', 'B453A396F5FB256F9', 'Elantra', '5460 - WSZ', 'وكيل محلي', '2026-01-19', 68564.00, NULL, 81743.00, 'uploads/sedan_car_1782107038462.png', 'available', '2026-06-22 08:47:16'),
(47, 'تويوتا (Toyota)', 'أبيض', '2018', 0, 'new', 'B3B9D6AF6234BD326', 'Land Cruiser', '1607 - FPD', 'شراء من مالك', '2026-06-01', 22535.00, NULL, 34352.00, 'uploads/suv_car_1782107052785.png', 'available', '2026-06-22 08:47:16'),
(48, 'تويوتا (Toyota)', 'أحمر', '2016', 0, 'new', '4CD4E9D56B5640494', 'Camry', '8539 - POG', 'وكيل محلي', '2026-04-09', 66582.00, NULL, 80231.00, 'uploads/sedan_car_1782107038462.png', 'sold', '2026-06-22 08:47:16'),
(49, 'جي ام سي (GMC)', 'ذهبي', '2024', 25, 'new', 'A1E1B91A08EEB1F63', 'Sierra', '8970 - UNR', 'شراء من مالك', '2025-09-16', 27036.00, NULL, 34876.00, 'uploads/pickup_truck_1782107147877.png', 'available', '2026-06-22 08:47:16'),
(50, 'بورش (Porsche)', 'رمادي', '2019', 173770, 'used', '53C62C2A02F55FD28', '911', '7829 - NOD', 'شراء من مالك', '2026-02-11', 27894.00, NULL, 33598.00, 'uploads/sports_car_1782107098111.png', 'available', '2026-06-22 08:47:16'),
(51, 'مازدا (Mazda)', 'أسود', '2017', 80795, 'used', 'C472BDD7625988678', 'CX-9', '3891 - KPC', 'استيراد مباشر', '2026-05-28', 52651.00, NULL, 56649.00, 'uploads/suv_car_1782107052785.png', 'available', '2026-06-22 08:47:16'),
(52, 'أودي (Audi)', 'أبيض', '2021', 43, 'new', '72C671CFCE96C2814', 'A8', '8380 - DMQ', 'استيراد مباشر', '2026-03-20', 54739.00, NULL, 68123.00, 'uploads/luxury_car_1782107184429.png', 'sold', '2026-06-22 08:47:16'),
(53, 'فيراري (Ferrari)', 'أسود', '2022', 51006, 'used', '730F36EF20B33FF81', 'F8', '9244 - NYU', 'شراء من مالك', '2025-09-27', 84309.00, NULL, 96267.00, 'uploads/sports_car_1782107098111.png', 'available', '2026-06-22 08:47:16'),
(54, 'شيفروليه (Chevrolet)', 'أبيض', '2018', 48322, 'used', '66EBA1FB0D12ECBCE', 'Tahoe', '3457 - GOQ', 'استيراد مباشر', '2026-03-07', 65381.00, NULL, 74076.00, 'uploads/suv_car_1782107052785.png', 'available', '2026-06-22 08:47:16'),
(55, 'فورد (Ford)', 'أحمر', '2015', 181328, 'used', '6F683550FD08DD49F', 'F-150', '6265 - WTZ', 'استيراد مباشر', '2025-11-24', 61617.00, NULL, 69724.00, 'uploads/pickup_truck_1782107147877.png', '', '2026-06-22 08:47:16'),
(56, 'هوندا (Honda)', 'رمادي', '2020', 192164, 'used', 'EF76891CC8D13F773', 'Accord', '7968 - HOE', 'شراء من مالك', '2025-12-25', 42520.00, NULL, 56100.00, 'uploads/sedan_car_1782107038462.png', 'available', '2026-06-22 08:47:16'),
(57, 'هوندا (Honda)', 'أزرق', '2016', 22, 'new', '43F67A0785207B199', 'Accord', '6801 - LTM', 'استيراد مباشر', '2025-11-29', 68326.00, NULL, 78085.00, 'uploads/sedan_car_1782107038462.png', 'available', '2026-06-22 08:47:16'),
(58, 'مرسيدس (Mercedes)', 'رمادي', '2019', 31, 'new', 'B7B78A852E6F97F89', 'S-Class', '9658 - KXS', 'وكيل محلي', '2026-06-01', 29777.00, NULL, 38654.00, 'uploads/luxury_car_1782107184429.png', 'available', '2026-06-22 08:47:16'),
(59, 'هيونداي (Hyundai)', 'فضي', '2018', 43, 'new', 'C7684053E59A61B19', 'Elantra', '5618 - AID', 'مزاد', '2025-10-25', 91692.00, NULL, 93706.00, 'uploads/sedan_car_1782107038462.png', 'available', '2026-06-22 08:47:16'),
(60, 'هيونداي (Hyundai)', 'أسود', '2019', 43, 'new', '070F921F3017CAEBB', 'Elantra', '5372 - ZLP', 'مزاد', '2026-03-08', 79380.00, NULL, 93301.00, 'uploads/sedan_car_1782107038462.png', 'available', '2026-06-22 08:47:16'),
(61, 'بي إم دبليو (BMW)', 'أسود', '2023', 50, 'new', '546EA8938540B28DC', '7 Series', '4497 - DNB', 'استيراد مباشر', '2026-02-24', 48760.00, NULL, 55118.00, 'uploads/luxury_car_1782107184429.png', 'available', '2026-06-22 08:47:16'),
(62, 'تويوتا (Toyota)', 'أسود', '2020', 28, 'new', 'E1FF4AD2146351CCF', 'Land Cruiser', '2302 - FTI', 'شراء من مالك', '2026-05-25', 60365.00, NULL, 71183.00, 'uploads/suv_car_1782107052785.png', 'available', '2026-06-22 08:47:16'),
(63, 'بي إم دبليو (BMW)', 'رمادي', '2018', 183870, 'used', '263F777DE0EFAA52A', '7 Series', '8288 - NAB', 'استيراد مباشر', '2025-12-08', 50767.00, NULL, 60466.00, 'uploads/luxury_car_1782107184429.png', 'available', '2026-06-22 08:47:16'),
(64, 'مرسيدس (Mercedes)', 'ذهبي', '2018', 194766, 'used', 'C87FE93177DD05C36', 'S-Class', '4708 - XQK', 'شراء من مالك', '2026-03-22', 17451.00, NULL, 20780.00, 'uploads/luxury_car_1782107184429.png', 'available', '2026-06-22 08:47:16'),
(65, 'بي إم دبليو (BMW)', 'رمادي', '2022', 28, 'new', 'BD5D43BD4D2E1004D', '7 Series', '5647 - VZY', 'شراء من مالك', '2025-08-09', 77970.00, NULL, 84412.00, 'uploads/luxury_car_1782107184429.png', 'available', '2026-06-22 08:47:16'),
(66, 'شيفروليه (Chevrolet)', 'رمادي', '2017', 92189, 'used', '6E0A6E4D3F5032A60', 'Corvette', '7237 - WIZ', 'مزاد', '2026-04-28', 69138.00, NULL, 72117.00, 'uploads/sports_car_1782107098111.png', 'available', '2026-06-22 08:47:16'),
(67, 'هوندا (Honda)', 'أبيض', '2024', 23, 'new', 'D4701D3E05594CD81', 'Accord', '4508 - FHC', 'مزاد', '2025-12-23', 31439.00, NULL, 39464.00, 'uploads/sedan_car_1782107038462.png', 'available', '2026-06-22 08:47:16'),
(68, 'جيب (Jeep)', 'أزرق', '2019', 28199, 'used', '7DB4B0E7E66D93A75', 'Wrangler', '1075 - VVO', 'استيراد مباشر', '2026-05-21', 83323.00, NULL, 97574.00, 'uploads/suv_car_1782107052785.png', 'available', '2026-06-22 08:47:16'),
(69, 'مازدا (Mazda)', 'فضي', '2018', 42223, 'used', '0D5F6AB33BFA6A00D', 'CX-9', '2259 - NEC', 'وكيل محلي', '2025-10-12', 93749.00, NULL, 102177.00, 'uploads/suv_car_1782107052785.png', 'available', '2026-06-22 08:47:16'),
(70, 'بورش (Porsche)', 'أبيض', '2022', 151674, 'used', '687C0AC8B349EA7C2', '911', '5251 - DQP', 'استيراد مباشر', '2026-04-22', 84303.00, NULL, 98122.00, 'uploads/sports_car_1782107098111.png', 'available', '2026-06-22 08:47:16'),
(71, 'بي إم دبليو (BMW)', 'أبيض', '2016', 4, 'new', '08CF932BD596ED455', '7 Series', '6676 - VAF', 'وكيل محلي', '2026-03-10', 95810.00, NULL, 107802.00, 'uploads/luxury_car_1782107184429.png', 'available', '2026-06-22 08:47:16'),
(72, 'تويوتا (Toyota)', 'فضي', '2019', 73944, 'used', 'A83DBB242841D8D6D', 'Camry', '8194 - KRH', 'مزاد', '2025-06-27', 94840.00, NULL, 101631.00, 'uploads/sedan_car_1782107038462.png', 'available', '2026-06-22 08:47:16'),
(73, 'أودي (Audi)', 'أبيض', '2015', 61392, 'used', '4F7DC50616CE651AA', 'A8', '6577 - LNQ', 'وكيل محلي', '2025-10-16', 70172.00, NULL, 74670.00, 'uploads/luxury_car_1782107184429.png', 'sold', '2026-06-22 08:47:16'),
(74, 'هيونداي (Hyundai)', 'أزرق', '2021', 148321, 'used', 'A165C1E0DE1DF19AE', 'Elantra', '9554 - QZO', 'مزاد', '2025-07-03', 44507.00, NULL, 53517.00, 'uploads/sedan_car_1782107038462.png', 'sold', '2026-06-22 08:47:16');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `id_number` varchar(100) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `id_number`, `name`, `address`, `phone`, `created_at`, `image`) VALUES
(1, '', '', '', '', '2026-06-01 23:13:11', NULL),
(2, '224244', 'عبدالله قائد ', 'تعز', '23456789', '2026-06-01 23:14:23', NULL),
(3, '', '', '', '', '2026-06-05 00:07:34', NULL),
(4, '1000000006', 'خالد عبدالله', 'الرياض', '0500000006', '2026-06-08 06:44:48', NULL),
(5, '1000000007', 'عمر سالم', 'جدة', '0500000007', '2026-06-08 06:44:48', NULL),
(6, '1000000008', 'فهد عبدالرحمن', 'الدمام', '0500000008', '2026-06-08 06:44:48', NULL),
(7, '1000000009', 'ياسر سعيد', 'الخبر', '0500000009', '2026-06-08 06:44:48', 'uploads/1781114765_لقطة شاشة 2026-06-09 221428.png');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `identity_number` varchar(100) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `job_title` varchar(100) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `hire_date` date DEFAULT NULL,
  `address` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive','vacation','dismissed') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `role` enum('admin','employee','visitor') DEFAULT 'employee'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `username`, `password`, `name`, `identity_number`, `phone`, `email`, `job_title`, `salary`, `hire_date`, `address`, `image`, `status`, `created_at`, `role`) VALUES
(2, 'm', '12345', 'عبدالله قائد علي', '12253567', '77777778', 'aaasa@gmail.com', 'مهندس', 999.00, '2026-06-14', 'وادي القاضي', 'uploads/1785360238_ت.webp', 'active', '2026-06-02 00:15:33', 'admin'),
(11, 'n', '12345', 'مشير قائد', '123', '123', 'abood@example.com', 'تسويق', 5000.00, NULL, 'Riyadh', 'uploads/1782057310_لقطة شاشة 2026-06-09 121529.png', 'active', '2026-06-21 18:55:10', 'employee');

-- --------------------------------------------------------

--
-- Table structure for table `employee_permissions_map`
--

CREATE TABLE `employee_permissions_map` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `perm_key` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_permissions_map`
--

INSERT INTO `employee_permissions_map` (`id`, `employee_id`, `perm_key`) VALUES
(77, 2, 'cars_view'),
(78, 2, 'cars_add'),
(79, 2, 'cars_edit'),
(80, 2, 'cars_delete'),
(81, 2, 'sales_view'),
(82, 2, 'sales_add'),
(83, 2, 'sales_edit'),
(84, 2, 'sales_delete'),
(85, 2, 'purchases_view'),
(86, 2, 'purchases_add'),
(87, 2, 'purchases_edit'),
(88, 2, 'purchases_delete'),
(89, 2, 'suppliers_view'),
(90, 2, 'suppliers_add'),
(91, 2, 'suppliers_edit'),
(92, 2, 'suppliers_delete'),
(93, 2, 'clients_view'),
(94, 2, 'clients_add'),
(95, 2, 'clients_edit'),
(96, 2, 'clients_delete'),
(97, 2, 'employees_view'),
(98, 2, 'employees_add'),
(99, 2, 'employees_edit'),
(100, 2, 'employees_delete'),
(101, 2, 'finance_view'),
(102, 2, 'finance_add'),
(103, 2, 'finance_edit'),
(104, 2, 'finance_delete'),
(105, 2, 'reports_view'),
(106, 2, 'reports_add'),
(107, 2, 'reports_edit'),
(108, 2, 'reports_delete'),
(109, 2, 'permissions_view'),
(110, 2, 'permissions_add'),
(111, 2, 'permissions_edit'),
(112, 2, 'permissions_delete'),
(417, 2, 'cars_view'),
(418, 2, 'cars_edit'),
(419, 2, 'cars_delete'),
(420, 2, 'sales_view'),
(421, 2, 'purchases_view'),
(422, 2, 'suppliers_view'),
(423, 2, 'suppliers_add'),
(424, 2, 'suppliers_edit'),
(425, 2, 'suppliers_delete'),
(426, 2, 'clients_view'),
(427, 2, 'clients_add'),
(428, 2, 'clients_edit'),
(429, 2, 'clients_delete'),
(430, 2, 'employees_view'),
(431, 2, 'employees_add'),
(432, 2, 'employees_edit'),
(433, 2, 'employees_delete'),
(434, 2, 'finance_view'),
(435, 2, 'permissions_view'),
(436, 2, 'permissions_edit');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_contracts`
--

CREATE TABLE `purchase_contracts` (
  `id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `car_id` int(11) DEFAULT NULL,
  `contract_number` varchar(50) DEFAULT NULL,
  `purchase_date` datetime DEFAULT current_timestamp(),
  `total_price` decimal(10,2) DEFAULT NULL,
  `paid_amount` decimal(10,2) DEFAULT NULL,
  `remaining_amount` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT 'cash',
  `attachment` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `full_contract_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`full_contract_data`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_returns`
--

CREATE TABLE `purchase_returns` (
  `id` int(11) NOT NULL,
  `contract_id` int(11) DEFAULT NULL,
  `return_date` datetime DEFAULT current_timestamp(),
  `refund_amount` decimal(10,2) DEFAULT NULL,
  `reason` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sales_contracts`
--

CREATE TABLE `sales_contracts` (
  `id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `car_id` int(11) DEFAULT NULL,
  `sale_date` datetime DEFAULT current_timestamp(),
  `total_price` decimal(10,2) DEFAULT NULL,
  `paid_amount` decimal(10,2) DEFAULT NULL,
  `remaining_amount` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT 'cash',
  `attachment` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `full_contract_data` longtext DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sales_contracts`
--

INSERT INTO `sales_contracts` (`id`, `client_id`, `car_id`, `sale_date`, `total_price`, `paid_amount`, `remaining_amount`, `payment_method`, `attachment`, `notes`, `full_contract_data`, `created_at`) VALUES
(5, 2, 1, '2026-06-05 21:37:00', 2000.00, 20001.00, -18001.00, 'bank', NULL, '', '{\"fc-showroom-phone\":\"0500000000\",\"contract-sale-date\":\"\",\"fc-contract-number\":\"\",\"fc-car-brand\":\"تويوتا (Toyota)\",\"fc-car-model\":\"ModelX\",\"fc-car-color\":\"Red\",\"fc-car-source\":\"\",\"fc-car-chassis\":\"123123\",\"fc-car-plate\":\"ABC\",\"fc-seller-name\":\"معرض السيارات\",\"fc-seller-workplace\":\"الفرع الرئيسي\",\"fc-client-name\":\"عبدالله قائد \",\"fc-client-city\":\"تعز\",\"fc-client-id-card\":\"224244\",\"fc-client-phone\":\"23456789\",\"contract-total\":\"2000.00\",\"contract-paid\":\"20001\",\"fc-showroom-name-sig\":\"\",\"fc-showroom-sig\":\"\",\"fc-client-name-sig\":\"\",\"fc-client-sig\":\"\",\"fc-seller-name-sig\":\"\",\"fc-seller-sig\":\"\",\"fc-witness2-name\":\"\",\"fc-witness2-id\":\"\",\"fc-witness2-sig\":\"\",\"fc-witness2-phone\":\"\",\"fc-witness1-name\":\"\",\"fc-witness1-id\":\"\",\"fc-witness1-sig\":\"\",\"fc-witness1-phone\":\"\",\"fc-discharge-number\":\"\",\"fc-discharge-date\":\"\"}', '2026-06-06 00:37:33'),
(9, 7, 23, '2026-06-15 01:49:16', 210000.00, 210000.00, 0.00, 'cash', NULL, '', '{\"is_manual\":false,\"manual_client\":\"ياسر سعيد\",\"manual_phone\":\"0500000009\",\"manual_id\":\"1000000009\",\"manual_city\":\"الخبر\",\"manual_car\":\"Ford Mustang\",\"manual_plate\":\"د هـ و 5678\",\"manual_color\":\"أحمر\",\"manual_cost\":0}', '2026-06-15 02:49:16'),
(41, 6, 55, '2026-06-27 20:46:38', 69724.00, 69724.00, 0.00, 'deposit', NULL, '', '{\"is_manual\":false,\"manual_client\":\"فهد عبدالرحمن\",\"manual_phone\":\"0500000008\",\"manual_id\":\"1000000008\",\"manual_city\":\"الدمام\",\"manual_car\":\"فورد (Ford) F-150\",\"manual_plate\":\"6265 - WTZ\",\"manual_color\":\"أحمر\",\"manual_cost\":0}', '2026-06-27 21:46:38'),
(62, 6, 48, '2026-06-27 22:29:00', 80231.00, 0.00, 80231.00, 'cash', NULL, '', '{\"fc-showroom-phone\":\"0500000000\",\"contract-sale-date\":\"\",\"fc-contract-number\":\"\",\"fc-car-brand\":\"تويوتا (Toyota)\",\"fc-car-model\":\"Camry\",\"fc-car-color\":\"أحمر\",\"fc-car-source\":\"\",\"fc-car-chassis\":\"4CD4E9D56B5640494\",\"fc-car-plate\":\"8539 - POG\",\"fc-seller-name\":\"معرض السيارات\",\"fc-seller-workplace\":\"الفرع الرئيسي\",\"fc-client-name\":\"فهد عبدالرحمن\",\"fc-client-city\":\"الدمام\",\"fc-client-id-card\":\"1000000008\",\"fc-client-phone\":\"0500000008\",\"contract-total\":\"80231.00\",\"fc-showroom-name-sig\":\"\",\"fc-showroom-sig\":\"\",\"fc-client-name-sig\":\"\",\"fc-client-sig\":\"\",\"fc-seller-name-sig\":\"\",\"fc-seller-sig\":\"\",\"fc-witness2-name\":\"\",\"fc-witness2-id\":\"\",\"fc-witness2-sig\":\"\",\"fc-witness2-phone\":\"\",\"fc-witness1-name\":\"\",\"fc-witness1-id\":\"\",\"fc-witness1-sig\":\"\",\"fc-witness1-phone\":\"\",\"fc-discharge-number\":\"\",\"fc-discharge-date\":\"\"}', '2026-06-28 01:29:13'),
(64, 6, 52, '2026-06-28 00:38:53', 68123.00, 68123.00, 0.00, 'cash', NULL, '', '{\"is_invoice\":true,\"is_manual\":false,\"manual_client\":\"فهد عبدالرحمن\",\"manual_phone\":\"0500000008\",\"manual_id\":\"1000000008\",\"manual_city\":\"الدمام\",\"manual_car\":\"أودي (Audi) A8\",\"manual_plate\":\"8380 - DMQ\",\"manual_color\":\"أبيض\",\"manual_cost\":0}', '2026-06-28 01:38:53'),
(65, 4, 74, '2026-06-28 00:39:18', 53517.00, 53517.00, 0.00, 'cash', NULL, '', '{\"is_invoice\":true,\"is_manual\":false,\"manual_client\":\"خالد عبدالله\",\"manual_phone\":\"0500000006\",\"manual_id\":\"1000000006\",\"manual_city\":\"الرياض\",\"manual_car\":\"هيونداي (Hyundai) Elantra\",\"manual_plate\":\"9554 - QZO\",\"manual_color\":\"أزرق\",\"manual_cost\":0}', '2026-06-28 01:39:18'),
(70, NULL, NULL, '2026-06-28 01:56:26', 64404.00, 64404.00, 0.00, 'cash', NULL, '', '{\"is_invoice\":true,\"is_manual\":true,\"manual_client\":\"خالد عبدالله\",\"manual_phone\":\"0500000006\",\"manual_id\":\"1000000006\",\"manual_city\":\"الرياض\",\"manual_car\":\"لكزس (Lexus) LS\",\"manual_plate\":\"7192 - TXP\",\"manual_color\":\"رمادي\",\"manual_cost\":0}', '2026-06-28 01:56:26');

-- --------------------------------------------------------

--
-- Table structure for table `sales_returns`
--

CREATE TABLE `sales_returns` (
  `id` int(11) NOT NULL,
  `contract_id` int(11) DEFAULT NULL,
  `return_date` datetime DEFAULT current_timestamp(),
  `refund_amount` decimal(10,2) DEFAULT NULL,
  `reason` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `company_name`, `phone`, `email`, `address`, `created_at`) VALUES
(1, 'Manual Test', 'Test Co', '123', 'test@test.com', 'Test Addr', '2026-06-02 00:06:42'),
(2, 'عبدالله ش', 'مورد فردي', '77797777778', 'aaajsa@gmail.com', 'وادي القاضي', '2026-06-02 00:13:59'),
(3, 'وليد الجميح', 'شركة الجميح للسيارات', '0501111111', 'info@aljomaih.com', 'الرياض', '2026-06-08 06:46:24'),
(4, 'طارق جميل', 'شركة عبداللطيف جميل', '0502222222', 'sales@alj.com', 'جدة', '2026-06-08 06:46:24'),
(5, 'سامي الوعلان', 'شركة الوعلان', '0503333333', 'contact@wallan.com', 'الرياض', '2026-06-08 06:46:24'),
(6, 'يوسف المجدوعي', 'شركة المجدوعي', '0504444444', 'info@almajdouie.com', 'الدمام', '2026-06-08 06:46:24'),
(7, 'محمود عبدالسلام', 'معرض سيارات الصفوة', '0505555555', 'safwa@cars.com', 'الخبر', '2026-06-08 06:46:24'),
(8, 'إبراهيم اليحيى', 'مؤسسة اليحيى للسيارات', '0506666666', 'alyahya@motors.com', 'القصيم', '2026-06-08 06:46:24');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `type` enum('income','expense') NOT NULL,
  `description` text DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT 'cash',
  `date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_permissions_map`
--
ALTER TABLE `employee_permissions_map`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `perm_key` (`perm_key`);

--
-- Indexes for table `purchase_contracts`
--
ALTER TABLE `purchase_contracts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `car_id` (`car_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contract_id` (`contract_id`);

--
-- Indexes for table `sales_contracts`
--
ALTER TABLE `sales_contracts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `car_id` (`car_id`);

--
-- Indexes for table `sales_returns`
--
ALTER TABLE `sales_returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `contract_id` (`contract_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `employee_permissions_map`
--
ALTER TABLE `employee_permissions_map`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=437;

--
-- AUTO_INCREMENT for table `purchase_contracts`
--
ALTER TABLE `purchase_contracts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sales_contracts`
--
ALTER TABLE `sales_contracts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `sales_returns`
--
ALTER TABLE `sales_returns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employee_permissions_map`
--
ALTER TABLE `employee_permissions_map`
  ADD CONSTRAINT `employee_permissions_map_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_contracts`
--
ALTER TABLE `purchase_contracts`
  ADD CONSTRAINT `purchase_contracts_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_contracts_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_contracts_ibfk_3` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD CONSTRAINT `purchase_returns_ibfk_1` FOREIGN KEY (`contract_id`) REFERENCES `purchase_contracts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sales_contracts`
--
ALTER TABLE `sales_contracts`
  ADD CONSTRAINT `sales_contracts_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_contracts_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `sales_returns`
--
ALTER TABLE `sales_returns`
  ADD CONSTRAINT `sales_returns_ibfk_1` FOREIGN KEY (`contract_id`) REFERENCES `sales_contracts` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
