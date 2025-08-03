-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 02, 2025 at 06:45 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `restaurantdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `alcohol`
--

CREATE TABLE `alcohol` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `price` decimal(6,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `alcohol`
--

INSERT INTO `alcohol` (`id`, `name`, `category`, `price`) VALUES
(1, 'Arak Batroun Mountains 1/2 bottle', 'Arak', 16.00),
(2, 'Arak Batroun Mountains bottle', 'Arak', 25.00),
(3, 'Arak brun 1/2 bottle', 'Arak', 22.00),
(4, 'Arak Brun bottle', 'Arak', 35.00),
(5, 'Black Label Glass', 'Whiskey', 9.00),
(6, 'Black label Bottle', 'Whiskey', 100.00),
(7, 'Gold Label or chivas 18 glass', 'Whiskey', 16.00),
(8, 'Gold label or Chivas 18 bottle', 'Whiskey', 175.00),
(9, 'Jack Daniels bottle', 'Whiskey', 70.00),
(10, 'Jack daniels glass', 'Whiskey', 7.00),
(11, 'Maccallan Glass', 'Whiskey', 30.00),
(12, 'Maccalan bottle', 'Whiskey', 340.00),
(13, 'Jameson bottle', 'Whiskey', 70.00),
(14, 'Jameson glass', 'Whiskey', 7.00),
(15, 'Glenfiddich 12 year bottle', 'Whiskey', 155.00),
(16, 'Glenfiddich 12 year glass', 'Whiskey', 15.00),
(17, 'Red wine Batroun Mountains Prestige', 'Wines & Sparkling Wines', 28.00),
(18, 'Red wine Ixsir Grand reserve', 'Wines & Sparkling Wines', 80.00),
(19, 'Red wine Ixsir Altitude', 'Wines & Sparkling Wines', 44.00),
(20, 'White wine Ixsir Altitude', 'Wines & Sparkling Wines', 40.00),
(21, 'White Wine Batroun Mountains Riesling', 'Wines & Sparkling Wines', 28.00),
(22, 'Rose Batroun Mountains Elite', 'Wines & Sparkling Wines', 24.00),
(23, 'Rose Ksara Sunset', 'Wines & Sparkling Wines', 20.00),
(24, 'Rose Ixsir Altitude', 'Wines & Sparkling Wines', 40.00),
(25, 'Astoria', 'Wines & Sparkling Wines', 55.00),
(26, 'Moet Brut', 'Wines & Sparkling Wines', 305.00),
(27, 'Laurent perrier', 'Wines & Sparkling Wines', 250.00),
(28, 'Ichtar Aurum Red wine', 'Wines & Sparkling Wines', 36.00),
(29, 'Solis Ichtar White Wine', 'Wines & Sparkling Wines', 48.00),
(30, 'Red Wine Batroun Mountains Prestige', 'Wines & Sparkling Wines', 5.00),
(31, 'Red wine Ixsir Altitude', 'Wines & Sparkling Wines', 7.50),
(32, 'White wine Ixsir Altitude', 'Wines & Sparkling Wines', 7.00),
(33, 'White Wine Batroun Mountains Riesling', 'Wines & Sparkling Wines', 5.00),
(34, 'Rose Batroun Mountains Elite', 'Wines & Sparkling Wines', 5.00),
(35, 'Rose Ksara Sunset', 'Wines & Sparkling Wines', 6.00),
(36, 'Rose Ixsir Altitude', 'Wines & Sparkling Wines', 7.00),
(37, 'Almaza beer', 'Beer', 5.00),
(38, 'Almaza light beer', 'Beer', 5.00),
(39, 'Corona beer', 'Beer', 6.00),
(40, 'Heineken beer', 'Beer', 6.00),
(41, 'Heineeken Draft Beer', 'Beer', 8.00),
(42, 'Mexican beer', 'Beer', 6.00),
(43, 'Belvedere or Elite glass', 'Vodka', 15.00),
(44, 'Belvedere or Elite bottle', 'Vodka', 170.00),
(45, 'Greygoose or Ketel One Glass', 'Vodka', 9.00),
(46, 'Greygoose or Ketel One Bottle', 'Vodka', 95.00),
(47, 'Hendricks bottle', 'Gin', 125.00),
(48, 'Bombay bottle', 'Gin', 65.00),
(49, 'Tanqueray bottle', 'Gin', 80.00),
(50, 'Bombay glass', 'Gin', 7.00),
(51, 'Hendricks glass', 'Gin', 10.00),
(52, 'Tanqueray Glass', 'Gin', 10.00),
(53, 'Rum - Baccardi or Captain Morgan glass', 'Other Alcoholic Beverages', 6.00),
(54, 'Tequilla - 1800 Aniejo Bottle', 'Other Alcoholic Beverages', 130.00),
(55, 'Tequilla - 1800 Aniejo Glass', 'Other Alcoholic Beverages', 13.00),
(56, 'Tequilla - 1800 Raiposado Bottle', 'Other Alcoholic Beverages', 110.00),
(57, 'Tequilla - Jose Cuervo Glass', 'Other Alcoholic Beverages', 6.00),
(58, 'Tequilla Patron Silver Bottle', 'Other Alcoholic Beverages', 200.00),
(59, 'Tequilla Patron Silver glass', 'Other Alcoholic Beverages', 20.00),
(60, 'Tequilla Patron Aniejo Bottle', 'Other Alcoholic Beverages', 250.00),
(61, 'Tequilla Patron Aniejo Glass', 'Other Alcoholic Beverages', 24.00),
(62, 'Tequilla Patron Cafe Bottle', 'Other Alcoholic Beverages', 275.00),
(63, 'Tequilla-1800 raiposado glass', 'Other Alcoholic Beverages', 13.00),
(64, 'Espresso Martini Glass', 'Alcoholic Cocktails', 10.00),
(65, 'Moscow Mule Glass', 'Alcoholic Cocktails', 12.00),
(66, 'Raspberry Splash Glass', 'Alcoholic Cocktails', 12.00),
(67, 'Gin Basil', 'Alcoholic Cocktails', 10.00),
(68, 'M Bomb', 'Alcoholic Cocktails', 12.00),
(69, 'Pinacolada', 'Alcoholic Cocktails', 12.00),
(70, 'Mojito', 'Alcoholic Cocktails', 11.00),
(71, 'Penicelion Glass', 'Alcoholic Cocktails', 11.00),
(72, 'Manhatton Glass', 'Alcoholic Cocktails', 12.00),
(73, 'Arak Mule Glass', 'Alcoholic Cocktails', 5.00),
(74, 'Exotic Arak Glass', 'Alcoholic Cocktails', 5.00),
(75, 'Baccardi Blanca Bottle', 'Alcoholic Cocktails', 50.00),
(76, 'Sailor Jelly Bottle', 'Alcoholic Cocktails', 100.00),
(77, 'Jagermeister Bottle', 'Alcoholic Cocktails', 70.00),
(78, 'Amaretto Disarono Bottle', 'Alcoholic Cocktails', 85.00),
(79, 'Pitcher 1L', 'Alcoholic Cocktails', 50.00);

-- --------------------------------------------------------

--
-- Table structure for table `beverage`
--

CREATE TABLE `beverage` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `price` decimal(6,2) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `beverage`
--

INSERT INTO `beverage` (`id`, `name`, `price`, `category`) VALUES
(1, 'Small Water', 1.50, 'Cold Beverage'),
(2, 'Large Water', 3.00, 'Cold Beverage'),
(3, 'Pepsi', 3.00, 'Cold Beverage'),
(4, 'Pepsi Diet', 3.00, 'Cold Beverage'),
(5, 'Seven up', 3.00, 'Cold Beverage'),
(6, 'Seven up Diet', 3.00, 'Cold Beverage'),
(7, 'Miranda', 3.00, 'Cold Beverage'),
(8, 'Orange juice', 4.00, 'Cold Beverage'),
(9, 'Pineapple Juice', 4.00, 'Cold Beverage'),
(10, 'Ice tea peach', 3.00, 'Cold Beverage'),
(11, 'Iced latte', 4.00, 'Cold Beverage'),
(12, 'Perrier', 4.00, 'Cold Beverage'),
(13, 'Red Bull', 4.00, 'Cold Beverage'),
(14, 'Minted lemonade', 5.00, 'Cold Beverage'),
(15, 'Lemonade', 4.00, 'Cold Beverage'),
(16, 'Nescafe', 3.00, 'Hot Beverage'),
(17, 'Tea', 3.00, 'Hot Beverage'),
(18, 'Cappuccino', 4.00, 'Hot Beverage'),
(19, 'Espresso', 2.50, 'Hot Beverage'),
(20, 'Double espresso', 4.00, 'Hot Beverage'),
(21, 'Rakwe for 2 pers', 5.00, 'Hot Beverage'),
(22, 'Turkish coffee', 2.00, 'Hot Beverage'),
(23, 'Hot chocolate', 4.00, 'Hot Beverage'),
(24, 'Moccaccino', 4.00, 'Hot Beverage'),
(25, 'Frappuccino', 5.00, 'Hot Beverage'),
(26, 'Latte', 3.00, 'Hot Beverage'),
(27, 'Loug Forever Tea pot with jam & biscuits', 16.00, 'Hot Beverage'),
(28, 'Lotus Flower Tea pot with jam & biscuits', 16.00, 'Hot Beverage'),
(29, 'The Heart of Rose Tea pot with jam & biscuits', 16.00, 'Hot Beverage'),
(30, 'White Tea pot with jam & biscuits', 16.00, 'Hot Beverage'),
(31, 'Sunchine Rambow Tea pot with jam & biscuits', 16.00, 'Hot Beverage'),
(32, 'Green Tea Peach pot with jam & biscuits', 16.00, 'Hot Beverage'),
(33, 'Jasmine Fairies Tea pot with jam & biscuits', 16.00, 'Hot Beverage'),
(34, 'Grale Ful Arise Tea pot with jam & biscuits', 16.00, 'Hot Beverage'),
(35, 'Blue butterfly Peach Tea pot with jam & biscuits', 16.00, 'Hot Beverage');

-- --------------------------------------------------------

--
-- Table structure for table `food`
--

CREATE TABLE `food` (
  `id` int(11) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `price` decimal(6,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `food`
--

INSERT INTO `food` (`id`, `category`, `name`, `price`) VALUES
(1, 'Salads', 'Tabouleh', 6.00),
(2, 'Salads', 'Fattouch', 7.00),
(3, 'Salads', 'Najwa Salad', 12.00),
(4, 'Salads', 'Tabboulet Najwa', 8.00),
(5, 'Cold Mezza', 'Hommos', 5.00),
(6, 'Cold Mezza', 'Mtabal Batenjen', 5.00),
(7, 'Cold Mezza', 'Labneh', 5.00),
(8, 'Cold Mezza', 'Labneh bl Toum', 5.50),
(9, 'Cold Mezza', 'Warak Enab', 6.00),
(10, 'Cold Mezza', 'Mtabal Najwa', 8.00),
(11, 'Cold Mezza', 'Tajen Samak', 10.00),
(12, 'Cold Mezza', 'Labneh bil Makdous', 8.00),
(13, 'Cold Mezza', 'Mouhamara bil Joz', 6.50),
(14, 'Cold Mezza', 'Shanklish', 5.50),
(15, 'Cold Mezza', 'Hommos w Arnabit', 7.50),
(16, 'Cold Mezza', 'Hommos Najwa', 9.00),
(17, 'Hot Mezza', 'Lahme ras asfour b debes', 10.00),
(18, 'Hot Mezza', 'French fries', 5.00),
(19, 'Hot Mezza', 'Batata provincial', 5.00),
(20, 'Hot Mezza', 'Batata Harra', 5.00),
(21, 'Hot Mezza', 'Rkakat bjebne', 7.00),
(22, 'Hot Mezza', 'Kebbe bl lahme', 8.00),
(23, 'Hot Mezza', 'Sanbousek', 7.00),
(24, 'Hot Mezza', 'Kebbe Sajiye (Ariche, Festo2 halabi, Snawbar)', 10.00),
(25, 'Hot Mezza', 'Sawda Djej', 7.00),
(26, 'Hot Mezza', 'Makanek', 8.50),
(27, 'Hot Mezza', 'Soujouk bl Khodra', 8.50),
(28, 'Hot Mezza', 'Jweneh bil kizibra', 8.00),
(29, 'Hot Mezza', 'Kraydes provincial (Shrimp)', 12.00),
(30, 'Hot Mezza', 'Fatet kraydes (Shrimp)', 16.00),
(31, 'Hot Mezza', 'Hommos bil lahme', 9.00),
(32, 'Hot Mezza', 'Lahme ras asfour', 10.00),
(33, 'Hot Mezza', 'Halloum mechwe', 5.00),
(34, 'Hot Mezza', 'Arnabit bil thine', 6.00),
(35, 'Our Specialities', 'Keres Kebbe', 6.00),
(36, 'Our Specialities', 'Kebbe nayyeh', 14.00),
(37, 'Our Specialities', 'Hindbe bil zeit', 6.50),
(38, 'Our Specialities', 'Faweregh 200 grams', 15.00),
(39, 'Our Specialities', 'Shish barak', 9.00),
(40, 'Our Specialities', 'Special warak enab & koussa bil lahme (every sunday)', 20.00),
(41, 'Our Specialities', 'Assafir (6 PCS)', 24.00),
(42, 'Our Specialities', 'Escargots (Regular or Provincial) 100 grms', 6.00),
(43, 'Our Specialities', 'Fasoulya arida moutabbaleh', 6.00),
(44, 'Our Specialities', 'Kebbe labniye', 10.00),
(45, 'Our Specialities', 'Soup de crevette (shrimp)', 6.00),
(46, 'Our New Platters', 'Halloumi Sticks', 7.00),
(47, 'Our New Platters', 'Crispy Chicken', 9.00),
(48, 'Our New Platters', 'Marguerita Pizza', 10.00),
(49, 'Our New Platters', 'Beef Shawarma Platter', 14.00),
(50, 'Our New Platters', 'Chicken Shawarma Platter', 12.00),
(51, 'Our New Platters', 'Mix Shawarma Platter', 20.00),
(52, 'Our New Platters', 'Lebanese Hamburguer', 12.00),
(53, 'Our New Platters', 'Chicken Burguer', 10.00),
(54, 'Baking', 'Lahme bi Aajin', 7.00),
(55, 'Baking', 'Soujouk with cheese', 12.00),
(56, 'Baking', 'Rghif Sokhen (4)', 2.50),
(57, 'Mashawi', 'Tawouk Platter', 14.00),
(58, 'Mashawi', 'Lahme Ghanam Platter', 18.00),
(59, 'Mashawi', 'Lahme Beef Platter', 16.00),
(60, 'Mashawi', 'Kafta Platter', 16.00),
(61, 'Mashawi', 'Kabab Platter', 16.00),
(62, 'Mashawi', 'Aarayes kafta', 9.00),
(63, 'Mashawi', 'Mixed grill 1/2 kilo', 26.00),
(64, 'Mashawi', 'Mixed grill 1 kilo', 45.00),
(65, 'Mashawi', 'Farrouj', 26.00),
(66, 'Mashawi', 'Nos Farrouj', 15.00),
(67, 'Mashawi', 'Combo kraydes platter (Shrimp)', 24.00),
(68, 'Mashawi', 'Grilled Makanek (20 Pieces)', 14.00),
(69, 'Mashawi', 'Grilled Potato', 5.00),
(70, 'Desserts', 'Meghli', 5.00),
(71, 'Desserts', 'Ashtaliyyi', 7.00),
(72, 'Desserts', 'Ghazel ashta ice cream', 8.00),
(73, 'Desserts', 'Maamoul ashta', 8.00),
(74, 'Desserts', 'Ice cream 3 scoops (By Rooted, Kfarhbab)', 10.00),
(75, 'Desserts', 'Pain Perdu', 10.00),
(76, 'Desserts', 'Fondant', 12.00);

-- --------------------------------------------------------

--
-- Table structure for table `tobacco`
--

CREATE TABLE `tobacco` (
  `id` int(11) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `price` decimal(6,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tobacco`
--

INSERT INTO `tobacco` (`id`, `category`, `name`, `price`) VALUES
(1, 'Arguile', 'M3assal', 9.00),
(2, 'Arguile', 'Ras Jabale', 10.00),
(3, 'Arguile', 'Boumale', 15.00),
(4, 'Arguile', 'Special', 25.00),
(5, 'Arguile', 'Najwa', 9.00),
(6, 'Arguile', 'Ajami', 10.00),
(7, 'Arguile', 'Ras mouassal', 4.00),
(8, 'Arguile', 'Ras boumali', 5.00),
(9, 'Arguile', 'Ras ajami', 5.00),
(10, 'Arguile', 'Cigar Cohiba', 30.00),
(11, 'Arguile', 'Cigarello King Edwards', 7.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alcohol`
--
ALTER TABLE `alcohol`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `beverage`
--
ALTER TABLE `beverage`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `food`
--
ALTER TABLE `food`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tobacco`
--
ALTER TABLE `tobacco`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `alcohol`
--
ALTER TABLE `alcohol`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT for table `beverage`
--
ALTER TABLE `beverage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `food`
--
ALTER TABLE `food`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `tobacco`
--
ALTER TABLE `tobacco`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
