-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2024 at 04:28 PM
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
-- Database: `sports galatic`
--

-- --------------------------------------------------------

--
-- Table structure for table `w2120852_customer`
--

CREATE TABLE `w2120852_customer` (
  `Customer_ID` int(5) NOT NULL,
  `Customer_Name` varchar(20) NOT NULL,
  `Address` varchar(100) NOT NULL,
  `Phone_Number` int(15) NOT NULL,
  `Email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `w2120852_customer`
--

INSERT INTO `w2120852_customer` (`Customer_ID`, `Customer_Name`, `Address`, `Phone_Number`, `Email`) VALUES
(10002, 'Suho', '111 Exo Way,Exo Planet,Milky Way Galaxy', 2147483647, 'suho_thelegend@cosmicmail.com'),
(10004, 'Liya', '222 Hegworts Drive,Jupiter Station,Milky Way Galaxy', 2147483647, 'liya_starshine@interstellar.net'),
(10005, 'Nova', '777 Galaxy Road,Titan Settlement, Saturn Orbit,Milky Way Galaxy', 2147483647, 'nova.astro2024@planetmail.io'),
(10007, 'Samara', '444 Astral Loop,Neptune Oceanic Dome,Milky Way Galaxy', 2147483647, 'samara_hyperjump@galaxygear.com'),
(10008, 'Yenuli', '999 Rize Way,Exo Planet,Milky Way Galaxy', 2147483647, 'yenuli.spacebase2023@lunarmail.net'),
(10026, 'Sama', '225 Cosmos Street,Europa Research Station,Milky Way Galaxy', 2147483647, NULL),
(10078, 'Sunjae', '645 Imsol Way,Oxygen Station,Milky Way Galaxy', 2147483647, NULL),
(10097, 'Peele', '333 Meteor Boulevard,Pluto Ice Colony, Outer Rim,Milky Way Galaxy', 2147483647, NULL),
(10201, 'Josh', '123 Privet Drive,Mars Colony,Milky Way Galaxy', 2147483647, 'josh.milkyway@sportsgalactic.com'),
(10303, 'Devi', '127 Nct way,Mars Colony,Milky Way Galaxy', 2147483647, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `w2120852_department`
--

CREATE TABLE `w2120852_department` (
  `Department_ID` int(5) NOT NULL,
  `Department_Name` varchar(10) NOT NULL,
  `Planet_Name` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `w2120852_department`
--

INSERT INTO `w2120852_department` (`Department_ID`, `Department_Name`, `Planet_Name`) VALUES
(20031, 'Sales', 'Jupiter'),
(20032, 'Human Reso', 'Earth'),
(20033, 'Planetary ', 'Neptune');

-- --------------------------------------------------------

--
-- Table structure for table `w2120852_department_employee`
--

CREATE TABLE `w2120852_department_employee` (
  `Department_ID` int(5) NOT NULL,
  `Employee_ID` int(5) NOT NULL,
  `Job_Role` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `w2120852_department_employee`
--

INSERT INTO `w2120852_department_employee` (`Department_ID`, `Employee_ID`, `Job_Role`) VALUES
(20031, 30021, 'MANAGER'),
(20031, 30024, 'SALESMAN'),
(20031, 30025, 'SALESMAN'),
(20031, 30028, 'ANALYST'),
(20032, 30026, 'RECRUITER'),
(20032, 30027, 'MANAGER'),
(20032, 30029, 'ASSISTANT'),
(20033, 30022, 'ANALYST'),
(20033, 30023, 'MANAGER'),
(20033, 30030, 'SUPERVISOR');

-- --------------------------------------------------------

--
-- Table structure for table `w2120852_employee`
--

CREATE TABLE `w2120852_employee` (
  `Employee_ID` int(5) NOT NULL,
  `Employee_Name` varchar(15) NOT NULL,
  `Salary` decimal(10,2) NOT NULL,
  `Commision_Rate` decimal(5,2) DEFAULT NULL,
  `Planet_Name` varchar(10) NOT NULL,
  `Department_Name` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `w2120852_employee`
--

INSERT INTO `w2120852_employee` (`Employee_ID`, `Employee_Name`, `Salary`, `Commision_Rate`, `Planet_Name`, `Department_Name`) VALUES
(30021, 'Saravi', 70000.00, 10.00, 'Jupiter', 'Sales'),
(30022, 'Kavin', 60000.00, NULL, 'Neptune', 'Planetary '),
(30023, 'Amara', 65000.00, NULL, 'Neptune', 'Planetary '),
(30024, 'Rikey', 50000.00, 5.00, 'Jupiter', 'Sales'),
(30025, 'Chang', 55000.00, 8.00, 'Jupiter', 'Sales'),
(30026, 'Sarath', 68000.00, NULL, 'Earth', 'Human Reso'),
(30027, 'Jith', 79000.00, NULL, 'Earth', 'Human Reso'),
(30028, 'Wonka', 66000.00, 12.00, 'Jupiter', 'Sales'),
(30029, 'Dave', 42000.00, NULL, 'Earth', 'Human Reso'),
(30030, 'Upul', 48000.00, NULL, 'Neptune', 'Planetary ');

-- --------------------------------------------------------

--
-- Table structure for table `w2120852_employee_customer`
--

CREATE TABLE `w2120852_employee_customer` (
  `Employee_ID` int(5) NOT NULL,
  `Customer_ID` int(5) NOT NULL,
  `Serve_Start` date NOT NULL,
  `Serve_End` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `w2120852_employee_customer`
--

INSERT INTO `w2120852_employee_customer` (`Employee_ID`, `Customer_ID`, `Serve_Start`, `Serve_End`) VALUES
(30021, 10004, '2024-01-17', '2024-02-16'),
(30021, 10097, '2024-04-05', '2024-05-04'),
(30024, 10002, '2024-01-16', '2024-02-16'),
(30024, 10007, '2024-02-17', '2024-03-18'),
(30025, 10008, '2024-02-19', '2024-03-18'),
(30025, 10026, '2024-02-19', '2024-03-18'),
(30025, 10078, '2024-03-04', '2024-04-19'),
(30028, 10005, '2024-09-22', '2024-11-22'),
(30028, 10201, '2024-05-05', '2024-06-05'),
(30028, 10303, '2024-08-10', '2024-11-22');

-- --------------------------------------------------------

--
-- Table structure for table `w2120852_item`
--

CREATE TABLE `w2120852_item` (
  `Item_ID` int(5) NOT NULL,
  `Item_Code` varchar(20) NOT NULL,
  `Item_Condition` varchar(15) NOT NULL,
  `Stock_Quantity` int(5) NOT NULL,
  `Product_ID` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `w2120852_item`
--

INSERT INTO `w2120852_item` (`Item_ID`, `Item_Code`, `Item_Condition`, `Stock_Quantity`, `Product_ID`) VALUES
(852, 'HBP2000', 'NEW', 500, 200),
(853, 'HBM1200', 'REFURBISHED', 800, 201),
(854, 'AWG20', 'NEW', 250, 202),
(855, 'AWS400', 'NEW', 700, 203),
(856, 'AGREH50', 'USED', 150, 205),
(857, 'AGRRB15', 'NEW', 800, 206),
(858, 'AGRRG2', 'NEW', 600, 207),
(859, 'AWSS77', 'USED', 600, 204),
(890, 'AGREH24', 'REFURBISHED', 175, 205),
(891, 'HBM8000', 'USED', 200, 201);

-- --------------------------------------------------------

--
-- Table structure for table `w2120852_order`
--

CREATE TABLE `w2120852_order` (
  `Order_ID` int(5) NOT NULL,
  `Order_Date` date NOT NULL,
  `Total_Value` decimal(10,2) NOT NULL,
  `Shipping_Date` date NOT NULL,
  `Customer_ID` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `w2120852_order`
--

INSERT INTO `w2120852_order` (`Order_ID`, `Order_Date`, `Total_Value`, `Shipping_Date`, `Customer_ID`) VALUES
(95370, '2024-01-15', 5500.00, '2024-02-15', 10002),
(95371, '2024-01-16', 4800.00, '2024-02-15', 10004),
(95372, '2024-02-17', 3200.00, '2024-03-17', 10007),
(95373, '2024-02-18', 7800.00, '2024-03-17', 10008),
(95374, '2024-02-18', 2250.00, '2024-03-17', 10026),
(95375, '2024-03-03', 9870.00, '2024-04-03', 10078),
(95376, '2024-04-04', 4450.00, '2024-05-04', 10097),
(95377, '2024-05-04', 6200.00, '2024-06-04', 10201),
(95378, '2024-09-21', 4250.00, '2024-11-21', 10005),
(95379, '2024-08-09', 5500.00, '2024-11-21', 10303),
(95380, '2024-08-07', 8700.00, '2024-11-21', 10078);

-- --------------------------------------------------------

--
-- Table structure for table `w2120852_order_product`
--

CREATE TABLE `w2120852_order_product` (
  `Order_ID` int(5) NOT NULL,
  `Product_ID` int(3) NOT NULL,
  `Discount` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `w2120852_order_product`
--

INSERT INTO `w2120852_order_product` (`Order_ID`, `Product_ID`, `Discount`) VALUES
(95370, 200, 2.00),
(95370, 204, NULL),
(95371, 201, 10.00),
(95372, 202, NULL),
(95373, 203, 2.50),
(95374, 205, 4.00),
(95375, 206, NULL),
(95376, 207, 25.00),
(95377, 203, 2.50),
(95378, 200, 2.00),
(95378, 204, NULL),
(95379, 207, 25.00),
(95380, 200, 2.00),
(95380, 201, 10.00);

-- --------------------------------------------------------

--
-- Table structure for table `w2120852_product`
--

CREATE TABLE `w2120852_product` (
  `Product_ID` int(3) NOT NULL,
  `Product_Name` varchar(20) NOT NULL,
  `Category` varchar(20) NOT NULL,
  `Stock_Availability` int(5) NOT NULL,
  `Price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `w2120852_product`
--

INSERT INTO `w2120852_product` (`Product_ID`, `Product_Name`, `Category`, `Stock_Availability`, `Price`) VALUES
(200, 'Hoverball Pro', 'Hoverball Series', 400, 400.00),
(201, 'Hoverball Mini', 'Hoverball Series', 270, 200.00),
(202, 'Wrestling Gloves', 'Astro Restling Gear', 750, 2000.00),
(203, 'Wrestling Shoes', 'Astro Restling Gear', 150, 5000.00),
(204, 'Slam Suit', 'Astro Restling Gear', 800, 1500.00),
(205, 'Exo Helmet', 'Anti Gravity Racing', 300, 2500.00),
(206, 'Rize Boots', 'Anti Gravity Racing', 270, 4200.00),
(207, 'Roots Glasses', 'Anti Gravity Racing', 500, 750.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `w2120852_customer`
--
ALTER TABLE `w2120852_customer`
  ADD PRIMARY KEY (`Customer_ID`);

--
-- Indexes for table `w2120852_department`
--
ALTER TABLE `w2120852_department`
  ADD PRIMARY KEY (`Department_ID`);

--
-- Indexes for table `w2120852_department_employee`
--
ALTER TABLE `w2120852_department_employee`
  ADD PRIMARY KEY (`Department_ID`,`Employee_ID`),
  ADD KEY `Employee_ID` (`Employee_ID`);

--
-- Indexes for table `w2120852_employee`
--
ALTER TABLE `w2120852_employee`
  ADD PRIMARY KEY (`Employee_ID`);

--
-- Indexes for table `w2120852_employee_customer`
--
ALTER TABLE `w2120852_employee_customer`
  ADD PRIMARY KEY (`Employee_ID`,`Customer_ID`),
  ADD KEY `Customer_ID` (`Customer_ID`);

--
-- Indexes for table `w2120852_item`
--
ALTER TABLE `w2120852_item`
  ADD PRIMARY KEY (`Item_ID`),
  ADD KEY `Product_ID` (`Product_ID`);

--
-- Indexes for table `w2120852_order`
--
ALTER TABLE `w2120852_order`
  ADD PRIMARY KEY (`Order_ID`),
  ADD KEY `Customer_ID` (`Customer_ID`);

--
-- Indexes for table `w2120852_order_product`
--
ALTER TABLE `w2120852_order_product`
  ADD PRIMARY KEY (`Order_ID`,`Product_ID`),
  ADD KEY `Product_ID` (`Product_ID`);

--
-- Indexes for table `w2120852_product`
--
ALTER TABLE `w2120852_product`
  ADD PRIMARY KEY (`Product_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `w2120852_department_employee`
--
ALTER TABLE `w2120852_department_employee`
  ADD CONSTRAINT `w2120852_department_employee_ibfk_1` FOREIGN KEY (`Department_ID`) REFERENCES `w2120852_department` (`Department_ID`),
  ADD CONSTRAINT `w2120852_department_employee_ibfk_2` FOREIGN KEY (`Employee_ID`) REFERENCES `w2120852_employee` (`Employee_ID`);

--
-- Constraints for table `w2120852_employee_customer`
--
ALTER TABLE `w2120852_employee_customer`
  ADD CONSTRAINT `w2120852_employee_customer_ibfk_1` FOREIGN KEY (`Employee_ID`) REFERENCES `w2120852_employee` (`Employee_ID`),
  ADD CONSTRAINT `w2120852_employee_customer_ibfk_2` FOREIGN KEY (`Customer_ID`) REFERENCES `w2120852_customer` (`Customer_ID`);

--
-- Constraints for table `w2120852_item`
--
ALTER TABLE `w2120852_item`
  ADD CONSTRAINT `w2120852_item_ibfk_1` FOREIGN KEY (`Product_ID`) REFERENCES `w2120852_product` (`Product_ID`);

--
-- Constraints for table `w2120852_order`
--
ALTER TABLE `w2120852_order`
  ADD CONSTRAINT `w2120852_order_ibfk_1` FOREIGN KEY (`Customer_ID`) REFERENCES `w2120852_customer` (`Customer_ID`);

--
-- Constraints for table `w2120852_order_product`
--
ALTER TABLE `w2120852_order_product`
  ADD CONSTRAINT `w2120852_order_product_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `w2120852_order` (`Order_ID`),
  ADD CONSTRAINT `w2120852_order_product_ibfk_2` FOREIGN KEY (`Product_ID`) REFERENCES `w2120852_product` (`Product_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
