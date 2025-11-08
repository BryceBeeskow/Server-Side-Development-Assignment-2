-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 05, 2025 at 11:49 PM
-- Server version: 8.0.44
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `prjdbf`
--

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `departmentID` int NOT NULL,
  `departmentName` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `managerName` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`departmentID`, `departmentName`, `managerName`) VALUES
(1, 'Bath', 'Michael Howard'),
(2, 'Kitchen', 'John Fritz'),
(3, 'Bedroom', 'Liz Tabor');

-- --------------------------------------------------------

--
-- Table structure for table `manufacturer`
--

CREATE TABLE `manufacturer` (
  `manufacturerID` int NOT NULL,
  `manufacturerName` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `manufacturerWebsite` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `manufacturer`
--

INSERT INTO `manufacturer` (`manufacturerID`, `manufacturerName`, `manufacturerWebsite`) VALUES
(1, 'Cannon', 'http://www.cannonhome.com/'),
(2, 'InterDesign', 'http://www.interdesignusa.com/'),
(3, 'LinenSpa', 'https://www.linenspa.com/');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `productID` int NOT NULL,
  `productName` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(8,2) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `productPage` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departmentID` int DEFAULT NULL,
  `manufacturerID` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`productID`, `productName`, `color`, `price`, `quantity`, `productPage`, `departmentID`, `manufacturerID`) VALUES
(1, 'Bath towel', 'Black', 5.75, 75, 'http://MyStore.com/bathtowel.php', 1, 1),
(2, 'Wash cloth', 'White', 0.99, 225, 'http://MyStore.com/washcloth.php', 1, 1),
(3, 'Shower curtain', 'White', 11.99, 73, 'http://MyStore.com/showercurtain.php', 1, 2),
(4, 'Pantry organizer', 'Clear', 3.99, 52, 'http://MyStore.com/pantryorganizer.php', 2, 2),
(5, 'Storage jar', 'Clear', 5.99, 18, 'http://MyStore.com/storagejar.php', 2, 2),
(6, 'Firm pillow', 'White', 12.99, 24, 'http://MyStore.com/pillow.php', 3, 1),
(7, 'Comforter', 'White', 34.99, 12, 'http://MyStore.com/comforter.php', 3, 3),
(8, 'Rollaway bed', 'Beige', 249.99, 3, 'http://MyStore.com/rollaway.php', 3, 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`departmentID`);

--
-- Indexes for table `manufacturer`
--
ALTER TABLE `manufacturer`
  ADD PRIMARY KEY (`manufacturerID`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`productID`),
  ADD KEY `departmentID` (`departmentID`),
  ADD KEY `manufacturerID` (`manufacturerID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `department`
--
ALTER TABLE `department`
  MODIFY `departmentID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `manufacturer`
--
ALTER TABLE `manufacturer`
  MODIFY `manufacturerID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `productID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`departmentID`) REFERENCES `department` (`departmentID`) ON DELETE SET NULL,
  ADD CONSTRAINT `product_ibfk_2` FOREIGN KEY (`manufacturerID`) REFERENCES `manufacturer` (`manufacturerID`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
