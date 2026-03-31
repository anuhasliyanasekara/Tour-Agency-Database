-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 29, 2025 at 10:31 AM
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
-- Database: `holidayhaven`
--
CREATE DATABASE IF NOT EXISTS `holidayhaven` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `holidayhaven`;

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `Booking_id` varchar(5) NOT NULL,
  `Agent_id` varchar(5) NOT NULL,
  `Guide_id` varchar(5) NOT NULL,
  `Vehicle_registration_number` varchar(15) NOT NULL,
  `Booking_date` date DEFAULT NULL,
  `Travel_start_date` date DEFAULT NULL,
  `Travel_end_date` date DEFAULT NULL,
  `No_travellers` int(11) DEFAULT NULL,
  `Booking_status` varchar(20) DEFAULT NULL,
  `Flight_details` varchar(200) DEFAULT NULL,
  `Language_Preferences` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`Booking_id`, `Agent_id`, `Guide_id`, `Vehicle_registration_number`, `Booking_date`, `Travel_start_date`, `Travel_end_date`, `No_travellers`, `Booking_status`, `Flight_details`, `Language_Preferences`) VALUES
('B001', 'S003', 'S002', 'CAR-001', '2025-10-05', '2025-11-10', '2025-11-17', 2, 'Completed', 'EK450', 'English'),
('B002', 'S006', 'S010', 'CAR-001', '2025-09-28', '2025-12-15', '2025-12-20', 7, 'Confirmed', 'QR653', 'English'),
('B003', 'S009', 'S010', 'CAR-003', '2025-11-12', '2026-04-15', '2026-04-21', 1, 'Pending', 'SQ321', 'English'),
('B004', 'S012', 'S008', 'CAR-004', '2025-11-15', '2026-05-12', '2026-05-18', 4, 'Confirmed', 'UL305', 'Tamil'),
('B005', 'S014', 'S013', 'CAR-005', '2025-10-20', '2025-11-05', '2025-11-15', 2, 'Completed', 'EK349', 'Sinhala'),
('B006', 'S009', 'S002', 'CAR-003', '2025-10-20', '2025-12-01', '2025-12-07', 6, 'Confirmed', 'EK400', 'English'),
('B007', 'S003', 'S010', 'CAR-004', '2025-10-30', '2025-12-20', '2025-12-27', 14, 'Confirmed', 'SL240', 'English'),
('B008', 'S009', 'S008', 'CAR-005', '2025-08-15', '2025-11-12', '2025-11-18', 4, 'Completed', 'UL300', 'Tamil'),
('B009', 'S006', 'S013', 'CAR-003', '2025-08-10', '2025-11-20', '2025-11-25', 6, 'Completed', 'UC900', 'English'),
('B010', 'S014', 'S013', 'CAR-001', '2025-09-10', '2025-11-02', '2025-11-09', 4, 'Completed', 'EK500', 'Sinhala'),
('B011', 'S006', 'S002', 'CAR-002', '2025-08-15', '2025-11-12', '2025-11-17', 2, 'Completed', 'EL450', 'English'),
('B012', 'S003', 'S010', 'CAR-001', '2025-10-25', '2025-11-18', '2025-11-24', 8, 'Completed', 'QF101', 'English'),
('B013', 'S012', 'S008', 'CAR-004', '2025-11-01', '2025-11-22', '2025-11-29', 3, 'Completed', 'MH202', 'Tamil'),
('B014', 'S006', 'S002', 'CAR-002', '2025-10-28', '2025-11-14', '2025-11-21', 5, 'Completed', 'CX300', 'English'),
('B015', 'S014', 'S013', 'CAR-005', '2025-11-05', '2025-11-25', '2025-12-02', 4, 'Confirmed', 'GA400', 'Sinhala');

-- --------------------------------------------------------

--
-- Table structure for table `booking_list`
--

CREATE TABLE `booking_list` (
  `Package_id` varchar(5) NOT NULL,
  `Booking_id` varchar(5) NOT NULL,
  `Customer_id` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking_list`
--

INSERT INTO `booking_list` (`Package_id`, `Booking_id`, `Customer_id`) VALUES
('P001', 'B001', 'C001'),
('P001', 'B005', 'C005'),
('P002', 'B002', 'C002'),
('P003', 'B003', 'C003'),
('P004', 'B004', 'C004'),
('P005', 'B008', 'C003'),
('P006', 'B006', 'C004'),
('P006', 'B009', 'C004'),
('P007', 'B007', 'C003'),
('P007', 'B013', 'C007'),
('P008', 'B010', 'C005'),
('P008', 'B014', 'C008'),
('P009', 'B011', 'C001'),
('P009', 'B015', 'C002'),
('P010', 'B012', 'C006');

-- --------------------------------------------------------

--
-- Table structure for table `booking_specialrequirment`
--

CREATE TABLE `booking_specialrequirment` (
  `Booking_id` varchar(5) NOT NULL,
  `Special_requirement` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking_specialrequirment`
--

INSERT INTO `booking_specialrequirment` (`Booking_id`, `Special_requirement`) VALUES
('B001', 'Vegetarian Meal'),
('B001', 'Wheelchair Access'),
('B002', 'Extra Luggage'),
('B003', 'Child Seat'),
('B003', 'Gluten-Free Meal'),
('B004', 'Airport Assistance'),
('B005', 'Quiet Room'),
('B006', 'Lactose intolerant'),
('B008', 'Child Seat'),
('B009', 'Early Dinner'),
('B011', 'Vegetarian Meal'),
('B012', 'Family Rooms'),
('B013', 'Morning Tea'),
('B015', 'separate Rooms');

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `Customer_id` varchar(5) NOT NULL,
  `Customer_number` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`Customer_id`, `Customer_number`) VALUES
('C001', '0719823456'),
('C001', '0771112233'),
('C002', '0756677889'),
('C003', '0773459812'),
('C004', '0762244668'),
('C004', '0762449868'),
('C005', '0713344552'),
('C006', '0775556677'),
('C007', '0789998888'),
('C008', '0761112222');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `Customer_id` varchar(5) NOT NULL,
  `Agent_id` varchar(5) NOT NULL,
  `Customer_Fname` varchar(50) DEFAULT NULL,
  `Customer_Lname` varchar(50) DEFAULT NULL,
  `Customer_email` varchar(100) DEFAULT NULL,
  `Customer_NIC` varchar(20) DEFAULT NULL,
  `Customer_passport_details` varchar(30) DEFAULT NULL,
  `Customer_nationality` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`Customer_id`, `Agent_id`, `Customer_Fname`, `Customer_Lname`, `Customer_email`, `Customer_NIC`, `Customer_passport_details`, `Customer_nationality`) VALUES
('C001', 'S003', 'Aravinda', 'Silva', 'aravinda@gmail.com', '902345678V', 'P1234567', 'Sri Lankan'),
('C002', 'S006', 'Thilini', 'Perera', 'thilini@gmail.com', '904565598V', NULL, 'Sri Lankan'),
('C003', 'S009', 'Kasun', 'Jayasekara', 'kasun@gmail.com', '853214567V', 'P1112223', 'Sri Lankan'),
('C004', 'S012', 'Ishara', 'Nirmal', 'ishara@gmail.com', '921234567V', 'P7776665', 'Sri Lankan'),
('C005', 'S014', 'Mahela', 'Wijeratne', 'mahela@gmail.com', '921874567V', NULL, 'Sri Lankan'),
('C006', 'S003', 'John', 'Perera', 'john.p@gmail.com', '901234567V', 'P8889991', 'British'),
('C007', 'S006', 'Dan', 'Priyasad', 'peter.marcus@gmail.com', '911234567V', 'P8889992', 'American'),
('C008', 'S009', 'Sarah', 'Johnson', 'sarah.j@gmail.com', '871234567V', 'P8889993', 'Australian');

