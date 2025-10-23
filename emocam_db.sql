-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 31, 2025 at 10:41 AM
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
-- Database: `emocam_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `meetings`
--

CREATE TABLE `meetings` (
  `meeting_id` varchar(10) NOT NULL,
  `patient_id` varchar(10) NOT NULL,
  `meeting_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `meetings`
--

INSERT INTO `meetings` (`meeting_id`, `patient_id`, `meeting_date`) VALUES
('ME002', 'PA001', '2025-05-30 11:01:57'),
('ME003', 'PA001', '2025-05-30 11:04:16'),
('ME004', 'PA002', '2025-05-30 18:47:22'),
('ME005', 'PA001', '2025-05-31 08:30:20');

-- --------------------------------------------------------

--
-- Table structure for table `meeting_emotions`
--

CREATE TABLE `meeting_emotions` (
  `id` int(11) NOT NULL,
  `meeting_id` varchar(10) NOT NULL,
  `emotion` varchar(50) NOT NULL,
  `value` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `meeting_emotions`
--

INSERT INTO `meeting_emotions` (`id`, `meeting_id`, `emotion`, `value`) VALUES
(1, 'ME002', 'Angry', 12.5),
(2, 'ME002', 'Disgust', 4.17),
(3, 'ME002', 'Fear', 4.17),
(4, 'ME002', 'Happy', 4.17),
(5, 'ME002', 'Neutral', 70.83),
(6, 'ME002', 'Sad', 4.17),
(7, 'ME002', 'Surprise', 0),
(8, 'ME003', 'Angry', 0),
(9, 'ME003', 'Disgust', 11.11),
(10, 'ME003', 'Fear', 0),
(11, 'ME003', 'Happy', 5.56),
(12, 'ME003', 'Neutral', 77.78),
(13, 'ME003', 'Sad', 5.56),
(14, 'ME003', 'Surprise', 0),
(22, 'ME004', 'Angry', 6.25),
(23, 'ME004', 'Disgust', 0),
(24, 'ME004', 'Fear', 0),
(25, 'ME004', 'Happy', 6.25),
(26, 'ME004', 'Neutral', 87.5),
(27, 'ME004', 'Sad', 0),
(28, 'ME004', 'Surprise', 0),
(29, 'ME005', 'Angry', 4.17),
(30, 'ME005', 'Disgust', 16.67),
(31, 'ME005', 'Fear', 0),
(32, 'ME005', 'Happy', 8.33),
(33, 'ME005', 'Neutral', 62.5),
(34, 'ME005', 'Sad', 8.33),
(35, 'ME005', 'Surprise', 0);

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `patient_id` varchar(10) NOT NULL,
  `user_id` varchar(10) DEFAULT NULL,
  `patient_name` varchar(100) DEFAULT NULL,
  `patient_birthdate` date DEFAULT NULL,
  `patient_email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`patient_id`, `user_id`, `patient_name`, `patient_birthdate`, `patient_email`) VALUES
('PA001', 'PS001', 'Jazlyn Phylicia', '2025-05-02', 'jazlynphylicia@gmail.com'),
('PA002', 'PS001', 'Leon', '2025-03-05', 'leon@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` varchar(10) NOT NULL,
  `username` varchar(100) NOT NULL,
  `birthdate` date NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `birthdate`, `email`, `password`) VALUES
('PS001', 'zephania2006@gmail.com', '2006-02-17', 'zephania2006@gmail.com', 'zep170206');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `meetings`
--
ALTER TABLE `meetings`
  ADD PRIMARY KEY (`meeting_id`),
  ADD KEY `patient_id` (`patient_id`);

--
-- Indexes for table `meeting_emotions`
--
ALTER TABLE `meeting_emotions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `meeting_id` (`meeting_id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`patient_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `meeting_emotions`
--
ALTER TABLE `meeting_emotions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `meetings`
--
ALTER TABLE `meetings`
  ADD CONSTRAINT `meetings_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE;

--
-- Constraints for table `meeting_emotions`
--
ALTER TABLE `meeting_emotions`
  ADD CONSTRAINT `meeting_emotions_ibfk_1` FOREIGN KEY (`meeting_id`) REFERENCES `meetings` (`meeting_id`) ON DELETE CASCADE;

--
-- Constraints for table `patients`
--
ALTER TABLE `patients`
  ADD CONSTRAINT `patients_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
