-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 09, 2025 at 05:28 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `simply_deliver_courier_management_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `branch_id` int(11) NOT NULL,
  `branch_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`branch_id`, `branch_name`) VALUES
(4, 'Eldoret'),
(3, 'Kisumu'),
(2, 'Mombasa'),
(1, 'Nairobi'),
(8, 'Nairobi - Industrial Area'),
(9, 'Nairobi - Karen'),
(7, 'Nairobi - Westlands'),
(6, 'Nakuru'),
(5, 'Thika');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `first_name`, `last_name`, `email`, `phone_number`, `password`, `created_at`) VALUES
(1, 'JOHN', 'NJENGA', 'client@client.com', '', '$2y$10$4pupAp9Q6kP72uV9pGlz6OBJDylyGWOLjW9.LGdjF4zEx1ldeux1e', '2025-03-23 11:33:19'),
(2, 'mama', 'kilo', 'mamakilo@client.com', '', '$2y$10$TSgi5Mf3/WXDzClng9.0DutYgS666q3b57SzmuRuRj/IVLMWsTgS6', '2025-03-23 12:49:15'),
(3, 'Emmanuel', 'Adepo', 'adepo@gmail.com', '+254789464753', '$2y$10$DxZ0BFDZdH78vQ8NWWODbuMX3W3XcNZUH.ElWJmgQomib58GCMjhO', '2025-03-23 13:16:20'),
(4, 'peter', 'salasya', 'salasya@gmail.com', '+254789464753', '$2y$10$wheM2apdjLbyuZ0jsPr.9eYkmCziYmPs31JDa3/jZwfHlhtleJwoi', '2025-03-24 12:08:24'),
(5, 'maxwel', 'otieno', 'maxwel@gmail.com', '+254768345654', '$2y$10$bdfM3b4AhbHT7NQcJEj2VOLaPlbN2jpMUWpyfN9iNVHa/KFzOVYg2', '2025-03-24 12:53:28'),
(6, 'Daniel', 'Opuka', 'dopuka@gmail.com', '+254712345678', '$2y$10$v6iUrDo0z/D47bPGUtMZ.eAUHd3qUtYzN3qDZZQlJiw.vNWr03bei', '2025-03-25 20:30:25'),
(7, 'Daniel', 'Kariuki', 'dkariuki@gmail.com', '+254711223344', '$2y$10$ZL3NLktMl3/Nm0v0iDrimOih.3JIqFhCU5meu3XZc2IvY1KsR72Hm', '2025-03-25 20:30:25'),
(8, 'John', 'Wanyama', 'jwanyama@gmail.com', '+254711234567', '$2y$10$UKfvaZER7rdHAjJpQj2PFeEuZZKBTk.R5lKFQeJDOzptBkK7PfmvS', '2025-03-25 20:30:25'),
(9, 'David', 'Mwangi', 'dmwangi@gmail.com', '+254713567890', '$2y$10$mZhAjHnUV72ICt/QtY5NHuIOnpDfLaRB2DijlZMVntf.jn1CpzsV.', '2025-03-25 20:30:25'),
(10, 'Alice', 'Omondi', 'aomondi@gmail.com', '+254714678901', '$2y$10$hlpeOXobnIZEkBS00z0dq.m9faIq.EV9HlOPn/xcxVwrMa5oqQR3K', '2025-03-25 20:30:25'),
(11, 'Peter', 'Kamau', 'pkamau@gmail.com', '+254715789012', '$2y$10$4bJ24UwzTEGR/S3lcacczOcCArOg7RxWFDmjZS3NhzhF0OXKnULAy', '2025-03-25 20:30:25'),
(12, 'Charles', 'Ndungu', 'cndungu@gmail.com', '+254716890123', '$2y$10$v48W2b.IqYNOXmL/q.i06ums.nEYS7bf2ppY82V8CdfFQ9PKiGf0q', '2025-03-25 20:30:25'),
(13, 'Diana', 'Otieno', 'dotieno@gmail.com', '+254717901234', '$2y$10$x4yWdxJOZHX3JIsEwT9/SOIKFJ12ZcxXoSspFnLbCasr1NLHyc4GG', '2025-03-25 20:30:25'),
(14, 'Michael', 'Njoroge', 'mnjoroge@gmail.com', '+254718012345', '$2y$10$InhHhRWyGBEdTWg.0rioyunMR.11C8nLOwlvI33PjANJjC9zOPTpq', '2025-03-25 20:30:25'),
(15, 'Caroline', 'Wambui', 'cwambui@gmail.com', '+254719123456', '$2y$10$p2lGlWrERpH1qBJrcHIT5.ToHp4qRhVjAnfhPnXWgVXULUELl0Pr.', '2025-03-25 20:30:25'),
(16, 'Brian', 'Koech', 'bkoech@gmail.com', '+254710234567', '$2y$10$ZyddE/gmbYdb/iT1Wy2/..TSPvoTKaVoqe/byA4.20BAKXMZbkosm', '2025-03-25 20:30:26'),
(17, 'Linda', 'Cheruiyot', 'lcheruiyot@gmail.com', '+254711345678', '$2y$10$dqklcFa3CRw8j2VfCpLjnuAE3saBqPIwa8GppyH9bBmWDqqon2IrC', '2025-03-25 20:30:26'),
(18, 'Samuel', 'Kiptoo', 'skiptoo@gmail.com', '+254712456789', '$2y$10$IT.M/BsFy7RmTRhUyP7B9OXe95BA9Y/6ec1Zxa4VWzQvDONACsbEe', '2025-03-25 20:30:26'),
(19, 'Peter', 'otieno', 'musumbacarlin@gmail.com', '+254789604724', '$2y$10$AJA2V2GAM4Z1hCQtdt/.7OkBiK3vQe78ps.bdDiudCO6FkBTGA4gy', '2025-04-02 11:15:47');