-- --------------------------------------------------------

--
-- Table structure for table `customer_pay`
--

CREATE TABLE `customer_pay` (
  `Customer_id` varchar(5) NOT NULL,
  `Payment_id` varchar(5) NOT NULL,
  `Loyalty_points` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_pay`
--

INSERT INTO `customer_pay` (`Customer_id`, `Payment_id`, `Loyalty_points`) VALUES
('C001', 'PY001', 50),
('C001', 'PY002', 73),
('C001', 'PY017', 101),
('C002', 'PY003', 50),
('C002', 'PY004', 120),
('C002', 'PY022', 165),
('C002', 'PY023', 201),
('C003', 'PY005', 4),
('C003', 'PY006', 20),
('C003', 'PY012', 96),
('C003', 'PY013', 132),
('C003', 'PY014', 158),
('C004', 'PY007', 70),
('C004', 'PY008', 105),
('C004', 'PY010', 135),
('C004', 'PY011', 155),
('C004', 'PY015', 190),
('C005', 'PY009', 12),
('C005', 'PY016', 32),
('C006', 'PY018', 60),
('C006', 'PY019', 81),
('C007', 'PY020', 22),
('C008', 'PY021', 20);

-- --------------------------------------------------------

--
-- Table structure for table `driver`
--

CREATE TABLE `driver` (
  `Staff_id` varchar(5) NOT NULL,
  `Driver_license` varchar(30) DEFAULT NULL,
  `Driver_status` varchar(20) DEFAULT NULL,
  `License_expiry_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `driver`
--

INSERT INTO `driver` (`Staff_id`, `Driver_license`, `Driver_status`, `License_expiry_date`) VALUES
('S001', 'DL-0001', 'Active', '2027-05-10'),
('S004', 'DL-0002', 'Active', '2026-11-22'),
('S007', 'DL-0003', 'Inactive', '2028-03-14'),
('S011', 'DL-0004', 'Active', '2027-09-30'),
('S015', 'DL-0005', 'Active', '2029-01-19');

-- --------------------------------------------------------

--
-- Table structure for table `package`
--

CREATE TABLE `package` (
  `Package_id` varchar(5) NOT NULL,
  `Package_name` varchar(100) DEFAULT NULL,
  `Package_category` varchar(50) DEFAULT NULL,
  `Duration` int(11) DEFAULT NULL,
  `Price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package`
--

INSERT INTO `package` (`Package_id`, `Package_name`, `Package_category`, `Duration`, `Price`) VALUES
('P001', 'Japan', 'Cultural', 7, 712000.00),
('P002', 'Thailand', 'Family', 5, 195000.00),
('P003', 'Malaysia', 'Leisure', 5, 158500.00),
('P004', 'Dubai', 'Luxury', 6, 315000.00),
('P005', 'Europe', 'Leisure', 10, 1025000.00),
('P006', 'Singapore', 'Luxury', 6, 145000.00),
('P007', 'Korea', 'Cultural', 7, 250000.00),
('P008', 'Australia', 'Adventure', 10, 210000.00),
('P009', 'Turkey', 'Adventure', 9, 450000.00),
('P010', 'Egypt', 'Leisure', 7, 280000.00);

-- --------------------------------------------------------

--
-- Table structure for table `package_destination`
--

CREATE TABLE `package_destination` (
  `Package_id` varchar(5) NOT NULL,
  `Destination` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_destination`
--

INSERT INTO `package_destination` (`Package_id`, `Destination`) VALUES
('P001', 'Hiroshima'),
('P001', 'Kyoto'),
('P001', 'Nara'),
('P001', 'Osaka'),
('P001', 'Tokyo'),
('P002', 'Bangkok'),
('P002', 'ChiangMai'),
('P002', 'Krabi'),
('P002', 'Pattaya'),
('P002', 'Phuket'),
('P003', 'Ipoh'),
('P003', 'KualaLumpur'),
('P003', 'Langkawi'),
('P003', 'Malacca'),
('P003', 'Penang'),
('P004', 'AbuDhabi'),
('P004', 'Ajman'),
('P004', 'DubaiCity'),
('P004', 'Fujairah'),
('P004', 'Sharjah'),
('P005', 'Amsterdam'),
('P005', 'Berlin'),
('P005', 'London'),
('P005', 'Paris'),
('P005', 'Rome'),
('P006', 'GardensbytheBay'),
('P006', 'SentosaIsland'),
('P006', 'SingaporeCity'),
('P007', 'Busan'),
('P007', 'Gyeongju'),
('P007', 'Seoul'),
('P008', 'GoldCoast'),
('P008', 'Melbourne'),
('P008', 'Sydney'),
('P009', 'Cappadocia'),
('P009', 'Istanbul'),
('P009', 'Pamukkale'),
('P010', 'Aswan'),
('P010', 'Cairo'),
('P010', 'Luxor');

-- --------------------------------------------------------

--
-- Table structure for table `package_exclusion`
--

CREATE TABLE `package_exclusion` (
  `Package_id` varchar(5) NOT NULL,
  `Exclusion` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_exclusion`
--

INSERT INTO `package_exclusion` (`Package_id`, `Exclusion`) VALUES
('P001', 'Dinner'),
('P001', 'Lunch'),
('P002', 'Snorkeling Gear Rental'),
('P002', 'Travel Insurance'),
('P003', 'Night Market Visits'),
('P003', 'Private Car Rental'),
('P004', 'Helicopter Tour'),
('P004', 'Shopping at Malls'),
('P005', 'River Cruise in Amsterdam'),
('P005', 'Travel Insurance'),
('P006', 'Dinner'),
('P006', 'Optional shows'),
('P007', 'Optional excursions'),
('P007', 'Visa fees '),
('P008', 'Adventure sports fees'),
('P008', 'Personal expenses'),
('P009', 'Optional private tours'),
('P009', 'Personal shopping'),
('P010', 'Alcoholic drinks'),
('P010', 'Spa treatments');

-- --------------------------------------------------------

--
-- Table structure for table `package_inclusion`
--

CREATE TABLE `package_inclusion` (
  `Package_id` varchar(5) NOT NULL,
  `Inclusion` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_inclusion`
--

INSERT INTO `package_inclusion` (`Package_id`, `Inclusion`) VALUES
('P001', 'Breakfast at Kyoto Ryokan'),
('P001', 'Hotel Stay in Tokyo'),
('P002', 'Muay Thai Experience'),
('P002', 'Thai Cooking Class'),
('P003', 'Batik Workshop'),
('P003', 'Cultural Village Tour'),
('P004', 'Burj Khalifa Observation Deck'),
('P004', 'Dhow Cruise Dinner'),
('P005', 'Eurostar Train to London'),
('P005', 'Louvre Museum Visit'),
('P006', 'Gardens by the Bay tickets'),
('P006', 'Sentosa entry'),
('P007', 'Cultural show tickets'),
('P007', 'Guided Seoul tour'),
('P008', 'Blue Mountains tour'),
('P008', 'Daily breakfast'),
('P009', 'Guided Istanbul tour'),
('P009', 'Pamukkale entrance'),
('P010', 'Guided temple tours'),
('P010', 'Nile cruise cabin');

-- --------------------------------------------------------

--
-- Table structure for table `package_itinerary`
--

CREATE TABLE `package_itinerary` (
  `Package_id` varchar(5) NOT NULL,
  `Itinerary` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_itinerary`
--

INSERT INTO `package_itinerary` (`Package_id`, `Itinerary`) VALUES
('P001', 'Day 1 – Arrive Tokyo and city highlights'),
('P001', 'Day 2 – Tokyo full day: Asakusa, Shibuya'),
('P001', 'Day 3 – Mt Fuji excursion and countryside'),
('P002', 'Day 1 – Arrive Bangkok and river cruise'),
('P002', 'Day 2 – Bangkok temples & market tour'),
('P002', 'Day 3 – Fly to Chiang Mai: cultural tour'),
('P003', 'Day 1 – Arrive Kuala Lumpur, city tour'),
('P003', 'Day 2 – Penang heritage & street food'),
('P003', 'Day 3 – Langkawi island activities'),
('P004', 'Day 1 – Arrive Dubai and Dhow cruise evening'),
('P004', 'Day 2 – Dubai city tour & Burj Khalifa'),
('P004', 'Day 3 – Abu Dhabi day trip & Sheikh Zayed Mosque'),
('P005', 'Day 1 – Paris highlights & Seine cruise'),
('P005', 'Day 2 – London: Westminster & Thames'),
('P005', 'Day 3 – Rome: Colosseum & Vatican'),
('P006', 'Day 1 – Marina Bay Sands'),
('P006', 'Day 2 – Sentosa Island adventure'),
('P006', 'Day 3 – Night safari experience'),
('P007', 'Day 1 – Seoul Palace Tour'),
('P007', 'Day 2 – Busan Beach Visit'),
('P007', 'Day 3 – Traditional village visit'),
('P008', 'Day1 - Sydney Opera House'),
('P008', 'Day2 - Blue Mountains'),
('P008', 'Day3 - City tour'),
('P009', 'Day1 - Istanbul City'),
('P009', 'Day2 - Hagia Sophia'),
('P009', 'Day3 - Cappadocia hot air balloon'),
('P010', 'Day1 - Cairo pyramids tour'),
('P010', 'Day2 - Egyptian museum'),
('P010', 'Day3 - Nile cruise');

-- --------------------------------------------------------

--
-- Table structure for table `package_special_requirment`
--

CREATE TABLE `package_special_requirment` (
  `Package_id` varchar(5) NOT NULL,
  `Special_requirment` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_special_requirment`
--

INSERT INTO `package_special_requirment` (`Package_id`, `Special_requirment`) VALUES
('P001', 'Comfortable Walking Shoes'),
('P001', 'Japan Rail Pass Recommended'),
('P002', 'Swimwear for Beaches'),
('P002', 'Vaccination Certificate Recommended'),
('P003', 'Light Clothing for Hot Climate'),
('P003', 'Malaysian SIM Card Recommended'),
('P004', 'Travel Insurance Mandatory'),
('P004', 'Valid Passport Required'),
('P005', 'Euro Travel Pass Recommended'),
('P005', 'Schengen Visa Required'),
('P006', 'Comfortable shoes'),
('P006', 'Passport valid (6+ months)'),
('P007', 'Hiking gear'),
('P007', 'Winter clothing'),
('P008', 'Australian ETA'),
('P008', 'Sun’s cream'),
('P009', 'Torches for caves'),
('P009', 'Travel insurance'),
('P010', 'Passport valid (6+ months)'),
('P010', 'Yellow fever vaccination');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `Payment_id` varchar(5) NOT NULL,
  `Booking_id` varchar(5) NOT NULL,
  `Payment_amount` decimal(10,2) DEFAULT NULL,
  `Payment_date` date DEFAULT NULL,
  `Payment_type` varchar(20) DEFAULT NULL,
  `Payment_method` varchar(20) DEFAULT NULL,
  `Payment_details` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`Payment_id`, `Booking_id`, `Payment_amount`, `Payment_date`, `Payment_type`, `Payment_method`, `Payment_details`) VALUES
('PY001', 'B001', 500000.00, '2025-10-10', 'Advance', 'Cash', 'Aravinda'),
('PY002', 'B001', 212000.00, '2025-11-01', 'Full', 'Card', NULL),
('PY003', 'B002', 500000.00, '2025-10-05', 'Advance', 'Cash', NULL),
('PY004', 'B002', 600000.00, '2025-11-10', 'Full', 'Cash', 'Paid'),
('PY005', 'B003', 42500.00, '2025-11-15', 'Advance', 'Bank Transfer', 'Holidayhaven'),
('PY006', 'B003', 116000.00, '2025-11-25', 'Full', 'Bank Transfer', 'Payment'),
('PY007', 'B004', 700000.00, '2025-11-18', 'Advance', 'Card', 'DubaiTour'),
('PY008', 'B004', 350000.00, '2025-11-28', 'Full', 'Card', 'FinalPayment'),
('PY009', 'B005', 120000.00, '2025-10-25', 'Full', 'Card', 'FullyPaid'),
('PY010', 'B006', 300000.00, '2025-10-22', 'Advance', 'Cash', NULL),
('PY011', 'B006', 195000.00, '2025-11-01', 'Full', 'Cash', 'Completed'),
('PY012', 'B007', 800000.00, '2025-11-05', 'Advance', 'Bank Transfer', NULL),
('PY013', 'B007', 420000.00, '2025-11-20', 'Full', 'Bank Transfer', 'GroupPayment'),
('PY014', 'B008', 250000.00, '2025-08-20', 'Full', 'Card', 'Completed'),
('PY015', 'B009', 350000.00, '2025-08-15', 'Full', 'Cash', NULL),
('PY016', 'B010', 200000.00, '2025-09-15', 'Full', 'Card', 'PaymentTour'),
('PY017', 'B011', 180000.00, '2025-08-18', 'Full', 'Cash', NULL),
('PY018', 'B012', 600000.00, '2025-11-01', 'Advance', 'Bank Transfer', 'GroupBooking'),
('PY019', 'B012', 210000.00, '2025-11-18', 'Full', 'Bank Transfer', 'FinalPayment'),
('PY020', 'B013', 220000.00, '2025-11-10', 'Full', 'Card', NULL),
('PY021', 'B014', 195000.00, '2025-10-28', 'Full', 'Cash', 'FamilyTour'),
('PY022', 'B015', 450000.00, '2025-11-05', 'Advance', 'Card', 'AdventureTour'),
('PY023', 'B015', 360000.00, '2025-11-25', 'Full', 'Bank Transfer', 'Balance');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `Staff_id` varchar(5) NOT NULL,
  `Company_email` varchar(50) DEFAULT NULL,
  `Staff_Fname` varchar(50) NOT NULL,
  `Staff_Lname` varchar(50) NOT NULL,
  `Age` int(3) DEFAULT NULL,
  `Gender` varchar(10) DEFAULT NULL,
  `Role` varchar(20) DEFAULT NULL,
  `Contact_number` varchar(15) DEFAULT NULL,
  `Experience` int(2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`Staff_id`, `Company_email`, `Staff_Fname`, `Staff_Lname`, `Age`, `Gender`, `Role`, `Contact_number`, `Experience`) VALUES
('S001', 'kamal.perera@GlobalTravels.com', 'Kamal', ' Perera', 35, 'Male', 'Driver', '0712345678', 10),
('S002', 'john.fedric@GlobalTravels.com', 'John', 'Fedric', 28, 'Male', 'Tour Guide', '0712345679', 5),
('S003', 'sampath.fernando@GlobalTravels.com', 'Sampath', ' Fernando', 40, 'Male', 'Travel Agent', '0712345680', 12),
('S004', 'dilini.kumari@GlobalTravels.com', 'Dilini ', 'Kumari', 30, 'Female', 'Driver', '0712345681', 8),
('S005', 'ranil.jayasinghe@GlobalTravels.com', 'Ranil ', 'Jayasinghe', 32, 'Male', 'Tour Guide', '0712345682', 7),
('S006', 'oshadi.weerasinghe@GlobalTravels.com', 'Oshadi ', 'Weerasinghe', 27, 'Female', 'Travel Agent', '0712345683', 4),
('S007', 'sunil.rathnayake@GlobalTravels.com', 'Sunil ', 'Rathnayake', 45, 'Male', 'Driver', '0712345684', 20),
('S008', 'tharushi.wijesinghe@GlobalTravels.com', 'Tharushi', ' Wijesinghe', 33, 'Female', 'Tour Guide', '0712345685', 9),
('S009', 'prasanna.mendis@GlobalTravels.com', 'Prasanna ', 'Mendis', 38, 'Male', 'Travel Agent', '0712345686', 15),
('S010', 'peter.marcus@GlobalTravels.com', 'Peter', 'Marcus', 29, 'Male', 'Tour Guide', '0712345687', 6),
('S011', 'jagath.karunaratne@GlobalTravels.com', 'Jagath ', 'Karunaratne', 41, 'Male', 'Driver', '0712345688', 18),
('S012', 'ayomi.samarasinghe@GlobalTravels.com', 'Ayomi ', 'Samarasinghe', 26, 'Female', 'Travel Agent', '0712345689', 3),
('S013', 'niranjan.abeywardena@GlobalTravels.com', 'Niranjan ', 'Abeywardena', 36, 'Male', 'Tour Guide', '0712345690', 11),
('S014', 'sanduni.jayawardena@GlobalTravels.com', 'Sanduni ', 'Jayawardena', 31, 'Female', 'Travel Agent', '0712345691', 7),
('S015', 'asela.bandara@GlobalTravels.com', 'Asela ', 'Bandara', 34, 'Male', 'Driver', '0712345692', 9);

-- --------------------------------------------------------

--
-- Table structure for table `tourguide`
--

CREATE TABLE `tourguide` (
  `Staff_id` varchar(5) NOT NULL,
  `Tour_guide_license` varchar(30) DEFAULT NULL,
  `Tour_guide_language` varchar(50) DEFAULT NULL,
  `Tour_guide_status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tourguide`
--

INSERT INTO `tourguide` (`Staff_id`, `Tour_guide_license`, `Tour_guide_language`, `Tour_guide_status`) VALUES
('S002', 'TG102', 'English', 'Active'),
('S005', 'TG205', 'English', 'Inactive'),
('S008', 'TG334', 'Tamil', 'Active'),
('S010', 'TG412', 'English', 'Active'),
('S013', 'TG599', 'Sinhala', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `travelagent`
--

CREATE TABLE `travelagent` (
  `Staff_id` varchar(5) NOT NULL,
  `Agent_language` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `travelagent`
--

INSERT INTO `travelagent` (`Staff_id`, `Agent_language`) VALUES
('S003', 'Sinhala'),
('S006', 'English'),
('S009', 'English'),
('S012', 'Tamil'),
('S014', 'Sinhala');

-- --------------------------------------------------------

--
-- Table structure for table `traveller`
--

CREATE TABLE `traveller` (
  `Traveller_id` varchar(5) NOT NULL,
  `Traveller_Fname` varchar(50) NOT NULL,
  `Traveller_Lname` varchar(50) NOT NULL,
  `Date_of_Birth` date DEFAULT NULL,
  `NIC` varchar(30) DEFAULT NULL,
  `Passport` varchar(30) DEFAULT NULL,
  `Nationality` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `traveller`
--

INSERT INTO `traveller` (`Traveller_id`, `Traveller_Fname`, `Traveller_Lname`, `Date_of_Birth`, `NIC`, `Passport`, `Nationality`) VALUES
('T001', 'Kamal', 'Jayawardena', '1985-02-10', '852963147V', 'N9876543', 'Sri Lankan'),
('T002', 'Nimal', 'Perera', '1990-06-20', '902584125V', 'P6547891', 'Indian'),
('T003', 'Ayesha', 'Fernando', '2015-03-15', NULL, 'CHD998877', 'Sri Lankan'),
('T004', 'Ruwan', 'De Silva', '1982-11-05', '821457963V', 'A1122334', 'Sri Lankan'),
('T005', 'Sithmi', 'Perera', '2018-09-12', NULL, 'CHD224466', 'Sri Lankan'),
('T006', 'Lahiru', 'Kumar', '2008-07-20', '200807200V', 'P556600', 'Australian'),
('T007', 'Maya', 'Jay', '2006-12-01', '20061201V', 'P667788', 'Sri Lankan'),
('T008', 'Ishara', 'Jayasinghe', '1990-04-12', '905623145V', 'PP45678123', 'Chinese'),
('T009', 'Ravindu', 'Wickramasinghe', '1996-09-22', '961234879V', 'PP99887766', 'Sri Lankan'),
('T010', 'Nimali', 'Gamage', '2010-01-15', NULL, 'PP11223344', 'Sri Lankan'),
('T011', 'Kasun', 'Hettiarachchi', '2010-07-10', NULL, 'PP88776655', 'American'),
('T012', 'Sithmi', 'Ariyarathne', '2006-11-30', '200678900123', 'PP66778899', 'Sri Lankan'),
('T013', 'John', 'Fedric', '1988-03-25', '881234567V', 'P6589991', 'British'),
('T014', 'Mary', 'Fedric', '1990-08-15', '901234568V', 'P56589992', 'British'),
('T015', 'Peter', 'Marcus', '1985-12-10', '851234567V', 'P5589993', 'American'),
('T016', 'Lisa', 'Marcus', '2010-06-20', NULL, 'P855494', 'American'),
('T017', 'Sarah', 'Johnson', '1992-04-18', '921234567V', 'P551995', 'Australian'),
('T018', 'David', 'Johnson', '1990-11-30', '901234569V', 'P8889996', 'Australian'),
('T019', 'James', 'Wilson', '1983-09-05', '831234567V', 'P9990001', 'Canadian'),
('T020', 'Emma', 'Wilson', '1985-07-12', '851234568V', 'P9990002', 'Canadian'),
('T021', 'Michael', 'Brown', '1978-02-28', '781234567V', 'P9890003', 'American'),
('T022', 'Sophia', 'Brown', '2008-05-15', NULL, 'P9450004', 'American'),
('T023', 'Robert', 'Taylor', '1991-03-22', '911234567V', 'P9630005', 'British'),
('T024', 'Olivia', 'Taylor', '1993-08-08', '931234568V', 'P8490006', 'British'),
('T025', 'Daniel', 'Thomas', '1986-01-14', '861234569V', 'P0290007', 'Canadian');

-- --------------------------------------------------------

--
-- Table structure for table `traveller_booking`
--

CREATE TABLE `traveller_booking` (
  `Traveller_id` varchar(5) NOT NULL,
  `Booking_id` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `traveller_booking`
--

INSERT INTO `traveller_booking` (`Traveller_id`, `Booking_id`) VALUES
('T001', 'B001'),
('T001', 'B003'),
('T001', 'B011'),
('T001', 'B014'),
('T002', 'B001'),
('T002', 'B011'),
('T002', 'B014'),
('T003', 'B002'),
('T003', 'B004'),
('T003', 'B014'),
('T004', 'B002'),
('T004', 'B004'),
('T004', 'B015'),
('T005', 'B002'),
('T005', 'B005'),
('T005', 'B015'),
('T006', 'B002'),
('T006', 'B006'),
('T006', 'B015'),
('T007', 'B002'),
('T007', 'B006'),
('T007', 'B015'),
('T008', 'B002'),
('T008', 'B006'),
('T008', 'B008'),
('T008', 'B015'),
('T009', 'B002'),
('T009', 'B006'),
('T009', 'B008'),
('T009', 'B015'),
('T010', 'B006'),
('T010', 'B008'),
('T010', 'B015'),
('T011', 'B006'),
('T011', 'B008'),
('T011', 'B015'),
('T012', 'B007'),
('T012', 'B009'),
('T012', 'B015'),
('T013', 'B007'),
('T013', 'B009'),
('T013', 'B012'),
('T014', 'B007'),
('T014', 'B009'),
('T014', 'B012'),
('T015', 'B007'),
('T015', 'B009'),
('T015', 'B012'),
('T016', 'B007'),
('T016', 'B009'),
('T016', 'B012'),
('T017', 'B007'),
('T017', 'B009'),
('T017', 'B012'),
('T018', 'B007'),
('T018', 'B010'),
('T018', 'B012'),
('T019', 'B007'),
('T019', 'B010'),
('T019', 'B012'),
('T020', 'B007'),
('T020', 'B010'),
('T020', 'B012'),
('T021', 'B007'),
('T021', 'B010'),
('T021', 'B013'),
('T022', 'B007'),
('T022', 'B013'),
('T023', 'B007'),
('T023', 'B013'),
('T024', 'B007'),
('T024', 'B014'),
('T025', 'B007'),
('T025', 'B014');

-- --------------------------------------------------------

--
-- Table structure for table `vehicle`
--

CREATE TABLE `vehicle` (
  `Vehicle_registration_number` varchar(15) NOT NULL,
  `Staff_id` varchar(5) NOT NULL,
  `Vehicle_type` varchar(30) DEFAULT NULL,
  `Seating_capacity` int(11) DEFAULT NULL,
  `Vehicle_availability` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vehicle`
--

INSERT INTO `vehicle` (`Vehicle_registration_number`, `Staff_id`, `Vehicle_type`, `Seating_capacity`, `Vehicle_availability`) VALUES
('CAR-001', 'S001', 'Van', 12, 'Available'),
('CAR-002', 'S004', 'Car', 4, 'Available'),
('CAR-003', 'S007', 'SUV', 6, 'Unavailable'),
('CAR-004', 'S011', 'Van', 14, 'Available'),
('CAR-005', 'S015', 'Car', 4, 'Available');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`Booking_id`),
  ADD KEY `fk_Booking_Agent` (`Agent_id`),
  ADD KEY `fk_Booking_Guide` (`Guide_id`),
  ADD KEY `fk_Booking_Vehicle` (`Vehicle_registration_number`);

--
-- Indexes for table `booking_list`
--
ALTER TABLE `booking_list`
  ADD PRIMARY KEY (`Package_id`,`Booking_id`,`Customer_id`),
  ADD KEY `fk_Booking_list_Booking` (`Booking_id`),
  ADD KEY `fk_Booking_list_Customer` (`Customer_id`);

--
-- Indexes for table `booking_specialrequirment`
--
ALTER TABLE `booking_specialrequirment`
  ADD PRIMARY KEY (`Booking_id`,`Special_requirement`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`Customer_id`,`Customer_number`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`Customer_id`),
  ADD KEY `fk_Customer` (`Agent_id`);

--
-- Indexes for table `customer_pay`
--
ALTER TABLE `customer_pay`
  ADD PRIMARY KEY (`Customer_id`,`Payment_id`),
  ADD KEY `Payment_id` (`Payment_id`);

--
-- Indexes for table `driver`
--
ALTER TABLE `driver`
  ADD PRIMARY KEY (`Staff_id`);

--
-- Indexes for table `package`
--
ALTER TABLE `package`
  ADD PRIMARY KEY (`Package_id`);

--
-- Indexes for table `package_destination`
--
ALTER TABLE `package_destination`
  ADD PRIMARY KEY (`Package_id`,`Destination`);

--
-- Indexes for table `package_exclusion`
--
ALTER TABLE `package_exclusion`
  ADD PRIMARY KEY (`Package_id`,`Exclusion`);

--
-- Indexes for table `package_inclusion`
--
ALTER TABLE `package_inclusion`
  ADD PRIMARY KEY (`Package_id`,`Inclusion`);

--
-- Indexes for table `package_itinerary`
--
ALTER TABLE `package_itinerary`
  ADD PRIMARY KEY (`Package_id`,`Itinerary`);

--
-- Indexes for table `package_special_requirment`
--
ALTER TABLE `package_special_requirment`
  ADD PRIMARY KEY (`Package_id`,`Special_requirment`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`Payment_id`),
  ADD KEY `fk_Payment` (`Booking_id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`Staff_id`),
  ADD UNIQUE KEY `Company_email` (`Company_email`);

--
-- Indexes for table `tourguide`
--
ALTER TABLE `tourguide`
  ADD PRIMARY KEY (`Staff_id`);

--
-- Indexes for table `travelagent`
--
ALTER TABLE `travelagent`
  ADD PRIMARY KEY (`Staff_id`);

--
-- Indexes for table `traveller`
--
ALTER TABLE `traveller`
  ADD PRIMARY KEY (`Traveller_id`);

--
-- Indexes for table `traveller_booking`
--
ALTER TABLE `traveller_booking`
  ADD PRIMARY KEY (`Traveller_id`,`Booking_id`),
  ADD KEY `fk_Traveller_booking_Booking` (`Booking_id`);

--
-- Indexes for table `vehicle`
--
ALTER TABLE `vehicle`
  ADD PRIMARY KEY (`Vehicle_registration_number`),
  ADD KEY `fk_Vehicle` (`Staff_id`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `fk_Booking_Agent` FOREIGN KEY (`Agent_id`) REFERENCES `travelagent` (`Staff_id`),
  ADD CONSTRAINT `fk_Booking_Guide` FOREIGN KEY (`Guide_id`) REFERENCES `tourguide` (`Staff_id`),
  ADD CONSTRAINT `fk_Booking_Vehicle` FOREIGN KEY (`Vehicle_registration_number`) REFERENCES `vehicle` (`Vehicle_registration_number`);

--
-- Constraints for table `booking_list`
--
ALTER TABLE `booking_list`
  ADD CONSTRAINT `fk_Booking_list_Booking` FOREIGN KEY (`Booking_id`) REFERENCES `booking` (`Booking_id`),
  ADD CONSTRAINT `fk_Booking_list_Customer` FOREIGN KEY (`Customer_id`) REFERENCES `customer` (`Customer_id`),
  ADD CONSTRAINT `fk_Booking_list_Package` FOREIGN KEY (`Package_id`) REFERENCES `package` (`Package_id`);

--
-- Constraints for table `booking_specialrequirment`
--
ALTER TABLE `booking_specialrequirment`
  ADD CONSTRAINT `fk_Booking_Specialrequirment` FOREIGN KEY (`Booking_id`) REFERENCES `booking` (`Booking_id`);

--
-- Constraints for table `contact`
--
ALTER TABLE `contact`
  ADD CONSTRAINT `fk_Contact_Customer` FOREIGN KEY (`Customer_id`) REFERENCES `customer` (`Customer_id`);

--
-- Constraints for table `customer`
--
ALTER TABLE `customer`
  ADD CONSTRAINT `fk_Customer` FOREIGN KEY (`Agent_id`) REFERENCES `travelagent` (`Staff_id`);

--
-- Constraints for table `customer_pay`
--
ALTER TABLE `customer_pay`
  ADD CONSTRAINT `customer_pay_ibfk_1` FOREIGN KEY (`Customer_id`) REFERENCES `customer` (`Customer_id`),
  ADD CONSTRAINT `customer_pay_ibfk_2` FOREIGN KEY (`Payment_id`) REFERENCES `payment` (`Payment_id`);

--
-- Constraints for table `driver`
--
ALTER TABLE `driver`
  ADD CONSTRAINT `fk_Driver` FOREIGN KEY (`Staff_id`) REFERENCES `staff` (`Staff_id`);

--
-- Constraints for table `package_destination`
--
ALTER TABLE `package_destination`
  ADD CONSTRAINT `fk_Package_Destination` FOREIGN KEY (`Package_id`) REFERENCES `package` (`Package_id`);

--
-- Constraints for table `package_exclusion`
--
ALTER TABLE `package_exclusion`
  ADD CONSTRAINT `fk_Package_Exclusion_Package` FOREIGN KEY (`Package_id`) REFERENCES `package` (`Package_id`);

--
-- Constraints for table `package_inclusion`
--
ALTER TABLE `package_inclusion`
  ADD CONSTRAINT `fk_Package_Inclusion` FOREIGN KEY (`Package_id`) REFERENCES `package` (`Package_id`);

--
-- Constraints for table `package_itinerary`
--
ALTER TABLE `package_itinerary`
  ADD CONSTRAINT `fk_Package_Itinerary_Package` FOREIGN KEY (`Package_id`) REFERENCES `package` (`Package_id`);

--
-- Constraints for table `package_special_requirment`
--
ALTER TABLE `package_special_requirment`
  ADD CONSTRAINT `fk_Package_Special_requirment` FOREIGN KEY (`Package_id`) REFERENCES `package` (`Package_id`);

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `fk_Payment` FOREIGN KEY (`Booking_id`) REFERENCES `booking` (`Booking_id`);

--
-- Constraints for table `tourguide`
--
ALTER TABLE `tourguide`
  ADD CONSTRAINT `fk_TourGuide` FOREIGN KEY (`Staff_id`) REFERENCES `staff` (`Staff_id`);

--
-- Constraints for table `travelagent`
--
ALTER TABLE `travelagent`
  ADD CONSTRAINT `fk_TravelAgent` FOREIGN KEY (`Staff_id`) REFERENCES `staff` (`Staff_id`);

--
-- Constraints for table `traveller_booking`
--
ALTER TABLE `traveller_booking`
  ADD CONSTRAINT `fk_Traveller_booking_Booking` FOREIGN KEY (`Booking_id`) REFERENCES `booking` (`Booking_id`),
  ADD CONSTRAINT `fk_Traveller_booking_Traveller` FOREIGN KEY (`Traveller_id`) REFERENCES `traveller` (`Traveller_id`);

--
-- Constraints for table `vehicle`
--
ALTER TABLE `vehicle`
  ADD CONSTRAINT `fk_Vehicle` FOREIGN KEY (`Staff_id`) REFERENCES `driver` (`Staff_id`);
--
-- Database: `megafirm`
--
CREATE DATABASE IF NOT EXISTS `megafirm` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `megafirm`;

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `department_id` int(4) NOT NULL,
  `department_name` varchar(20) NOT NULL,
  `location_id` int(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`department_id`, `department_name`, `location_id`) VALUES
(10, 'IT', 100),
(20, 'Operations', 200),
(30, 'Sales', 300),
(40, 'Marketing', 400),
(50, 'Management', 100);

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `employee_id` int(4) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `hire_date` date DEFAULT NULL,
  `salary` decimal(8,2) DEFAULT NULL,
  `commission_pct` decimal(8,2) DEFAULT NULL,
  `manager_id` int(4) DEFAULT NULL,
  `department_id` int(4) DEFAULT NULL,
  `job_id` int(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`employee_id`, `first_name`, `last_name`, `email`, `phone_number`, `hire_date`, `salary`, `commission_pct`, `manager_id`, `department_id`, `job_id`) VALUES
(1001, 'Jim', 'King', 'jk@firm.com', '02079111001', '2011-01-21', 98000.00, NULL, NULL, 50, 901),
(1002, 'Jane', 'Queen', 'jq@firm.com', '02079111002', '2012-02-05', 78000.00, NULL, NULL, 50, 901),
(1003, 'Jen', 'Probert', 'jp@firm.com', '02079111003', '2014-11-23', 79000.00, NULL, 1001, 10, 902),
(1004, 'Mike', 'Brent', 'mb@firm.com', '02079111004', '2013-10-06', 62000.00, NULL, 1003, 10, 902),
(1005, 'Nadia', 'Tamsa', 'nt@firm.com', '02079111005', '2013-10-08', 62000.00, NULL, 1003, 10, 902),
(1006, 'Mo', 'Ali', 'ma@firm.com', '02079111006', '2015-11-24', 41000.00, 0.15, 1002, 30, 903),
(1007, 'Dania', 'Kolova', 'dk@firm.com', '02079111007', '2016-05-15', 38000.00, 0.25, 1006, 30, 903),
(1008, 'Manu', 'Ogoda', 'mo@firm.com', '02079111008', '2017-08-12', 30000.00, 0.35, 1007, 30, 903),
(1009, 'Marc', 'Daniel', 'md@firm.com', '02079111009', '2017-09-30', 30000.00, 0.35, 1007, 30, NULL),
(1010, 'Louise', 'Matos', 'lm@firm.com', '02079111110', '2017-11-05', 53000.00, NULL, 1002, 40, 905),
(1011, 'Ram', 'Binghi', 'rb@firm.com', '02079111111', '2013-03-21', 38000.00, NULL, 1010, 40, 905),
(1012, 'Tim', 'Norm', 'tn@firm.com', '02079111112', '2018-03-31', 48000.00, NULL, 1010, 40, 909),
(1013, 'Alex', 'Smart', 'as@firm.com', '02079111113', '2012-05-30', 39000.00, NULL, NULL, 10, 908),
(1014, 'Bruno', 'Silba', 'bs@firm.com', '02079111114', '2014-05-08', 37000.00, NULL, 1013, 20, 910),
(1015, 'Laurie', 'Kaldav', 'la@firm.com', '02079111115', '2017-08-11', 34000.00, NULL, 1013, 20, 910),
(1016, 'Sophie', 'Lanou', 'sl@firm.com', '02079111116', '2017-08-19', 34000.00, 0.10, 1007, 30, 908),
(1017, 'Yann', 'Taylor', 'yt@firm.com', '02079111117', '2018-04-03', 44000.00, NULL, 1005, 10, 909),
(1018, 'Sam', 'Tring', 'st@firm.com', '02079111118', '2018-09-05', 47000.00, NULL, 1003, 10, 909),
(1019, 'Dom', 'Rang', 'dr@firm.com', '02079111119', '2019-01-11', 35000.00, NULL, NULL, 30, 909),
(1020, 'Dan', 'Ritch', 'dm@firm.com', '02079111120', '2019-04-14', 38000.00, NULL, 1013, 20, 911),
(1021, 'Jenna', 'Novski', 'jn@firm.com', '02079111121', '2019-02-13', 38000.00, NULL, 1003, 10, 911),
(1022, 'Malia', 'Mundi', 'mm@firm.com', '02079111122', '2017-09-06', 34500.00, NULL, NULL, 30, 908),
(1023, 'Kurt', 'Thorpe', 'kt@firm.com', '02079111123', '2020-04-21', 44000.00, NULL, 1018, 10, 911),
(1024, 'Nikolai', 'Mikonov', 'nm@firm.com', '02079111124', '2020-12-02', NULL, NULL, NULL, NULL, NULL),
(1025, 'Gino', 'Gondolini', 'gg@firm.com', '0207911125', '2020-11-02', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `job`
--

CREATE TABLE `job` (
  `job_id` int(3) NOT NULL,
  `job_title` varchar(20) NOT NULL,
  `min_salary` decimal(8,2) DEFAULT NULL,
  `max_salary` decimal(8,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job`
--

INSERT INTO `job` (`job_id`, `job_title`, `min_salary`, `max_salary`) VALUES
(901, 'Managing Director', 75000.00, 125000.00),
(902, 'Programmer', 35000.00, 80000.00),
(903, 'Sales Rep', 25000.00, 45000.00),
(904, 'Project Manager', 45000.00, 95000.00),
(905, 'Marketing Manager', 37000.00, 68000.00),
(906, 'Marketing Producer', 34000.00, 70000.00),
(907, 'Operations Manager', 28000.00, 41000.00),
(908, 'Sales Administrator', 38000.00, 65000.00),
(909, 'Database Architect', 44000.00, 73000.00),
(910, 'Operations Officer', 32000.00, 61000.00),
(911, 'IT Tester', 38000.00, 55000.00);

-- --------------------------------------------------------

--
-- Table structure for table `location`
--

CREATE TABLE `location` (
  `location_id` int(3) NOT NULL,
  `street_address` varchar(50) NOT NULL,
  `postal_code` varchar(10) DEFAULT NULL,
  `city` varchar(15) DEFAULT NULL,
  `state_province` varchar(15) DEFAULT NULL,
  `country` varchar(10) DEFAULT 'UK'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `location`
--

INSERT INTO `location` (`location_id`, `street_address`, `postal_code`, `city`, `state_province`, `country`) VALUES
(100, '2 Nice Road', 'N2 7TH', 'London', 'Greater London', 'UK'),
(200, '23 Pretty Road', 'BS1 8FD', 'Bristol', 'Bristol County', 'UK'),
(300, '26 Great Street', 'BN1 4BF', 'Brighton', 'Sussex', 'UK'),
(400, '143 Lovely Road', 'CB1 2NV', 'Cambridge', 'Cambridgeshire', 'UK');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`department_id`),
  ADD UNIQUE KEY `department_name` (`department_name`),
  ADD KEY `fk_Department` (`location_id`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `emp_manager_fk` (`manager_id`),
  ADD KEY `emp_dept_fk` (`department_id`),
  ADD KEY `emp_job_fk` (`job_id`);

--
-- Indexes for table `job`
--
ALTER TABLE `job`
  ADD PRIMARY KEY (`job_id`),
  ADD UNIQUE KEY `job_title` (`job_title`);

--
-- Indexes for table `location`
--
ALTER TABLE `location`
  ADD PRIMARY KEY (`location_id`),
  ADD UNIQUE KEY `street_address` (`street_address`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `department`
--
ALTER TABLE `department`
  ADD CONSTRAINT `fk_Department` FOREIGN KEY (`location_id`) REFERENCES `location` (`location_id`);

--
-- Constraints for table `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `emp_dept_fk` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`),
  ADD CONSTRAINT `emp_job_fk` FOREIGN KEY (`job_id`) REFERENCES `job` (`job_id`),
  ADD CONSTRAINT `emp_manager_fk` FOREIGN KEY (`manager_id`) REFERENCES `employee` (`employee_id`);
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

--
-- Dumping data for table `pma__designer_settings`
--

INSERT INTO `pma__designer_settings` (`username`, `settings_data`) VALUES
('root', '{\"snap_to_grid\":\"off\",\"angular_direct\":\"direct\",\"relation_lines\":\"true\",\"full_screen\":\"off\",\"side_menu\":\"true\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

--
-- Dumping data for table `pma__export_templates`
--

INSERT INTO `pma__export_templates` (`id`, `username`, `export_type`, `template_name`, `template_data`) VALUES
(1, 'root', 'server', 'hhh', '{\"quick_or_custom\":\"quick\",\"what\":\"sql\",\"db_select[]\":[\"globaltours\",\"megafirm\",\"phpmyadmin\",\"test\",\"uni\"],\"aliases_new\":\"\",\"output_format\":\"sendit\",\"filename_template\":\"@SERVER@\",\"remember_template\":\"on\",\"charset\":\"utf-8\",\"compression\":\"none\",\"maxsize\":\"\",\"codegen_structure_or_data\":\"data\",\"codegen_format\":\"0\",\"csv_separator\":\",\",\"csv_enclosed\":\"\\\"\",\"csv_escaped\":\"\\\"\",\"csv_terminated\":\"AUTO\",\"csv_null\":\"NULL\",\"csv_columns\":\"something\",\"csv_structure_or_data\":\"data\",\"excel_null\":\"NULL\",\"excel_columns\":\"something\",\"excel_edition\":\"win\",\"excel_structure_or_data\":\"data\",\"json_structure_or_data\":\"data\",\"json_unicode\":\"something\",\"latex_caption\":\"something\",\"latex_structure_or_data\":\"structure_and_data\",\"latex_structure_caption\":\"Structure of table @TABLE@\",\"latex_structure_continued_caption\":\"Structure of table @TABLE@ (continued)\",\"latex_structure_label\":\"tab:@TABLE@-structure\",\"latex_relation\":\"something\",\"latex_comments\":\"something\",\"latex_mime\":\"something\",\"latex_columns\":\"something\",\"latex_data_caption\":\"Content of table @TABLE@\",\"latex_data_continued_caption\":\"Content of table @TABLE@ (continued)\",\"latex_data_label\":\"tab:@TABLE@-data\",\"latex_null\":\"\\\\textit{NULL}\",\"mediawiki_structure_or_data\":\"data\",\"mediawiki_caption\":\"something\",\"mediawiki_headers\":\"something\",\"htmlword_structure_or_data\":\"structure_and_data\",\"htmlword_null\":\"NULL\",\"ods_null\":\"NULL\",\"ods_structure_or_data\":\"data\",\"odt_structure_or_data\":\"structure_and_data\",\"odt_relation\":\"something\",\"odt_comments\":\"something\",\"odt_mime\":\"something\",\"odt_columns\":\"something\",\"odt_null\":\"NULL\",\"pdf_report_title\":\"\",\"pdf_structure_or_data\":\"data\",\"phparray_structure_or_data\":\"data\",\"sql_include_comments\":\"something\",\"sql_header_comment\":\"\",\"sql_use_transaction\":\"something\",\"sql_compatibility\":\"NONE\",\"sql_structure_or_data\":\"structure_and_data\",\"sql_create_table\":\"something\",\"sql_auto_increment\":\"something\",\"sql_create_view\":\"something\",\"sql_create_trigger\":\"something\",\"sql_backquotes\":\"something\",\"sql_type\":\"INSERT\",\"sql_insert_syntax\":\"both\",\"sql_max_query_size\":\"50000\",\"sql_hex_for_binary\":\"something\",\"sql_utc_time\":\"something\",\"texytext_structure_or_data\":\"structure_and_data\",\"texytext_null\":\"NULL\",\"yaml_structure_or_data\":\"data\",\"\":null,\"as_separate_files\":null,\"csv_removeCRLF\":null,\"excel_removeCRLF\":null,\"json_pretty_print\":null,\"htmlword_columns\":null,\"ods_columns\":null,\"sql_dates\":null,\"sql_relation\":null,\"sql_mime\":null,\"sql_disable_fk\":null,\"sql_views_as_tables\":null,\"sql_metadata\":null,\"sql_drop_database\":null,\"sql_drop_table\":null,\"sql_if_not_exists\":null,\"sql_simple_view_export\":null,\"sql_view_current_user\":null,\"sql_or_replace_view\":null,\"sql_procedure_function\":null,\"sql_truncate\":null,\"sql_delayed\":null,\"sql_ignore\":null,\"texytext_columns\":null}'),
(2, 'root', 'server', 'holidayhaven', '{\"quick_or_custom\":\"quick\",\"what\":\"sql\",\"db_select[]\":[\"holidayhaven\",\"megafirm\",\"phpmyadmin\",\"test\",\"uni\"],\"aliases_new\":\"\",\"output_format\":\"sendit\",\"filename_template\":\"@SERVER@\",\"remember_template\":\"on\",\"charset\":\"utf-8\",\"compression\":\"none\",\"maxsize\":\"\",\"codegen_structure_or_data\":\"data\",\"codegen_format\":\"0\",\"csv_separator\":\",\",\"csv_enclosed\":\"\\\"\",\"csv_escaped\":\"\\\"\",\"csv_terminated\":\"AUTO\",\"csv_null\":\"NULL\",\"csv_columns\":\"something\",\"csv_structure_or_data\":\"data\",\"excel_null\":\"NULL\",\"excel_columns\":\"something\",\"excel_edition\":\"win\",\"excel_structure_or_data\":\"data\",\"json_structure_or_data\":\"data\",\"json_unicode\":\"something\",\"latex_caption\":\"something\",\"latex_structure_or_data\":\"structure_and_data\",\"latex_structure_caption\":\"Structure of table @TABLE@\",\"latex_structure_continued_caption\":\"Structure of table @TABLE@ (continued)\",\"latex_structure_label\":\"tab:@TABLE@-structure\",\"latex_relation\":\"something\",\"latex_comments\":\"something\",\"latex_mime\":\"something\",\"latex_columns\":\"something\",\"latex_data_caption\":\"Content of table @TABLE@\",\"latex_data_continued_caption\":\"Content of table @TABLE@ (continued)\",\"latex_data_label\":\"tab:@TABLE@-data\",\"latex_null\":\"\\\\textit{NULL}\",\"mediawiki_structure_or_data\":\"data\",\"mediawiki_caption\":\"something\",\"mediawiki_headers\":\"something\",\"htmlword_structure_or_data\":\"structure_and_data\",\"htmlword_null\":\"NULL\",\"ods_null\":\"NULL\",\"ods_structure_or_data\":\"data\",\"odt_structure_or_data\":\"structure_and_data\",\"odt_relation\":\"something\",\"odt_comments\":\"something\",\"odt_mime\":\"something\",\"odt_columns\":\"something\",\"odt_null\":\"NULL\",\"pdf_report_title\":\"\",\"pdf_structure_or_data\":\"data\",\"phparray_structure_or_data\":\"data\",\"sql_include_comments\":\"something\",\"sql_header_comment\":\"\",\"sql_use_transaction\":\"something\",\"sql_compatibility\":\"NONE\",\"sql_structure_or_data\":\"structure_and_data\",\"sql_create_table\":\"something\",\"sql_auto_increment\":\"something\",\"sql_create_view\":\"something\",\"sql_create_trigger\":\"something\",\"sql_backquotes\":\"something\",\"sql_type\":\"INSERT\",\"sql_insert_syntax\":\"both\",\"sql_max_query_size\":\"50000\",\"sql_hex_for_binary\":\"something\",\"sql_utc_time\":\"something\",\"texytext_structure_or_data\":\"structure_and_data\",\"texytext_null\":\"NULL\",\"yaml_structure_or_data\":\"data\",\"\":null,\"as_separate_files\":null,\"csv_removeCRLF\":null,\"excel_removeCRLF\":null,\"json_pretty_print\":null,\"htmlword_columns\":null,\"ods_columns\":null,\"sql_dates\":null,\"sql_relation\":null,\"sql_mime\":null,\"sql_disable_fk\":null,\"sql_views_as_tables\":null,\"sql_metadata\":null,\"sql_drop_database\":null,\"sql_drop_table\":null,\"sql_if_not_exists\":null,\"sql_simple_view_export\":null,\"sql_view_current_user\":null,\"sql_or_replace_view\":null,\"sql_procedure_function\":null,\"sql_truncate\":null,\"sql_delayed\":null,\"sql_ignore\":null,\"texytext_columns\":null}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"holidayhaven\",\"table\":\"package\"},{\"db\":\"holidayhaven\",\"table\":\"booking\"},{\"db\":\"holidayhaven\",\"table\":\"Package\"},{\"db\":\"holidayhaven\",\"table\":\"Booking_list\"},{\"db\":\"holidayhaven\",\"table\":\"Booking\"},{\"db\":\"holidayhaven\",\"table\":\"booking_list\"},{\"db\":\"holidayhaven\",\"table\":\"staff\"},{\"db\":\"holidayhaven\",\"table\":\"customer_pay\"},{\"db\":\"holidayhaven\",\"table\":\"payment\"},{\"db\":\"holidayhaven\",\"table\":\"traveller_booking\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2025-11-29 04:21:28', '{\"Console\\/Mode\":\"collapse\",\"NavigationWidth\":0}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
--
-- Database: `uni`
--
CREATE DATABASE IF NOT EXISTS `uni` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `uni`;

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `deptNo` int(3) NOT NULL,
  `dName` varchar(20) NOT NULL,
  `dLoc` varchar(10) DEFAULT NULL,
  `city` varchar(35) NOT NULL,
  `createdate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`deptNo`, `dName`, `dLoc`, `city`, `createdate`) VALUES
(10, 'Database Management', 'New Cav', '', '2021-03-21'),
(20, 'Systems Design', 'Harrow', '', '2021-01-06'),
(30, 'IT Development', 'New Cav', '', '2021-04-25'),
(40, 'Project Management', 'Regents', '', '2021-02-12'),
(50, 'Systems Testing', 'Marylebone', '', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `emp_id` int(3) NOT NULL,
  `fName` varchar(50) NOT NULL,
  `lName` varchar(50) NOT NULL,
  `position` varchar(50) NOT NULL,
  `hireDate` date DEFAULT NULL,
  `salary` decimal(7,2) NOT NULL,
  `CommPct` decimal(2,2) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `deptNo` int(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`emp_id`, `fName`, `lName`, `position`, `hireDate`, `salary`, `CommPct`, `email`, `deptNo`) VALUES
(101, 'Joe', 'Bloggs', 'Project Manager', '2021-03-01', 5200.00, 0.25, 'jb@it.com', 40),
(102, 'Jim', 'Marts', 'Database Admin', '2021-03-22', 4400.00, NULL, 'jm@it.com', 10),
(103, 'Jen', 'Fonts', 'Python Developer', '2021-04-28', 4800.00, 0.12, 'jf@it.com', 30),
(104, 'Jon', 'Pop', 'Database Architect', '2021-03-23', 4000.00, NULL, 'jp@it.com', 10),
(105, 'Tom', 'Dogs', 'UI Designer', '2021-01-10', 4000.00, NULL, 'td@it.com', 20),
(106, 'Tek', 'Roggs', 'Project Manager', '2021-01-01', 5200.00, 0.13, 'tr@it.com', 40),
(107, 'Tim', 'Clogs', 'Java Developer', '2021-04-29', 4300.00, 0.15, 'tc@it.com', NULL),
(108, 'Tam', 'Kelps', 'UX Designer', '2021-01-15', 3900.00, NULL, 'tk@it.com', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`deptNo`),
  ADD UNIQUE KEY `dName` (`dName`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`emp_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_Employees` (`deptNo`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `fk_Employees` FOREIGN KEY (`deptNo`) REFERENCES `department` (`deptNo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
