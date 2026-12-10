-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2026 at 05:35 PM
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
-- Database: `sortly`
--

-- --------------------------------------------------------

--
-- Table structure for table `centre_accepted_categories`
--

CREATE TABLE `centre_accepted_categories` (
  `centre_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `centre_opening_hours`
--

CREATE TABLE `centre_opening_hours` (
  `hours_id` int(11) NOT NULL,
  `centre_id` int(11) NOT NULL,
  `weekday` tinyint(4) NOT NULL,
  `opens_at` time DEFAULT NULL,
  `closes_at` time DEFAULT NULL,
  `is_closed` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `collection_date_overrides`
--

CREATE TABLE `collection_date_overrides` (
  `override_id` int(11) NOT NULL,
  `schedule_id` int(11) NOT NULL,
  `override_date` date NOT NULL,
  `is_cancelled` tinyint(1) NOT NULL DEFAULT 0,
  `notes` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `collection_schedules`
--

CREATE TABLE `collection_schedules` (
  `schedule_id` int(11) NOT NULL,
  `locality_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `weekday` tinyint(4) NOT NULL,
  `collection_time` time DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `disposal_instructions`
--

CREATE TABLE `disposal_instructions` (
  `instruction_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `instruction_text` text NOT NULL,
  `display_order` smallint(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fines`
--

CREATE TABLE `fines` (
  `fine_id` int(11) NOT NULL,
  `fine_title` varchar(150) NOT NULL,
  `fine_description` text NOT NULL,
  `amount_eur` decimal(10,2) DEFAULT NULL,
  `payment_url` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fine_categories`
--

CREATE TABLE `fine_categories` (
  `fine_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fine_sources`
--

CREATE TABLE `fine_sources` (
  `fine_id` int(11) NOT NULL,
  `source_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `guidance_articles`
--

CREATE TABLE `guidance_articles` (
  `article_id` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `title` varchar(180) NOT NULL,
  `body` text NOT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `guidance_article_items`
--

CREATE TABLE `guidance_article_items` (
  `article_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `guidance_sources`
--

CREATE TABLE `guidance_sources` (
  `article_id` int(11) NOT NULL,
  `source_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `localities`
--

CREATE TABLE `localities` (
  `locality_id` int(11) NOT NULL,
  `locality_name` varchar(30) NOT NULL,
  `region` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `localities`
--

INSERT INTO `localities` (`locality_id`, `locality_name`, `region`) VALUES
(1, 'Naxxar', 'Northern'),
(2, 'Swieqi', 'Eastern'),
(3, 'Ħamrun', 'Port'),
(4, 'Sliema', 'Eastern'),
(5, 'Mosta', 'Northern');

-- --------------------------------------------------------

--
-- Table structure for table `official_sources`
--

CREATE TABLE `official_sources` (
  `source_id` int(11) NOT NULL,
  `source_name` varchar(160) NOT NULL,
  `source_url` varchar(500) NOT NULL,
  `accessed_on` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `official_sources`
--

INSERT INTO `official_sources` (`source_id`, `source_name`, `source_url`, `accessed_on`) VALUES
(1, 'WasteServ Malta', 'https://www.wsm.com.mt/', '0000-00-00'),
(2, 'Environment and Resources Authority', 'https://era.org.mt/', '0000-00-00'),
(3, 'Legislation Malta', 'https://legislation.mt/', '0000-00-00');

-- --------------------------------------------------------

--
-- Table structure for table `recycling_centres`
--

CREATE TABLE `recycling_centres` (
  `centre_id` int(11) NOT NULL,
  `locality_id` int(11) NOT NULL,
  `centre_name` varchar(150) NOT NULL,
  `address` varchar(255) NOT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`) VALUES
(1, 'resident'),
(2, 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `locality_id` int(11) DEFAULT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `waste_categories`
--

CREATE TABLE `waste_categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(80) NOT NULL,
  `colour_hex` char(7) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `waste_categories`
--

INSERT INTO `waste_categories` (`category_id`, `category_name`, `colour_hex`, `description`) VALUES
(1, 'Organic', '#34C759', ''),
(2, 'Recycling', '#2F80ED', ''),
(3, 'Mixed', '#2D2D2D', ''),
(4, 'Glass', '#F59E0B', '');

-- --------------------------------------------------------

--
-- Table structure for table `waste_items`
--

CREATE TABLE `waste_items` (
  `item_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `item_name` varchar(150) NOT NULL,
  `description` text NOT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `waste_item_keywords`
--

CREATE TABLE `waste_item_keywords` (
  `keyword_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `keyword` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `centre_accepted_categories`
--
ALTER TABLE `centre_accepted_categories`
  ADD PRIMARY KEY (`centre_id`,`category_id`),
  ADD KEY `fk_accepted_category` (`category_id`);

--
-- Indexes for table `centre_opening_hours`
--
ALTER TABLE `centre_opening_hours`
  ADD PRIMARY KEY (`hours_id`),
  ADD KEY `centre_id` (`centre_id`);

--
-- Indexes for table `collection_date_overrides`
--
ALTER TABLE `collection_date_overrides`
  ADD PRIMARY KEY (`override_id`),
  ADD KEY `schedule_id` (`schedule_id`);

--
-- Indexes for table `collection_schedules`
--
ALTER TABLE `collection_schedules`
  ADD PRIMARY KEY (`schedule_id`),
  ADD KEY `locality_id` (`locality_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `disposal_instructions`
--
ALTER TABLE `disposal_instructions`
  ADD PRIMARY KEY (`instruction_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `fines`
--
ALTER TABLE `fines`
  ADD PRIMARY KEY (`fine_id`);

--
-- Indexes for table `fine_categories`
--
ALTER TABLE `fine_categories`
  ADD PRIMARY KEY (`fine_id`,`category_id`),
  ADD KEY `fk_fine_categories_category` (`category_id`);

--
-- Indexes for table `fine_sources`
--
ALTER TABLE `fine_sources`
  ADD PRIMARY KEY (`fine_id`,`source_id`),
  ADD KEY `fk_fine_sources_source` (`source_id`);

--
-- Indexes for table `guidance_articles`
--
ALTER TABLE `guidance_articles`
  ADD PRIMARY KEY (`article_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `guidance_article_items`
--
ALTER TABLE `guidance_article_items`
  ADD PRIMARY KEY (`article_id`,`item_id`),
  ADD KEY `fk_article_items_item` (`item_id`);

--
-- Indexes for table `guidance_sources`
--
ALTER TABLE `guidance_sources`
  ADD PRIMARY KEY (`article_id`,`source_id`),
  ADD KEY `fk_guidance_source` (`source_id`);

--
-- Indexes for table `localities`
--
ALTER TABLE `localities`
  ADD PRIMARY KEY (`locality_id`),
  ADD UNIQUE KEY `locality_name` (`locality_name`);

--
-- Indexes for table `official_sources`
--
ALTER TABLE `official_sources`
  ADD PRIMARY KEY (`source_id`);

--
-- Indexes for table `recycling_centres`
--
ALTER TABLE `recycling_centres`
  ADD PRIMARY KEY (`centre_id`),
  ADD KEY `locality_id` (`locality_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD UNIQUE KEY `role_id` (`role_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `role_id` (`role_id`),
  ADD KEY `locality_id` (`locality_id`);

--
-- Indexes for table `waste_categories`
--
ALTER TABLE `waste_categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`);

--
-- Indexes for table `waste_items`
--
ALTER TABLE `waste_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `waste_item_keywords`
--
ALTER TABLE `waste_item_keywords`
  ADD PRIMARY KEY (`keyword_id`),
  ADD KEY `item_id` (`item_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `centre_opening_hours`
--
ALTER TABLE `centre_opening_hours`
  MODIFY `hours_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `collection_date_overrides`
--
ALTER TABLE `collection_date_overrides`
  MODIFY `override_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `collection_schedules`
--
ALTER TABLE `collection_schedules`
  MODIFY `schedule_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `disposal_instructions`
--
ALTER TABLE `disposal_instructions`
  MODIFY `instruction_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fines`
--
ALTER TABLE `fines`
  MODIFY `fine_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `guidance_articles`
--
ALTER TABLE `guidance_articles`
  MODIFY `article_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `localities`
--
ALTER TABLE `localities`
  MODIFY `locality_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `official_sources`
--
ALTER TABLE `official_sources`
  MODIFY `source_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `recycling_centres`
--
ALTER TABLE `recycling_centres`
  MODIFY `centre_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `waste_categories`
--
ALTER TABLE `waste_categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `waste_items`
--
ALTER TABLE `waste_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `waste_item_keywords`
--
ALTER TABLE `waste_item_keywords`
  MODIFY `keyword_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `centre_accepted_categories`
--
ALTER TABLE `centre_accepted_categories`
  ADD CONSTRAINT `fk_accepted_category` FOREIGN KEY (`category_id`) REFERENCES `waste_categories` (`category_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_accepted_centre` FOREIGN KEY (`centre_id`) REFERENCES `recycling_centres` (`centre_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `centre_opening_hours`
--
ALTER TABLE `centre_opening_hours`
  ADD CONSTRAINT `fk_hours_centre` FOREIGN KEY (`centre_id`) REFERENCES `recycling_centres` (`centre_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `collection_date_overrides`
--
ALTER TABLE `collection_date_overrides`
  ADD CONSTRAINT `fk_overrides_schedule` FOREIGN KEY (`schedule_id`) REFERENCES `collection_schedules` (`schedule_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `collection_schedules`
--
ALTER TABLE `collection_schedules`
  ADD CONSTRAINT `fk_schedules_category` FOREIGN KEY (`category_id`) REFERENCES `waste_categories` (`category_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_schedules_locality` FOREIGN KEY (`locality_id`) REFERENCES `localities` (`locality_id`) ON UPDATE CASCADE;

--
-- Constraints for table `disposal_instructions`
--
ALTER TABLE `disposal_instructions`
  ADD CONSTRAINT `fk_instructions_item` FOREIGN KEY (`item_id`) REFERENCES `waste_items` (`item_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `fine_categories`
--
ALTER TABLE `fine_categories`
  ADD CONSTRAINT `fk_fine_categories_category` FOREIGN KEY (`category_id`) REFERENCES `waste_categories` (`category_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fine_categories_fine` FOREIGN KEY (`fine_id`) REFERENCES `fines` (`fine_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `fine_sources`
--
ALTER TABLE `fine_sources`
  ADD CONSTRAINT `fk_fine_sources_fine` FOREIGN KEY (`fine_id`) REFERENCES `fines` (`fine_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fine_sources_source` FOREIGN KEY (`source_id`) REFERENCES `official_sources` (`source_id`) ON UPDATE CASCADE;

--
-- Constraints for table `guidance_articles`
--
ALTER TABLE `guidance_articles`
  ADD CONSTRAINT `fk_articles_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `guidance_article_items`
--
ALTER TABLE `guidance_article_items`
  ADD CONSTRAINT `fk_article_items_article` FOREIGN KEY (`article_id`) REFERENCES `guidance_articles` (`article_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_article_items_item` FOREIGN KEY (`item_id`) REFERENCES `waste_items` (`item_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `guidance_sources`
--
ALTER TABLE `guidance_sources`
  ADD CONSTRAINT `fk_guidance_article` FOREIGN KEY (`article_id`) REFERENCES `guidance_articles` (`article_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_guidance_source` FOREIGN KEY (`source_id`) REFERENCES `official_sources` (`source_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recycling_centres`
--
ALTER TABLE `recycling_centres`
  ADD CONSTRAINT `fk_centres_locality` FOREIGN KEY (`locality_id`) REFERENCES `localities` (`locality_id`) ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_locality` FOREIGN KEY (`locality_id`) REFERENCES `localities` (`locality_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON UPDATE CASCADE;

--
-- Constraints for table `waste_items`
--
ALTER TABLE `waste_items`
  ADD CONSTRAINT `fk_items_category` FOREIGN KEY (`category_id`) REFERENCES `waste_categories` (`category_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_items_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `waste_item_keywords`
--
ALTER TABLE `waste_item_keywords`
  ADD CONSTRAINT `fk_keywords_item` FOREIGN KEY (`item_id`) REFERENCES `waste_items` (`item_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
