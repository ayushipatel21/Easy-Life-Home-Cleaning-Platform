-- phpMyAdmin SQL Dump
-- version 4.1.14
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: Nov 28, 2024 at 07:17 AM
-- Server version: 5.6.17
-- PHP Version: 5.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `lifestyle_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_tb`
--

CREATE TABLE IF NOT EXISTS `admin_tb` (
  `a_id` int(11) NOT NULL AUTO_INCREMENT,
  `a_username` varchar(21) NOT NULL,
  `a_password` varchar(21) NOT NULL,
  `a_image` varchar(100) NOT NULL,
  `a_lastvisit` datetime NOT NULL,
  PRIMARY KEY (`a_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `admin_tb`
--

INSERT INTO `admin_tb` (`a_id`, `a_username`, `a_password`, `a_image`, `a_lastvisit`) VALUES
(1, 'admin', '12345', 'a.jpg', '2024-03-01 22:57:07');

-- --------------------------------------------------------

--
-- Table structure for table `area_tb`
--

CREATE TABLE IF NOT EXISTS `area_tb` (
  `a_id` int(11) NOT NULL AUTO_INCREMENT,
  `a_name` varchar(50) NOT NULL,
  `a_status` enum('Active','Deactive') NOT NULL,
  `a_cdate` datetime NOT NULL,
  `a_udate` datetime NOT NULL,
  PRIMARY KEY (`a_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=11 ;

--
-- Dumping data for table `area_tb`
--

INSERT INTO `area_tb` (`a_id`, `a_name`, `a_status`, `a_cdate`, `a_udate`) VALUES
(1, 'Kudasan', 'Active', '2024-02-07 16:02:19', '2024-02-07 16:02:19'),
(2, 'Gift City', 'Active', '2024-02-07 16:02:31', '2024-02-07 16:02:31'),
(3, 'Raysan', 'Active', '2024-02-07 16:02:42', '2024-02-07 16:02:42'),
(4, 'Adalaj', 'Active', '2024-02-07 16:03:18', '2024-02-07 16:03:18'),
(5, 'Sargasan', 'Active', '2024-02-07 16:04:00', '2024-02-07 16:04:00'),
(6, 'Chandkheda', 'Active', '2024-02-07 16:05:51', '2024-02-07 16:05:51'),
(7, 'Koba', 'Active', '2024-02-07 16:05:59', '2024-02-07 16:05:59'),
(8, 'Zundal', 'Active', '2024-02-07 16:06:34', '2024-02-07 16:06:34'),
(9, 'Gota', 'Active', '2024-02-07 16:07:06', '2024-02-07 16:07:06'),
(10, 'Kalol', 'Active', '2024-02-07 16:07:58', '2024-02-07 16:07:58');

-- --------------------------------------------------------

--
-- Table structure for table `booking_tb`
--

CREATE TABLE IF NOT EXISTS `booking_tb` (
  `b_id` int(11) NOT NULL AUTO_INCREMENT,
  `w_id` int(11) NOT NULL,
  `s_id` int(11) NOT NULL,
  `u_id` int(11) NOT NULL,
  `b_timeslot` varchar(20) NOT NULL,
  `a_id` int(11) NOT NULL,
  `s_address` text NOT NULL,
  `b_price` int(11) NOT NULL,
  `b_status` enum('Pending','Confirm','Complete','Cancel') NOT NULL,
  `b_cdate` datetime NOT NULL,
  `b_udate` datetime NOT NULL,
  PRIMARY KEY (`b_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=14 ;

--
-- Dumping data for table `booking_tb`
--

INSERT INTO `booking_tb` (`b_id`, `w_id`, `s_id`, `u_id`, `b_timeslot`, `a_id`, `s_address`, `b_price`, `b_status`, `b_cdate`, `b_udate`) VALUES
(1, 3, 16, 1, '10:00 AM to 11:00 AM', 2, '303 , Sarthi Complex , Hirabaug , Surat', 750, 'Confirm', '2024-02-15 22:35:36', '2024-02-15 22:35:36'),
(2, 1, 5, 2, '4:00 PM to 5:00 PM', 3, 'Giftcity', 499, 'Cancel', '2024-02-15 22:39:42', '2024-02-15 22:39:42'),
(3, 1, 15, 2, '2:00 PM to 3:00 PM', 1, 'D - 904 , Vastu Complex , Mota Varachha , Surat , Gujrat - 395006\r\n', 350, 'Pending', '2024-02-15 22:42:25', '2024-02-15 22:42:25'),
(11, 4, 27, 1, '8:00 AM to 9:00 AM', 2, 'Sector 15', 550, 'Pending', '2024-03-02 11:25:27', '2024-03-02 11:25:27'),
(8, 4, 24, 1, '8:00 AM to 9:00 AM', 2, 'Sector 13', 400, 'Complete', '2024-02-23 14:20:38', '2024-02-23 14:20:38'),
(6, 4, 23, 2, '8:00 AM to 9:00 AM', 1, 'Kudasan', 680, 'Cancel', '2024-02-19 15:47:25', '2024-02-19 15:47:25'),
(9, 3, 18, 1, '12:00 PM to 1:00 PM', 2, '302, Gandhinagar', 750, 'Confirm', '2024-02-23 15:25:42', '2024-02-23 15:25:42'),
(12, 4, 25, 8, '2:00 PM to 3:00 PM', 4, 'sectro : 4D 907/A gandhinager ', 850, 'Pending', '2024-03-02 11:55:18', '2024-03-02 11:55:18'),
(13, 4, 26, 2, '12:00 PM to 1:00 PM', 1, 'Sector = 25 /A', 700, 'Pending', '2024-03-06 15:11:30', '2024-03-06 15:11:30');

-- --------------------------------------------------------

--
-- Table structure for table `category_tb`
--

CREATE TABLE IF NOT EXISTS `category_tb` (
  `cat_id` int(11) NOT NULL AUTO_INCREMENT,
  `cat_name` varchar(50) NOT NULL,
  `cat_img` varchar(100) NOT NULL,
  `cat_status` enum('Active','Deactive') NOT NULL,
  `cat_cdate` datetime NOT NULL,
  `cat_udate` datetime NOT NULL,
  PRIMARY KEY (`cat_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Dumping data for table `category_tb`
--

INSERT INTO `category_tb` (`cat_id`, `cat_name`, `cat_img`, `cat_status`, `cat_cdate`, `cat_udate`) VALUES
(1, 'Baby Sitting', 'babysitter8.webp', 'Active', '2024-02-07 16:54:26', '2024-02-29 21:39:01'),
(2, 'Cooking', 'Cooking5.jpg', 'Active', '2024-02-07 16:57:12', '2024-02-29 21:38:37'),
(3, 'Cleaning', 'cleaning7_REuHKtx.jpg', 'Active', '2024-02-07 16:58:04', '2024-02-29 21:36:16'),
(4, 'Cloth Washing', 'clothwasher3_A5KMxov.webp', 'Active', '2024-02-07 16:59:19', '2024-02-29 21:33:00'),
(5, 'Dish Washing', '1_TYhPvdM.jpg', 'Active', '2024-02-07 17:04:46', '2024-02-29 21:34:40'),
(6, 'Window Cleaning', 'windowcleaning4_BgXGU5U.jpg', 'Active', '2024-02-07 17:08:34', '2024-02-29 21:37:03');

-- --------------------------------------------------------

--
-- Table structure for table `feedback_tb`
--

CREATE TABLE IF NOT EXISTS `feedback_tb` (
  `f_id` int(11) NOT NULL AUTO_INCREMENT,
  `f_name` varchar(20) NOT NULL,
  `f_contact` bigint(22) NOT NULL,
  `f_message` text NOT NULL,
  `f_status` enum('Show','Hide') NOT NULL,
  `f_cdate` datetime NOT NULL,
  `f_udate` datetime NOT NULL,
  PRIMARY KEY (`f_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `feedback_tb`
--

INSERT INTO `feedback_tb` (`f_id`, `f_name`, `f_contact`, `f_message`, `f_status`, `f_cdate`, `f_udate`) VALUES
(1, 'Khushbu', 8812342122, 'Your Worker were on time and did a great job.', 'Hide', '2024-02-07 15:52:37', '2024-02-07 15:52:37'),
(2, 'Rajshree', 9988877222, 'The food was wonderful and all guests enjoyed it very much! Thanks again for all that you do! ', 'Show', '2024-02-07 15:54:16', '2024-02-07 15:54:16'),
(3, 'Madhvi', 9911223444, 'It was a great experience.i have been using service for about 1.5 yrs and completely satisfied.I still remember days when my daughter was just 5 months old and I was worried how can I get good baby sitter. Thanks to You !', 'Show', '2024-02-07 15:57:25', '2024-02-07 15:57:25');

-- --------------------------------------------------------

--
-- Table structure for table `payment_tb`
--

CREATE TABLE IF NOT EXISTS `payment_tb` (
  `p_id` int(11) NOT NULL AUTO_INCREMENT,
  `b_id` int(11) NOT NULL,
  `p_amount` int(11) NOT NULL,
  `p_status` enum('Success','Failed') NOT NULL,
  `p_cdate` datetime NOT NULL,
  PRIMARY KEY (`p_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `payment_tb`
--

INSERT INTO `payment_tb` (`p_id`, `b_id`, `p_amount`, `p_status`, `p_cdate`) VALUES
(1, 1, 900, 'Failed', '2023-11-17 00:00:00'),
(2, 2, 500, 'Success', '2023-11-15 00:00:00'),
(3, 5, 500, 'Success', '2023-11-15 00:00:00'),
(4, 9, 750, 'Success', '2024-02-23 15:27:55'),
(5, 10, 499, 'Success', '2024-02-23 15:29:05'),
(6, 11, 550, 'Success', '2024-03-02 11:26:15'),
(7, 12, 850, 'Success', '2024-03-02 11:56:02'),
(8, 13, 700, 'Failed', '2024-03-06 15:11:30');

-- --------------------------------------------------------

--
-- Table structure for table `service_tb`
--

CREATE TABLE IF NOT EXISTS `service_tb` (
  `s_id` int(11) NOT NULL AUTO_INCREMENT,
  `w_id` int(11) NOT NULL,
  `cat_id` int(11) NOT NULL,
  `s_name` varchar(50) NOT NULL,
  `s_img` varchar(100) NOT NULL,
  `s_price` int(11) NOT NULL,
  `s_details` text NOT NULL,
  `s_disclaminar` text NOT NULL,
  `s_status` enum('Active','Deactive') NOT NULL,
  `s_cdate` datetime NOT NULL,
  `s_udate` datetime NOT NULL,
  `s_experience` varchar(20) NOT NULL,
  PRIMARY KEY (`s_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=28 ;

--
-- Dumping data for table `service_tb`
--

INSERT INTO `service_tb` (`s_id`, `w_id`, `cat_id`, `s_name`, `s_img`, `s_price`, `s_details`, `s_disclaminar`, `s_status`, `s_cdate`, `s_udate`, `s_experience`) VALUES
(1, 2, 1, 'Baby Sitting', 'babysitter1_mr3wSQb.webp', 300, 'The worker Provides care to children inside and outside the home.Prepares healthy meals.Maintains daily schedule.Leads children in fun activities.Provides care to children inside and outside the home.Performs light housework.Leads children in fun activities.Keeps children’s living and play areas tidy.Helps with homework and tutoring as needed. healthy habits and hygiene, and helps with toilet training. ', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-07 20:28:52', '2024-02-15 12:06:50', '3 Year Experience'),
(20, 2, 4, 'Cloth Washing', 'clothwasher4.webp', 500, 'The kind of cleaning service that is provided depends on the client’s needs and the area that is to be cleaned. If the client wants their house to be cleaned then there are home care/home cleaning service also known as home deep cleaning service.  The main purpose of this service is to maintain a high level of cleanliness and hygiene in the home. The cleaners usually follow a checklist of tasks that cover the most important and frequently used areas of the home.The clients who hire a good housekeeping service need not worry about a single cleaning task as everything is always taken care of. Good housekeeping has the best most professional cleaners who are dedicated to providing 100% satisfaction without degrading the quality of service.In-home care service cleans your house from top to bottom, giving your house a deep clean, and fresh look. It includes cleaning the flooring, toilets, and bathrooms; basically, every area in the house is cleaned.', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-12 14:09:59', '2024-02-15 12:07:44', '2 Years Experience'),
(21, 3, 5, 'Dish Washing', '1.jpg', 450, 'Maintains a clean kitchen, properly washes and sorts soiled dishes, and preps foods as needed. Keeps dish area free of clutter and organized. Sets up dish stations, including dish machines and sinks. Maintains clean / dry floors throughout the shift. Collecting used kitchenware from dining and kitchen areas Loading and unloading washing machines Washing specific items by hand (e.g. wooden cutting boards, large pots and delicate china)', 'Your satisfaction is our priority From the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service. For safety, no other jobs should be done while we are cleaning. Having other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.  ', 'Active', '2024-02-12 14:13:54', '2024-02-12 14:13:54', '4 Years Experience'),
(22, 4, 1, 'Baby Sitting', 'babysitter2.jpg', 750, 'The worker Provides care to children inside and outside the home.Prepares healthy meals.Maintains daily schedule.Leads children in fun activities.Provides care to children inside and outside the home.Performs light housework.Leads children in fun activities.Keeps children’s living and play areas tidy.Helps with homework and tutoring as needed. healthy habits and hygiene, and helps with toilet training. ', 'Your satisfaction is our priority From the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service. For safety, no other jobs should be done while we are cleaning. Having other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.  ', 'Active', '2024-02-12 14:30:13', '2024-02-12 14:38:49', '1 Year Experience'),
(23, 4, 6, 'Window Cleaning', 'windowcleaning7.jpg', 680, 'The kind of cleaning service that is provided depends on the client’s needs and the area that is to be cleaned. If the client wants their house to be cleaned then there are home care/home cleaning service also known as home deep cleaning service.  The main purpose of this service is to maintain a high level of cleanliness and hygiene in the home. The cleaners usually follow a checklist of tasks that cover the most important and frequently used areas of the home.The clients who hire a good housekeeping service need not worry about a single cleaning task as everything is always taken care of. Good housekeeping has the best most professional cleaners who are dedicated to providing 100% satisfaction without degrading the quality of service.In-home care service cleans your house from top to bottom, giving your house a deep clean, and fresh look. It includes cleaning the flooring, toilets, and bathrooms; basically, every area in the house is cleaned.', 'Your satisfaction is our priority From the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service. For safety, no other jobs should be done while we are cleaning. Having other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.  ', 'Active', '2024-02-12 14:31:18', '2024-02-12 14:31:18', '3 Year Experience'),
(3, 3, 2, 'Cooking', 'cooking1_gWyPKEr.jpg', 750, 'Ensure ingredients and final products are fresh. Follow recipes, including measuring, weighing and mixing ingredients. Bake, grill, steam and boil meats, vegetables, fish, poultry and other foods. Present, garnish and arrange final dishes. Occasionally serve food. Maintain a clean and safe work area, including handling utensils, equipment and dishes.  Maintain food safety and sanitation standards Clean and sanitize work areas, equipment and utensils.  \r\n\r\n\r\n', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-07 21:13:13', '2024-02-07 21:13:13', '1 Year Experience'),
(4, 1, 3, 'Cleaning', 'cleaning1.webp', 650, 'The kind of cleaning service that is provided depends on the client’s needs and the area that is to be cleaned. The main purpose of this service is to maintain a high level of cleanliness and hygiene in the home. Good housekeeping has the best most professional cleaners who are dedicated to providing 100% satisfaction without degrading the quality of service.In-home care service cleans your house from top to bottom, giving your house a deep clean, and fresh look.\r\n', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-07 21:13:13', '2024-02-12 14:17:46', '1 Year Experience'),
(5, 1, 4, 'Cloth Washing', 'clothwasher9_HGCBH3G.png', 499, 'Sorting, washing, drying, pressing and folding clothing and other textile items . Removing stains from items using the appropriate procedures . Performing minor sewing duties as needed', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-07 21:13:13', '2024-02-12 14:21:46', '3 Year Experience'),
(27, 4, 4, 'Cloth Washing', 'clothwasher7_n279kU1.webp', 550, 'The kind of cleaning service that is provided depends on the client’s needs and the area that is to be cleaned. If the client wants their house to be cleaned then there are home care/home cleaning service also known as home deep cleaning service.  The main purpose of this service is to maintain a high level of cleanliness and hygiene in the home. The cleaners usually follow a checklist of tasks that cover the most important and frequently used areas of the home.The clients who hire a good housekeeping service need not worry about a single cleaning task as everything is always taken care of. Good housekeeping has the best most professional cleaners who are dedicated to providing 100% satisfaction without degrading the quality of service.In-home care service cleans your house from top to bottom, giving your house a deep clean, and fresh look. It includes cleaning the flooring, toilets, and bathrooms; basically, every area in the house is cleaned.', 'Your satisfaction is our priority From the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service. For safety, no other jobs should be done while we are cleaning. Having other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.  ', 'Active', '2024-02-12 14:37:19', '2024-02-12 14:39:22', '2 Years Experience'),
(7, 2, 3, 'Cleaning', 'cleaning6.jpg', 700, 'The kind of cleaning service that is provided depends on the client’s needs and the area that is to be cleaned. The main purpose of this service is to maintain a high level of cleanliness and hygiene in the home. Good housekeeping has the best most professional cleaners who are dedicated to providing 100% satisfaction without degrading the quality of service.In-home care service cleans your house from top to bottom, giving your house a deep clean, and fresh look.\r\n', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-12 12:00:35', '2024-02-15 12:07:54', '3 Year Experience'),
(8, 2, 6, 'Window Cleaning', 'windowcleaning5.jpg', 299, 'The windows around the home are not all that’s included in a cleaning company’s services. Glass doors within the home can get washed as well. Many homeowners choose to hire a professional for their shower doors because they want to ensure it gets washed efficiently so no mold or mildew can grow.', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-12 12:02:59', '2024-02-15 12:08:04', '4 Year Experience '),
(9, 2, 2, 'Cooking', 'Cooking4_zmPRIJs.png', 800, 'Ensure ingredients and final products are fresh. Follow recipes, including measuring, weighing and mixing ingredients. Bake, grill, steam and boil meats, vegetables, fish, poultry and other foods. Present, garnish and arrange final dishes. Occasionally serve food. Maintain a clean and safe work area, including handling utensils, equipment and dishes.  Maintain food safety and sanitation standards Clean and sanitize work areas, equipment and utensils.  \r\n\r\n', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n \r\n', 'Active', '2024-02-12 12:11:42', '2024-02-15 12:08:18', '3 Year Experience'),
(10, 2, 5, 'Dish Washing', 'Dishwasher2.webp', 325, 'Maintains a clean kitchen, properly washes and sorts soiled dishes, and preps foods as needed. Keeps dish area free of clutter and organized. Sets up dish stations, including dish machines and sinks. Maintains clean / dry floors throughout the shift.\r\nCollecting used kitchenware from dining and kitchen areas\r\nLoading and unloading washing machines\r\nWashing specific items by hand (e.g. wooden cutting boards, large pots and delicate china)\r\n', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-12 12:17:18', '2024-02-15 12:08:30', '3 Year Experience'),
(11, 1, 1, 'Baby Sitting', '2_zxkoPl8.jpg', 800, 'The worker Provides care to children inside and outside the home.Prepares healthy meals.Maintains daily schedule.Leads children in fun activities.Provides care to children inside and outside the home.Performs light housework.Leads children in fun activities.Keeps children’s living and play areas tidy.Helps with homework and tutoring as needed. healthy habits and hygiene, and helps with toilet training. ', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-12 12:29:56', '2024-02-12 14:22:15', '5 Years Experience'),
(12, 1, 6, 'Window Cleaning', 'windowcleaning6.jpg', 199, 'Clean windows of various buildings, including commercial and residential properties.\r\nUse specialized equipment and cleaning solutions to ensure that windows are spotless and streak-free.\r\nEnsure that all safety protocols are followed while working at heights.', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-12 12:37:44', '2024-02-12 14:22:42', '3 Year Experience'),
(13, 1, 2, 'Cooking', 'Cooking2.jpg', 900, 'Ensure ingredients and final products are fresh. Follow recipes, including measuring, weighing and mixing ingredients. Bake, grill, steam and boil meats, vegetables, fish, poultry and other foods. Present, garnish and arrange final dishes. Occasionally serve food. Maintain a clean and safe work area, including handling utensils, equipment and dishes.  Maintain food safety and sanitation standards Clean and sanitize work areas, equipment and utensils.  \r\n\r\n', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-12 12:42:27', '2024-02-12 14:23:11', '5 Years Experience'),
(15, 1, 5, 'Dish Washing', 'dishwasher5.jpg', 350, 'Customer service\r\nPlanning and multi-tasking\r\nSelf-motivated with a high energy level\r\nVerbal communication', 'Your satisfaction is our priority\r\nFrom the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service.\r\nFor safety, no other jobs should be done while we are cleaning.\r\nHaving other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.\r\n ', 'Active', '2024-02-12 13:44:36', '2024-02-12 14:26:39', '1 Year Experience'),
(16, 3, 1, 'Baby Sitting', 'babysitter6.webp', 750, 'The worker Provides care to children inside and outside the home.Prepares healthy meals.Maintains daily schedule.Leads children in fun activities.Provides care to children inside and outside the home.Performs light housework.Leads children in fun activities.Keeps children’s living and play areas tidy.Helps with homework and tutoring as needed. healthy habits and hygiene, and helps with toilet training. ', 'Your satisfaction is our priority From the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service. For safety, no other jobs should be done while we are cleaning. Having other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.  ', 'Active', '2024-02-12 13:48:57', '2024-02-12 14:12:06', '3 year Experience'),
(17, 3, 3, 'Cleaning', 'cleaning7.jpg', 670, 'The kind of cleaning service that is provided depends on the client’s needs and the area that is to be cleaned. The main purpose of this service is to maintain a high level of cleanliness and hygiene in the home. Good housekeeping has the best most professional cleaners who are dedicated to providing 100% satisfaction without degrading the quality of service.In-home care service cleans your house from top to bottom, giving your house a deep clean, and fresh look.\r\n', 'Your satisfaction is our priority From the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service. For safety, no other jobs should be done while we are cleaning. Having other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.  ', 'Active', '2024-02-12 13:51:18', '2024-02-12 14:14:52', '4 years Experience'),
(18, 3, 6, 'Window Cleaning', 'windowcleaning4.jpg', 750, ' Many homeowners choose to hire a professional for their shower doors because they want to ensure it gets washed efficiently so no mold or mildew can grow. This area is the perfect breeding ground for both, so having them cleaned well is highly important.', 'Your satisfaction is our priority From the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service. For safety, no other jobs should be done while we are cleaning. Having other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.  ', 'Active', '2024-02-12 13:53:52', '2024-02-12 14:03:57', '5 Years Experience'),
(19, 3, 4, 'Cloth Washing', 'clothwasher3.webp', 450, 'The kind of cleaning service that is provided depends on the client’s needs and the area that is to be cleaned. If the client wants their house to be cleaned then there are home care/home cleaning service also known as home deep cleaning service.  The main purpose of this service is to maintain a high level of cleanliness and hygiene in the home. The cleaners usually follow a checklist of tasks that cover the most important and frequently used areas of the home.The clients who hire a good housekeeping service need not worry about a single cleaning task as everything is always taken care of. Good housekeeping has the best most professional cleaners who are dedicated to providing 100% satisfaction without degrading the quality of service.In-home care service cleans your house from top to bottom, giving your house a deep clean, and fresh look. It includes cleaning the flooring, toilets, and bathrooms; basically, every area in the house is cleaned.', 'Your satisfaction is our priority From the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service. For safety, no other jobs should be done while we are cleaning. Having other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.  ', 'Active', '2024-02-12 13:56:18', '2024-02-12 13:56:18', '3 Year Experience'),
(24, 4, 5, 'Dish Washing', 'Dishwasher3.webp', 400, 'Maintains a clean kitchen, properly washes and sorts soiled dishes, and preps foods as needed. Keeps dish area free of clutter and organized. Sets up dish stations, including dish machines and sinks. Maintains clean / dry floors throughout the shift. Collecting used kitchenware from dining and kitchen areas Loading and unloading washing machines Washing specific items by hand (e.g. wooden cutting boards, large pots and delicate china)', 'Your satisfaction is our priority From the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service. For safety, no other jobs should be done while we are cleaning. Having other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.  ', 'Active', '2024-02-12 14:32:35', '2024-02-12 14:32:35', '6 years Experience'),
(25, 4, 2, 'Cooking', 'Cooking7_DzZ6vvq.jpg', 850, 'Ensure ingredients and final products are fresh. Follow recipes, including measuring, weighing and mixing ingredients. Bake, grill, steam and boil meats, vegetables, fish, poultry and other foods. Present, garnish and arrange final dishes. Occasionally serve food. Maintain a clean and safe work area, including handling utensils, equipment and dishes.  Maintain food safety and sanitation standards Clean and sanitize work areas, equipment and utensils.  \r\n\r\n', 'Your satisfaction is our priority From the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service. For safety, no other jobs should be done while we are cleaning. Having other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.  ', 'Active', '2024-02-12 14:33:42', '2024-02-12 14:33:42', '2 years Experience'),
(26, 4, 3, 'Cleaning', 'cleaning3.jpg', 700, 'The kind of cleaning service that is provided depends on the client’s needs and the area that is to be cleaned. The main purpose of this service is to maintain a high level of cleanliness and hygiene in the home. Good housekeeping has the best most professional cleaners who are dedicated to providing 100% satisfaction without degrading the quality of service.In-home care service cleans your house from top to bottom, giving your house a deep clean, and fresh look.\r\n', 'Your satisfaction is our priority From the moment you sign up for service with Easy to Lifestyle, we make sure you receive the best in Home Care. We will go the extra mile to deliver the best house cleaning experience with a professional maid service. For safety, no other jobs should be done while we are cleaning. Having other work done in a house while our teams are working might affect the cost and time needed to complete the cleaning to your satisfaction.  ', 'Active', '2024-02-12 14:34:54', '2024-02-12 14:34:54', '3 year Experience');

-- --------------------------------------------------------

--
-- Table structure for table `user_tb`
--

CREATE TABLE IF NOT EXISTS `user_tb` (
  `u_id` int(11) NOT NULL AUTO_INCREMENT,
  `a_id` int(11) NOT NULL,
  `u_name` varchar(20) NOT NULL,
  `u_contact` bigint(22) NOT NULL,
  `u_address` text NOT NULL,
  `u_img` varchar(100) NOT NULL,
  `u_password` varchar(20) NOT NULL,
  `u_status` enum('Active','Deactive') NOT NULL,
  `u_cdate` datetime NOT NULL,
  `u_udate` datetime NOT NULL,
  PRIMARY KEY (`u_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=9 ;

--
-- Dumping data for table `user_tb`
--

INSERT INTO `user_tb` (`u_id`, `a_id`, `u_name`, `u_contact`, `u_address`, `u_img`, `u_password`, `u_status`, `u_cdate`, `u_udate`) VALUES
(1, 2, 'khushbu', 9998887772, 'Plot No - 1013/2 , Sector - 13/C , Gandhinagar , Gujrat - 3820161', 'cooking1_koTjVXv.jpg', '12345', 'Active', '2024-02-07 16:13:14', '2024-03-02 11:52:02'),
(2, 1, 'Pahal', 9997778883, 'B-504 , Sarthi Complex , Hirabaug , Surat , Gujrat - 395006', 'cooking1_koTjVXv.jpg', '12345', 'Active', '2024-02-07 16:18:43', '2024-03-06 15:30:20'),
(3, 3, 'Komal', 9988776634, 'Plot no - 1264/2, Sector 4, Gandhinagar, Gujarat - 382016', 'cooking1_koTjVXv.jpg', '12345', 'Active', '2024-02-07 16:23:12', '2024-02-15 22:41:31'),
(4, 6, 'Diya', 9023453468, 'C - 102 , Parshwanath Nagar, ONGC Colony, Chandkheda, Ahmedabad, Gujarat - 382424\r\n', 'cleaning1_nZsBCSs.webp', '12345', 'Active', '2024-02-07 16:29:23', '2024-02-07 16:29:23'),
(8, 4, 'Kyara', 8933445666, 'sector : 4 D - 907/a\r\ngandhinager', 'cleaning1_nZsBCSs.webp', '12345678', 'Active', '2024-03-02 11:53:56', '2024-03-06 14:24:28');

-- --------------------------------------------------------

--
-- Table structure for table `worker_tb`
--

CREATE TABLE IF NOT EXISTS `worker_tb` (
  `w_id` int(11) NOT NULL AUTO_INCREMENT,
  `w_name` varchar(20) NOT NULL,
  `w_contact` bigint(22) NOT NULL,
  `w_address` text NOT NULL,
  `w_img` varchar(100) NOT NULL,
  `w_idproof` varchar(100) NOT NULL,
  `w_password` varchar(20) NOT NULL,
  `w_status` enum('Active','Deactive') NOT NULL,
  `w_cdate` datetime NOT NULL,
  `w_udate` datetime NOT NULL,
  PRIMARY KEY (`w_id`)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1 AUTO_INCREMENT=6 ;

--
-- Dumping data for table `worker_tb`
--

INSERT INTO `worker_tb` (`w_id`, `w_name`, `w_contact`, `w_address`, `w_img`, `w_idproof`, `w_password`, `w_status`, `w_cdate`, `w_udate`) VALUES
(1, 'Rahul', 9998887772, 'Plot No - 1014/1 , Sector - 13/C , Gandhinagar , Gujrat - 382016', 'images (3).jpeg.jpg', 'Adhar1_FiG9Oqo.jpg', '12345', 'Active', '2024-02-12 22:58:09', '2024-08-28 14:07:45'),
(2, 'Roshni', 9933224455, 'Plot No - 1013/1 , Sector - 13/C , Gandhinagar , Gujrat - 382016\r\n', 'images (1).jpeg.jpg', 'Adhar2_WTtEWMh.webp', '12345', 'Active', '2024-02-12 23:00:03', '2024-03-06 15:42:12'),
(3, 'Bhoomi', 8933445522, 'D - 904 , Vastu Complex , Mota Varachha , Surat , Gujrat - 395006\r\n', 'f1205880-3a75-43ed-a4f1-9fa90aa574aa_KSA+SEO+Articles+Images+(50).jpeg.jpg', 'aadhar3_NtatK9c.jpg', '12345', 'Active', '2024-02-12 23:02:33', '2024-03-06 15:45:56'),
(4, 'Krish', 8403468798, 'D - 302 , Parshwanath Nagar, ONGC Colony, Chandkheda, Ahmedabad, Gujarat - 382424\r\n', 'team4.jpg', 'adhar4_qiPFI6J.jpg', '12345', 'Active', '2024-02-12 23:08:30', '2024-03-06 15:40:51');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