-- --------------------------------------------------------

--
-- Table structure for table `parcels`
--

CREATE TABLE `parcels` (
  `id` int(11) NOT NULL,
  `tracking_id` varchar(50) NOT NULL,
  `sender_firstname` varchar(255) NOT NULL,
  `sender_lastname` varchar(255) NOT NULL,
  `sender_contact` varchar(50) NOT NULL,
  `sender_email` varchar(255) DEFAULT NULL,
  `recipient_firstname` varchar(255) NOT NULL,
  `recipient_lastname` varchar(255) NOT NULL,
  `recipient_contact` varchar(50) NOT NULL,
  `recipient_email` varchar(255) DEFAULT NULL,
  `parcel_description` text NOT NULL,
  `parcel_weight` decimal(10,2) DEFAULT NULL,
  `origin_branch` varchar(255) NOT NULL,
  `destination_branch` varchar(255) NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Pending',
  `booking_date` datetime DEFAULT current_timestamp(),
  `client_id` int(11) DEFAULT NULL,
  `courier_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parcels`
--

INSERT INTO `parcels` (`id`, `tracking_id`, `sender_firstname`, `sender_lastname`, `sender_contact`, `sender_email`, `recipient_firstname`, `recipient_lastname`, `recipient_contact`, `recipient_email`, `parcel_description`, `parcel_weight`, `origin_branch`, `destination_branch`, `status`, `booking_date`, `client_id`, `courier_id`) VALUES
(1, 'WB001', 'Daniel', 'Opuka', '+254712345678', 'dopuka@gmail.com', 'Doris', 'Opuka', '+254789657431', 'dorisopuka@gmail.com', 'White box', 1.50, 'Nairobi', 'Nairobi', 'Delivered', '2025-03-19 17:08:22', NULL, 2),
(21, 'WB003', 'Daniel', 'Kariuki', '+254711223344', 'dkariuki@gmail.com', 'Mary', 'Wanjiru', '+254722334455', 'mwanjiru@gmail.com', 'Electronics', 2.50, 'Nairobi', 'Mombasa', 'Pending', '2025-02-15 10:30:00', NULL, 6),
(42, 'WB002', 'John', 'Wanyama', '+254711234567', 'jwanyama@gmail.com', 'David', 'Odhiambo', '+254722345678', 'dodhiambo@gmail.com', 'Electronics', 3.50, 'Kisumu', 'Eldoret', 'pending', '2025-02-03 14:45:00', NULL, NULL),
(43, 'WB004', 'David', 'Mwangi', '+254713567890', 'dmwangi@gmail.com', 'Lucy', 'Ndungu', '+254720987654', 'lndungu@gmail.com', 'Books', 4.00, 'Nairobi', 'Thika', 'In Transit', '2025-02-07 16:00:00', NULL, 9),
(44, 'WB005', 'Alice', 'Omondi', '+254714678901', 'aomondi@gmail.com', 'Samuel', 'Kimani', '+254721234567', 'skimani@gmail.com', 'Food Items', 1.80, 'Kisumu', 'Nakuru', 'Pending', '2025-02-10 08:20:00', NULL, NULL),
(45, 'WB006', 'Peter', 'Kamau', '+254715789012', 'pkamau@gmail.com', 'Janet', 'Atieno', '+254734567890', 'jatieno@gmail.com', 'Tools', 3.00, 'Eldoret', 'Nairobi', 'Pending', '2025-02-12 12:10:00', NULL, NULL),
(46, 'WB007', 'Charles', 'Ndungu', '+254716890123', 'cndungu@gmail.com', 'Beatrice', 'Ochieng', '+254735678901', 'bochieng@gmail.com', 'Spare Parts', 5.60, 'Mombasa', 'Kisumu', 'Pending', '2025-02-14 10:05:00', NULL, NULL),
(47, 'WB008', 'Diana', 'Otieno', '+254717901234', 'dotieno@gmail.com', 'Isaac', 'Mutua', '+254736789012', 'imutua@gmail.com', 'Art Supplies', 2.90, 'Thika', 'Eldoret', 'Pending', '2025-02-16 15:30:00', NULL, NULL),
(48, 'WB009', 'Michael', 'Njoroge', '+254718012345', 'mnjoroge@gmail.com', 'Naomi', 'Mwangi', '+254737890123', 'nmwangi@gmail.com', 'Cosmetics', 1.30, 'Nairobi', 'Mombasa', 'Pending', '2025-02-18 09:50:00', NULL, NULL),
(49, 'WB010', 'Caroline', 'Wambui', '+254719123456', 'cwambui@gmail.com', 'Dennis', 'Wainaina', '+254738901234', 'dwainaina@gmail.com', 'Household Items', 4.70, 'Kisumu', 'Nakuru', 'Pending', '2025-02-20 13:40:00', NULL, NULL),
(50, 'WB011', 'Brian', 'Koech', '+254710234567', 'bkoech@gmail.com', 'Jane', 'Ndungu', '+254739012345', 'jndungu@gmail.com', 'Electronics', 2.50, 'Eldoret', 'Thika', 'Pending', '2025-02-22 11:25:00', NULL, NULL),
(51, 'WB012', 'Linda', 'Cheruiyot', '+254711345678', 'lcheruiyot@gmail.com', 'Tom', 'Oduor', '+254740123456', 'toduor@gmail.com', 'Books', 3.90, 'Mombasa', 'Kisumu', 'Pending', '2025-02-25 14:15:00', NULL, NULL),
(52, 'WB013', 'Samuel', 'Kiptoo', '+254712456789', 'skiptoo@gmail.com', 'Agnes', 'Mwangi', '+254741234567', 'amwangi@gmail.com', 'Clothing', 2.00, 'Nairobi', 'Eldoret', 'Pending', '2025-02-27 10:30:00', NULL, NULL),
(53, 'WB014', 'Rose', 'Mbugua', '+254713567890', 'rmbugua@gmail.com', 'Joseph', 'Kamau', '+254742345678', 'jkamau@gmail.com', 'Food Items', 1.40, 'Kisumu', 'Nakuru', 'Pending', '2025-02-28 09:45:00', NULL, NULL),
(54, 'WB015', 'Vincent', 'Odhiambo', '+254714678901', 'vodhiambo@gmail.com', 'Cynthia', 'Wangari', '+254743456789', 'cwangari@gmail.com', 'Spare Parts', 6.20, 'Eldoret', 'Mombasa', 'Pending', '2025-03-02 12:50:00', NULL, NULL),
(55, 'WB016', 'Lucy', 'Muiruri', '+254715789012', 'lmuiruri@gmail.com', 'Victor', 'Kinyanjui', '+254744567890', 'vkinyanjui@gmail.com', 'Tools', 2.70, 'Nairobi', 'Kisumu', 'Pending', '2025-03-04 14:30:00', NULL, NULL),
(56, 'WB017', 'Andrew', 'Muthama', '+254716890123', 'amuthama@gmail.com', 'Christine', 'Nduta', '+254745678901', 'cnduta@gmail.com', 'Household Items', 3.10, 'Kisumu', 'Nakuru', 'Pending', '2025-03-06 08:10:00', NULL, NULL),
(57, 'WB018', 'Pauline', 'Omondi', '+254717901234', 'pomondi@gmail.com', 'Geoffrey', 'Kimani', '+254746789012', 'gkimani@gmail.com', 'Art Supplies', 4.50, 'Eldoret', 'Thika', 'Pending', '2025-03-08 15:20:00', NULL, NULL),
(58, 'WB019', 'Francis', 'Kariuki', '+254718012345', 'fkariuki@gmail.com', 'Edith', 'Wambui', '+254747890123', 'ewambui@gmail.com', 'Documents', 1.90, 'Nairobi', 'Mombasa', 'Pending', '2025-03-10 09:00:00', NULL, NULL),
(59, 'WB020', 'Mercy', 'Wafula', '+254719123456', 'mwafula@gmail.com', 'Stephen', 'Ochieng', '+254748901234', 'sochieng@gmail.com', 'Cosmetics', 2.80, 'Kisumu', 'Nakuru', 'Delivered', '2025-03-12 13:00:00', NULL, 12),
(60, 'WB021', 'James', 'Mutua', '+254712345678', 'jmutua@gmail.com', 'Grace', 'Wanjiru', '+254723456789', 'gwanjiru@gmail.com', 'Documents', 1.20, 'Nairobi', 'Mombasa', 'Pending', '2025-02-01 09:15:00', NULL, NULL),
(61, 'WB022', 'Peter', 'Salasya', '+254787564352', 'salasya@gmail.com', 'Kimani', 'Mugo', '+254789657431', 'mugo@gmail.com', 'Documents', 0.10, 'Nairobi', 'Nairobi', 'Pending', '2025-03-24 15:09:54', 4, NULL),
(62, 'WB023', 'Peter', 'Salasya', '+254787564352', 'salasya@gmail.com', 'Kimani', 'Mugo', '+254789657431', 'mugo@gmail.com', 'Documents', 0.10, 'Nairobi', 'Nairobi', 'Pending', '2025-03-24 15:10:44', 4, NULL),
(63, 'WB024', 'maxwel', 'otieno', '0768345654', 'maxwel@gmail.com', 'Purity', 'achieng', '0767453645', 'purity@gmail.com', 'Food items', 5.00, 'Nairobi', 'Nairobi', 'Pending', '2025-03-24 16:24:36', 5, NULL),
(64, 'WB025', 'maxwel', 'otieno', '0768345654', 'maxwel@gmail.com', 'Purity', 'achieng', '0767453645', 'purity@gmail.com', 'Food items', 5.00, 'Nairobi', 'Nairobi', 'Pending', '2025-03-24 16:25:27', 5, NULL),
(65, 'WB026', 'maxwel', 'otieno', '0712345678', 'maxwel@gmail.com', 'Brian', 'Mogaka', '0115668543', 'mogaka@gmail.com', 'gym equipment', 30.00, 'Nairobi', 'Nairobi', 'Pending', '2025-03-25 22:28:09', 5, NULL),
(66, 'WB027', 'maxwel', 'otieno', '0768345654', 'musumbacarlin@gmail.com', 'kilonzi', 'muthama', '0758493842', 'musumbacarlin@gmail.com', 'seedlings', NULL, 'Nairobi', 'Nairobi', 'Pending', '2025-03-26 13:23:46', 5, NULL),
(67, 'WB028', 'maxwel', 'otieno', '0768345654', 'musumbacarlin@gmail.com', 'kilonzi', 'muthama', '0758493842', 'musumbacarlin@gmail.com', 'gym equipment', 50.00, 'Nairobi', 'Nairobi', 'In Transit', '2025-03-26 13:28:55', 5, 9),
(68, 'WB029', 'CARLIN', 'MUSUMBA', '0768345654', 'musumbacarlin@gmail.com', 'Mundia', 'Omeno', '+254777074212', 'omenomundia47@gmail.com', 'gym equipment', 70.00, 'Nairobi', 'Nairobi', 'Pending', '2025-03-26 14:12:01', 5, NULL),
(69, 'WB030', 'CARLIN', 'MUSUMBA', '0768345654', 'musumbacarlin@gmail.com', 'Mundia', 'Omeno', '+254777074212', 'omenomundia47@gmail.com', 'Food items', 50.00, 'Nairobi', 'Nairobi', 'Delivered', '2025-03-26 15:39:50', 5, 12),
(70, 'WB031', 'Daniel', 'Miheso', '0765834562', 'musumbacarlin@gmail.com', 'Brian', 'Magoma', '0783645827', 'musumbacarlin@gmail.com', 'Electronics', 5.00, 'Nairobi', 'Nairobi', 'Pending', '2025-03-26 22:14:34', 5, NULL),
(71, 'WB032', 'Carlin', 'MUSUMBA', '0765834562', 'musumbacarlin@gmail.com', 'Mundia', 'Omeno', '0783645827', 'omenomundia47@gmail.com', 'Electronics', 5.00, 'Nairobi', 'Nairobi', 'Pending', '2025-03-27 15:56:08', 5, NULL),
(72, 'WB033', 'Carlin', 'MUSUMBA', '0765834562', 'musumbacarlin@gmail.com', 'Mundia', 'Omeno', '0783645827', 'omenomundia47@gmail.com', 'Laptop', 2.00, 'Nairobi', 'Nairobi', 'Pending', '2025-03-27 16:01:29', 3, NULL),
(73, 'WB034', 'peter', 'otieno', '0765834562', 'musumbacarlin@gmail.com', 'Jane', 'Njoroge', '0783645827', 'musumbacarlin@gmail.com', 'Laptop', 2.00, 'Nairobi - Industrial Area', 'Nairobi - Karen', 'In Transit', '2025-04-02 14:16:23', 19, 12);

-- --------------------------------------------------------

--
-- Table structure for table `tracking_history`
--

CREATE TABLE `tracking_history` (
  `id` int(11) NOT NULL,
  `waybill_number` varchar(50) NOT NULL,
  `status` varchar(255) NOT NULL,
  `date_created` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Admin','Courier','Floor_Manager') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `username`, `email`, `password`, `role`) VALUES
(1, 'MULINDI', 'Musumba', 'MUSUMBAMULINDI', 'admin@admin.com', '$2y$10$s98IYZSlKYxjh/HhzfCpnOo1bpTUXV3jsm1IFgLoYEZfAzlz/IS72', 'Admin'),
(2, 'JOHN', 'NJENGA', 'johnNjenga', 'johnnjenga@courier.com', '$2y$10$yQsRXAAVa94jL72mFN/SGeqQmd2eGI3oMrcmQuPdioq8DDDOuYZDu', 'Courier'),
(3, 'Daniel', 'Mboya', 'danielMboya', 'danielMboya@gmail.com', '$2y$10$Ydh2.t7bR6jPuC.Lr04KE.b93wZIZ/cBXHssNWoMLTs1F1./fSfxW', 'Courier'),
(4, 'Mark', 'Peter', 'markPeter', 'markPeter@gmail.com', '$2y$10$hvLAaSyB/snFfuli/mLxieF598c5bacsK8BhxrKbhuRDhCMQtlEsW', 'Courier'),
(5, 'Eliakim', 'Ogamba', 'eliakimOgamba', 'eliakimOgamba@gmail.com', '$2y$10$NFBMCymr1B.3G9EvidfTDeueBFfVst9d8tQj8uNHUbBAN4Zl8tirm', 'Courier'),
(6, 'Daniel', 'Kibet', 'danielKibet', 'danielKibet@gmail.com', '$2y$10$e9g.lbG41BjtQmINiyzjauzd7eA/qoTRF4gz5P5zm7a/JvJHPZbS.', 'Courier'),
(7, 'Florence', 'Akoth', 'florenceAkoth', 'florenceAkoth@gmail.com', '$2y$10$SAz72ceKMwfM131/66TGzOep4seiVqzb9lkGJcjCLIXxR6ZS05b0S', 'Courier'),
(8, 'Mark', 'Oliech', 'markOliech', 'markOliech@gmail.com', '$2y$10$IrMRhdHt1hA9l5cjYBHHsumthi3EH2eudvi4kR4GygOO2yazUOsGm', 'Courier'),
(9, 'David', 'Kioko', 'davidKioko', 'davidKioko@gmail.com', '$2y$10$OAnbfO7/a8o6w94mo1uv9OEwqop8a3yJtAzwTXnHsNlLjF.yofDgm', 'Courier'),
(10, 'Vincent', 'Were', 'vincentWere', 'vincentWere@gmail.com', '$2y$10$npJ/d8WnFB9m3JIFwRjgbOkzQNcyEVumRR.IHSikTOFpPLfNPQFK2', 'Courier'),
(11, 'Cleo', 'Kibet', 'cleoKibet', 'cleoKibet@gmail.com', '$2y$10$jHlXw.CufyGpCoQJLRHeHeRdA6Lk2f5oX1M2Va2Hh/7uocFIH.UbO', 'Courier'),
(12, 'Tony', 'Ananda', 'tonyAnanda', 'tonyAnanda@gmail.com', '$2y$10$5651QIsI3sx/TK5ArHilveQMAHDSGWwiozSIbihXgKgmWax3F4ks6', 'Courier'),
(13, 'Felix', 'Wafula', 'felixWafula', 'felixWafula@gmail.com', '$2y$10$yE3F7i2.18zVMVglB8amaObUrzm3mX3pnn4As8JD3.plDs8frSmyK', 'Courier'),
(14, 'Dennis', 'Khaniri', 'dennisKhaniri', 'dennisKhaniri@gmail.com', '$2y$10$YPi7zsmVe3EVhpEe1cH08Oe634Hdgi9Me/NuR63Jj9sT.5w9gzhqS', 'Courier'),
(15, 'Wolde', 'Dawe', 'woldeDawe', 'woldeDawe@gmail.com', '$2y$10$JUNTdO9HRSPov7ViC/ypQOF.4hQhWe5w3F/f/Lp2iqnslRko.w0qK', 'Floor_Manager'),
(16, 'Paul', 'Muiruri', 'paulMuiruri', 'paulMuiruri@gmail.com', '$2y$10$gheuLaLjKX6ATDXJAX2IVefWpF/LF.JvUzJDMyyUpq.tlIZ1DZTJy', 'Floor_Manager'),
(17, 'Martin', 'Shikuku', 'martinShikuku', 'martinShikuku@gmail.com', '$2y$10$csLpwfxDkXs4gRkUEcI5hu1FdFpQWXHgeKtbQt0i8NBniJbF1PQ76', 'Floor_Manager'),
(18, 'Mercy', 'Wanini', 'mercyWanini', 'mercyWanini@gmail.com', '$2y$10$8x/uUm/pQkTBZoL7seb/2eB7ikiXlObnug7PfzBfhN03s8F/22jOO', 'Floor_Manager'),
(19, 'Cheryl', 'Airo', 'cherylairo', 'cherylairo@gmail.com', '$2y$10$.NON2Lfj31hUouRpIdKEkudDoZo5KY1v1e.7CgmUoGPHr70Rn9xh6', 'Floor_Manager');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`branch_id`),
  ADD UNIQUE KEY `branch_name` (`branch_name`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `parcels`
--
ALTER TABLE `parcels`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tracking_id` (`tracking_id`),
  ADD KEY `courier_id` (`courier_id`),
  ADD KEY `fk_parcels_client` (`client_id`);

--
-- Indexes for table `tracking_history`
--
ALTER TABLE `tracking_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_waybill_number` (`waybill_number`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `branch_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `parcels`
--
ALTER TABLE `parcels`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `tracking_history`
--
ALTER TABLE `tracking_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `parcels`
--
ALTER TABLE `parcels`
  ADD CONSTRAINT `fk_parcels_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`),
  ADD CONSTRAINT `parcels_ibfk_1` FOREIGN KEY (`courier_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `tracking_history`
--
ALTER TABLE `tracking_history`
  ADD CONSTRAINT `fk_waybill_number` FOREIGN KEY (`waybill_number`) REFERENCES `parcels` (`tracking_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
