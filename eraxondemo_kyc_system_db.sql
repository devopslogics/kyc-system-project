-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 04, 2025 at 07:04 PM
-- Server version: 10.6.23-MariaDB
-- PHP Version: 8.4.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `eraxondemo_kyc_system_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-marine@s0cialhub.33mail.com|136.144.43.150', 'i:1;', 1759449165),
('laravel-cache-marine@s0cialhub.33mail.com|136.144.43.150:timer', 'i:1759449165;', 1759449165);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kyc_forms`
--

CREATE TABLE `kyc_forms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` char(36) NOT NULL,
  `fields` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`fields`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kyc_forms`
--

INSERT INTO `kyc_forms` (`id`, `user_id`, `title`, `slug`, `fields`, `created_at`, `updated_at`) VALUES
(3, 3, 'Hello world', 'fb216c79-d5f1-4547-b0d5-e97b00256213', '[{\"key\":\"field_1\",\"label\":\"CNIC\",\"required\":\"1\"}]', '2025-09-03 17:05:41', '2025-09-03 17:05:41'),
(4, 3, 'Attiq', 'f184f0b4-8371-43dd-b536-450f10e20f36', '[{\"key\":\"field_1\",\"label\":\"CNIC\",\"required\":\"1\"}]', '2025-09-03 17:09:48', '2025-09-03 17:09:48'),
(5, 3, 'neww', '27d682e2-fd4d-4c86-a290-b9550d0dacd6', '[{\"key\":\"field_1\",\"label\":\"Paass\",\"required\":\"1\"}]', '2025-09-03 17:25:32', '2025-09-03 17:25:32'),
(6, 3, 'adsad', '2682baa4-4296-4d11-a017-e41dd07bc957', '[{\"key\":\"field_1\",\"label\":\"CNICC\",\"required\":\"1\"}]', '2025-09-03 17:32:28', '2025-09-03 17:32:28'),
(7, 3, 'dev new', '4c559469-9f9b-47a6-ac5a-06a987530fcd', '[{\"key\":\"field_1\",\"label\":\"Cnic\",\"required\":\"1\"}]', '2025-09-03 20:02:30', '2025-09-03 20:02:30'),
(8, 3, 'new way', 'ba6b0b2e-826d-4084-a79f-5788f446639d', '[{\"key\":\"field_1\",\"label\":\"CNIC\",\"required\":\"1\"}]', '2025-09-03 20:14:40', '2025-09-03 20:14:40'),
(9, 3, 'New Titlt', '64a5906d-5fec-4089-becd-bb3842def404', '[{\"key\":\"field_1\",\"label\":\"Cnic\",\"required\":\"1\"}]', '2025-09-03 20:48:21', '2025-09-03 20:48:21'),
(10, 3, 'Hello', '496f443c-d535-4de2-87fe-ab977119ee31', '[{\"key\":\"field_1\",\"label\":\"pciturwe\",\"required\":\"1\"}]', '2025-09-03 22:01:53', '2025-09-03 22:01:53'),
(11, 5, 'trgfsd', '88031ef1-0ba9-411f-89ac-fa4bc2b34894', '[{\"key\":\"field_1\",\"label\":\"gffsdgfs\",\"required\":\"1\"}]', '2025-09-03 22:10:56', '2025-09-03 22:10:56'),
(12, 6, 'fghgfh', '6f0e55d0-3831-46fb-8ff5-9029a5019035', '[{\"key\":\"field_1\",\"label\":\"sgfghs\",\"required\":\"1\"}]', '2025-09-03 22:13:11', '2025-09-03 22:13:11'),
(16, 3, 'Capture Picture For review', 'e40bc792-5bfe-43af-b3bc-ff703f1daa6c', '[{\"key\":\"field_1\",\"label\":\"CNIC\",\"required\":\"1\"},{\"key\":\"field_2\",\"label\":\"Passport\",\"required\":\"1\"},{\"key\":\"field_3\",\"label\":\"Driving License\",\"required\":\"1\"},{\"key\":\"field_4\",\"label\":\"Publication\",\"required\":\"1\"}]', '2025-09-04 11:11:16', '2025-09-04 11:11:16'),
(17, 3, 'NEW FINAL ADMIN TEST', '4ae2ab01-a0ee-4cb6-8a6e-4d6d6e1aecb8', '[{\"key\":\"field_1\",\"label\":\"cnic\",\"required\":\"1\"},{\"key\":\"field_2\",\"label\":\"passport\",\"required\":\"1\"}]', '2025-09-04 12:48:55', '2025-09-04 12:48:55'),
(18, 7, 'Shoaib - KYC', '6e85ad49-ce3f-47d4-a3cd-360a7c25b8fb', '[{\"key\":\"field_1\",\"label\":\"CNIC\",\"required\":\"1\"},{\"key\":\"field_2\",\"label\":\"Passport\",\"required\":\"1\"}]', '2025-09-04 17:37:47', '2025-09-04 17:37:47'),
(19, 8, 'ID Verification', '43c095f9-a3c4-4eb0-ba2b-ae3344ff8bf4', '[{\"key\":\"field_1\",\"label\":\"ID Front\",\"required\":\"1\"},{\"key\":\"field_2\",\"label\":\"ID Back\",\"required\":\"1\"},{\"key\":\"field_3\",\"label\":\"Passport Front\",\"required\":\"1\"},{\"key\":\"field_4\",\"label\":\"Passport Back\",\"required\":\"1\"}]', '2025-09-06 03:17:03', '2025-09-06 03:17:03'),
(22, 10, 'ID', '849a945a-10df-4a1b-ac3b-51c84fd65469', '[{\"key\":\"field_1\",\"label\":\"ID Front\",\"required\":\"1\"},{\"key\":\"field_2\",\"label\":\"ID Back\",\"required\":\"1\"},{\"key\":\"field_3\",\"label\":\"Passport Front\",\"required\":\"1\"},{\"key\":\"field_4\",\"label\":\"Passport Back\",\"required\":\"1\"},{\"key\":\"field_5\",\"label\":\"Selfie with ID\",\"required\":\"1\"},{\"key\":\"field_6\",\"label\":\"Selfie with Passport\",\"required\":\"1\"}]', '2025-09-17 00:14:28', '2025-09-17 00:14:28'),
(23, 10, 'VERIFICATION TESTING', '599ae238-1fb6-4f43-9734-3605f80cc23c', '[{\"key\":\"field_1\",\"label\":\"ID Front\",\"required\":\"1\"}]', '2025-09-17 00:24:29', '2025-09-17 00:24:29'),
(24, 10, 'VERIFICATION TESTING (2)', '2c0c37b0-e8aa-4396-9cb1-6ad9fc69c44b', '[{\"key\":\"field_1\",\"label\":\"ID Front\",\"required\":\"1\"},{\"key\":\"field_2\",\"label\":\"ID Back\",\"required\":\"1\"}]', '2025-09-17 00:25:33', '2025-09-17 00:25:33'),
(25, 10, 'VERIFICATION TESTING (3)', '9a44b466-8777-4f90-8d24-4d7c2aa04e4a', '[{\"key\":\"field_1\",\"label\":\"ID Front\",\"required\":\"1\"},{\"key\":\"field_2\",\"label\":\"ID Back\",\"required\":\"1\"},{\"key\":\"field_3\",\"label\":\"Selfie with ID\",\"required\":\"1\"}]', '2025-09-17 00:48:11', '2025-09-17 00:48:11'),
(26, 10, 'Verification Testing (4)', '455b2ffe-f401-4591-b229-ff25935b30b0', '[{\"key\":\"field_1\",\"label\":\"ID Front\",\"required\":\"1\"},{\"key\":\"field_2\",\"label\":\"ID Back\",\"required\":\"1\"},{\"key\":\"field_3\",\"label\":\"Passport Front\",\"required\":\"1\"},{\"key\":\"field_4\",\"label\":\"Passport Back\",\"required\":\"1\"},{\"key\":\"field_5\",\"label\":\"Selfie with ID\",\"required\":\"1\"},{\"key\":\"field_6\",\"label\":\"Selfie with Passport\",\"required\":\"1\"}]', '2025-09-17 01:15:28', '2025-09-17 01:15:28'),
(27, 3, 'wrwer', 'a076f992-2e42-42f7-8f4a-5f2845ef2b45', '[{\"key\":\"field_1\",\"label\":\"wer\",\"required\":\"1\"}]', '2025-10-02 12:37:25', '2025-10-02 12:37:25');

-- --------------------------------------------------------

--
-- Table structure for table `kyc_images`
--

CREATE TABLE `kyc_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kyc_submission_id` bigint(20) UNSIGNED NOT NULL,
  `field_key` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kyc_images`
--

INSERT INTO `kyc_images` (`id`, `kyc_submission_id`, `field_key`, `path`, `created_at`, `updated_at`) VALUES
(5, 4, 'field_1', 'kyc_images/4/4/SJ720NOKECWWR7hEBDoWmYTneW0HtXCzUkd6FFxX.jpg', '2025-09-03 17:10:33', '2025-09-03 17:10:33'),
(6, 5, 'field_1', 'kyc_images/4/5/Ff2hFX8UoV4y9BIzG6sa8ufhrTVziHa9so4qH1Fh.jpg', '2025-09-03 17:11:02', '2025-09-03 17:11:02'),
(7, 6, 'field_1', 'kyc_images/5/6/fvhoMtiXnSLfE9IYppewKM5ugxiRHtXQKRIXR5eW.jpg', '2025-09-03 17:25:42', '2025-09-03 17:25:42'),
(8, 7, 'field_1', 'kyc_images/6/7/P7QHBkSIbcncU9Eytk41XayV6bYnkD4dLZ5PndSx.jpg', '2025-09-03 17:32:49', '2025-09-03 17:32:49'),
(9, 8, 'field_1', 'kyc_images/6/8/rVTvsQfiZ8gucW1GCcDAyoyqybVL840bNwe4CXNU.jpg', '2025-09-03 19:53:51', '2025-09-03 19:53:51'),
(10, 9, 'field_1', 'kyc_images/7/9/DMbthT14zK2FLNPwGYVb2vaa1fbwu0bpBLaf1mT0.jpg', '2025-09-03 20:02:52', '2025-09-03 20:02:52'),
(11, 10, 'field_1', 'kyc_images/8/10/exQ7bV7OvM1ufBYRu4GbjyT8maBWz3Ke5tdfSmJJ.jpg', '2025-09-03 20:14:57', '2025-09-03 20:14:57'),
(12, 11, 'field_1', 'kyc_images/9/11/EyzVpkVfUvvQvfLQT1HZSylQEEENCUuiZSF98Ylb.jpg', '2025-09-03 20:48:39', '2025-09-03 20:48:39'),
(13, 12, 'field_1', 'kyc_images/10/12/8Q3JkUo97VQBfZu7gE7eZWSzyfeJJJ1k4DoafedV.jpg', '2025-09-03 22:02:28', '2025-09-03 22:02:28'),
(15, 14, 'field_1', 'kyc_images/6/14/xwVYbko4C4xsIW7eRFRBXd3YvtX83igH1VbP1NII.png', '2025-09-04 09:27:39', '2025-09-04 09:27:39'),
(24, 19, 'field_1', 'kyc_images/16/19/hEZHihifI2vN6jlqfGhTWlpfptOoyDIS9dAIEYxs.jpg', '2025-09-04 11:15:00', '2025-09-04 11:15:00'),
(25, 19, 'field_2', 'kyc_images/16/19/Q1rVGzM7DkSmitjkWeKGouGAkMcYXXBKF2vRCL73.jpg', '2025-09-04 11:15:00', '2025-09-04 11:15:00'),
(26, 19, 'field_3', 'kyc_images/16/19/Q8VFV47ngOCVimAGf2rhlvCnga2NBZs8IRM1xEAj.jpg', '2025-09-04 11:15:00', '2025-09-04 11:15:00'),
(27, 19, 'field_4', 'kyc_images/16/19/PqbvePYFmApn16QNIHHbz8gcCZ995xnQT20v8oeu.jpg', '2025-09-04 11:15:00', '2025-09-04 11:15:00'),
(31, 23, 'field_1', 'kyc_images/16/23/gSHDExOVKO4qs2rb9mbq8wTD8HCVXYYBU8KVPshr.jpg', '2025-09-04 12:43:41', '2025-09-04 12:43:41'),
(32, 23, 'field_2', 'kyc_images/16/23/FeCnMZ72eCR3UQIyD8Hw9nvyxMYJxH3vSdjor1Gl.jpg', '2025-09-04 12:43:41', '2025-09-04 12:43:41'),
(33, 23, 'field_3', 'kyc_images/16/23/7vtWzKM8eVIDMf54rFXnFZuZ12mraDXQh7xKjCU0.jpg', '2025-09-04 12:43:41', '2025-09-04 12:43:41'),
(34, 23, 'field_4', 'kyc_images/16/23/9QetMw9GcZdbZ8CZ2PpTyPyOnxuXTUezL4IyxP0q.jpg', '2025-09-04 12:43:41', '2025-09-04 12:43:41'),
(35, 24, 'field_1', 'kyc_images/10/24/zo7oWHPDHkzSSu5hutKDZAW0jWsFAiO6tQLBstbG.jpg', '2025-09-04 12:47:07', '2025-09-04 12:47:07'),
(36, 25, 'field_1', 'kyc_images/17/25/f7Wpe5RUxhyHrsxf7q5t4ulaP2z1ETSnxJzhzuyw.jpg', '2025-09-04 12:50:08', '2025-09-04 12:50:08'),
(37, 25, 'field_2', 'kyc_images/17/25/1AErNBXjdCK2A0zylaQRwvD2o6OVU1Ap58gXf6z6.jpg', '2025-09-04 12:50:08', '2025-09-04 12:50:08'),
(38, 26, 'field_1', 'kyc_images/18/26/gwYgiWk9lJmJVaLUTL3XJ3C30iSUKVAjRhZEIxSI.jpg', '2025-09-04 17:39:19', '2025-09-04 17:39:19'),
(39, 26, 'field_2', 'kyc_images/18/26/edPij41vMmyAxho4FhWvmMPdZelmNY1ZHdwTkzhK.jpg', '2025-09-04 17:39:19', '2025-09-04 17:39:19'),
(40, 27, 'field_1', 'kyc_images/23/27/wH5s37HoS31K9XcCo7gJWSKjqWT9WbSbP5SFMtGB.jpg', '2025-09-17 00:24:45', '2025-09-17 00:24:45'),
(41, 28, 'field_1', 'kyc_images/24/28/y5hEVIBRD0hFTKnNAt9Hs4kuut1ZaD8bFU8Ok5Kj.jpg', '2025-09-17 00:44:43', '2025-09-17 00:44:43'),
(42, 28, 'field_2', 'kyc_images/24/28/va8FAWbBihICpDy1a4KMgPgQlfhCyMbybgIESQVd.jpg', '2025-09-17 00:44:43', '2025-09-17 00:44:43'),
(43, 29, 'field_1', 'kyc_images/25/29/dlsXawLaVBt50EQv2WPQFzKOgViv7r1wUDgCWBiT.jpg', '2025-09-17 00:48:46', '2025-09-17 00:48:46'),
(44, 29, 'field_2', 'kyc_images/25/29/kFUGZKvlWRkTN7u1rttJmlVT6MY3fWtBSXehKtYj.jpg', '2025-09-17 00:48:46', '2025-09-17 00:48:46'),
(45, 29, 'field_3', 'kyc_images/25/29/ozIrhmmia0Me62f0dB9xYh2QvRJuES1WuzUDGsOZ.jpg', '2025-09-17 00:48:46', '2025-09-17 00:48:46'),
(46, 30, 'field_1', 'kyc_images/25/30/tcPthEE3OVyp7HYzKmuPyOcZwNdpXMkAU8qWNfZR.jpg', '2025-09-17 01:10:56', '2025-09-17 01:10:56'),
(47, 30, 'field_2', 'kyc_images/25/30/3cbQt53dPbts4803lQZ1fPx6e80YGXVQXaf296P7.jpg', '2025-09-17 01:10:56', '2025-09-17 01:10:56'),
(48, 30, 'field_3', 'kyc_images/25/30/qNV5jnz632G2fOHdNQAbhh7bgOvAE9Jxzmpo5Rab.jpg', '2025-09-17 01:10:56', '2025-09-17 01:10:56'),
(49, 31, 'field_1', 'kyc_images/25/31/ZjEwK0z7dAtPUB67Obv2NUR0souQhYHdKbA1pdeG.jpg', '2025-09-17 01:11:54', '2025-09-17 01:11:54'),
(50, 31, 'field_2', 'kyc_images/25/31/hj1SHsXHko7JrO9WhDBXtutQoHHhxcyKAAXBHBCz.jpg', '2025-09-17 01:11:54', '2025-09-17 01:11:54'),
(51, 31, 'field_3', 'kyc_images/25/31/C9ywaeE4SOeSyAyOLF9F1rjfHIeAaeGQgHgO3JbB.jpg', '2025-09-17 01:11:54', '2025-09-17 01:11:54'),
(52, 32, 'field_1', 'kyc_images/25/32/6tYJ3qSW9KPtSdohgdg2lzSVqIzVbGoCl11eehJy.png', '2025-09-17 01:13:20', '2025-09-17 01:13:20'),
(53, 32, 'field_2', 'kyc_images/25/32/qpW6u35VeDsYjFBzzheW5oBiviFSGs09gkX1SCsi.jpg', '2025-09-17 01:13:20', '2025-09-17 01:13:20'),
(54, 32, 'field_3', 'kyc_images/25/32/r8acpE8sHorKGMS4ft6KUiYm1l2ydMdgthWQ0Gbg.jpg', '2025-09-17 01:13:20', '2025-09-17 01:13:20'),
(55, 33, 'field_1', 'kyc_images/25/33/5acpts4cBfAaR8D8afrGKgJzSpc8eVX6Oc4uXf7o.png', '2025-09-17 01:14:24', '2025-09-17 01:14:24'),
(56, 33, 'field_2', 'kyc_images/25/33/Gqfk6aCBXmHHKxMEu4EJghWrlRVtWgySn52D4P9Z.jpg', '2025-09-17 01:14:24', '2025-09-17 01:14:24'),
(57, 33, 'field_3', 'kyc_images/25/33/M7p1a5xao2deM2uWcbbJ6IOeEFf93dccVPUdYp8U.jpg', '2025-09-17 01:14:24', '2025-09-17 01:14:24'),
(58, 34, 'field_1', 'kyc_images/26/34/ZNVXVwAyqoX1n4UeZWYdZwVUVGDCtVAbGHBPsT20.jpg', '2025-09-17 01:17:21', '2025-09-17 01:17:21'),
(59, 34, 'field_2', 'kyc_images/26/34/nAAjxS51Zl0tOgPwPZeHR6os4kBzjgaSEuvhRgvx.jpg', '2025-09-17 01:17:21', '2025-09-17 01:17:21'),
(60, 34, 'field_3', 'kyc_images/26/34/XsWpwa7iGeMJXXFKwP3MUXItwAWXCmhM7MJqbgAL.jpg', '2025-09-17 01:17:21', '2025-09-17 01:17:21'),
(61, 34, 'field_4', 'kyc_images/26/34/1tris35JO03eJkrebYmOTu6ztqb67ZJe9h2Wrpt2.jpg', '2025-09-17 01:17:21', '2025-09-17 01:17:21'),
(62, 34, 'field_5', 'kyc_images/26/34/oT2ipgz379VQN4scCev5HZc7AlA1r6ZRQMR8oCHb.jpg', '2025-09-17 01:17:21', '2025-09-17 01:17:21'),
(63, 34, 'field_6', 'kyc_images/26/34/G0gWeUUvo2wsZqh5EqZBXjNKr8EcQ4kwJeMgxDAq.jpg', '2025-09-17 01:17:21', '2025-09-17 01:17:21'),
(64, 35, 'field_1', 'kyc_images/26/35/lCQsWOoaov5NswC241FRAy9Zdzos0JFoAGJ1CbrE.jpg', '2025-09-17 01:19:49', '2025-09-17 01:19:49'),
(65, 35, 'field_2', 'kyc_images/26/35/TseSAriQmNAp3PIPn558acDErUIzxsBMZAjad9jr.jpg', '2025-09-17 01:19:49', '2025-09-17 01:19:49'),
(66, 35, 'field_3', 'kyc_images/26/35/XbIIDr4PbNhd3Dv50SXgxt3rnAl16f6OMnmt03RB.jpg', '2025-09-17 01:19:49', '2025-09-17 01:19:49'),
(67, 35, 'field_4', 'kyc_images/26/35/iepFPQyGk2ZuDhiL9qtpwLJ67aAeAsLMu3F6Adjk.jpg', '2025-09-17 01:19:49', '2025-09-17 01:19:49'),
(68, 35, 'field_5', 'kyc_images/26/35/slEVwzwpvrbzi6Xgz59e7khUtIFMaK0mpyEdw3wL.jpg', '2025-09-17 01:19:50', '2025-09-17 01:19:50'),
(69, 35, 'field_6', 'kyc_images/26/35/TjYVgeByI00Nz9DrpGD2yalS7aoO82JOUS67IYma.jpg', '2025-09-17 01:19:50', '2025-09-17 01:19:50'),
(70, 36, 'field_1', 'kyc_images/4/36/XA4mzvbEuY1FPJyTQj1Rv3PlfaNuaAcPNlX0ImsD.jpg', '2025-10-02 10:07:09', '2025-10-02 10:07:09'),
(71, 37, 'field_1', 'kyc_images/26/37/9FBATirSWiAWX1hiz2CxCRNxvyeHp82bRyAKTnA6.jpg', '2025-10-02 10:41:07', '2025-10-02 10:41:07'),
(72, 37, 'field_2', 'kyc_images/26/37/7SFHxD3GBgjIfpFt5WSoIn2VMKmvRXCTpWv7lrOY.jpg', '2025-10-02 10:41:07', '2025-10-02 10:41:07'),
(73, 37, 'field_3', 'kyc_images/26/37/T9GmKzB4NAfso0xKK1VGycyGz0aP7QCVmlWpvUay.jpg', '2025-10-02 10:41:07', '2025-10-02 10:41:07'),
(74, 37, 'field_4', 'kyc_images/26/37/BXi1BEmsAuGe0vZsX7ibM5sCKGZdiojUwnqPy72d.jpg', '2025-10-02 10:41:07', '2025-10-02 10:41:07'),
(75, 37, 'field_5', 'kyc_images/26/37/DKgeSIh1RPZXn7KuP4YP52DCDmd7b9eHAjgslX1F.jpg', '2025-10-02 10:41:07', '2025-10-02 10:41:07'),
(76, 37, 'field_6', 'kyc_images/26/37/xesumCgPAAg8SXXW02tl8pikEfaQswiOL2OhZs4r.jpg', '2025-10-02 10:41:07', '2025-10-02 10:41:07'),
(77, 38, 'field_1', 'kyc_images/26/38/nCGgV8Dw7tUtt71no14EVsxgEX6lA4jfUMVVAg0W.png', '2025-10-02 12:27:18', '2025-10-02 12:27:18'),
(78, 38, 'field_2', 'kyc_images/26/38/WmLCUBtztwYijYwcClnkjjOHiZy0UvHuOD1J94i2.jpg', '2025-10-02 12:27:18', '2025-10-02 12:27:18'),
(79, 38, 'field_3', 'kyc_images/26/38/Z5bLfntLp6DAPuuq9h3Siu9yVBnDGViGnMfpDHJS.jpg', '2025-10-02 12:27:18', '2025-10-02 12:27:18'),
(80, 38, 'field_4', 'kyc_images/26/38/7bJXUPaZUN2f9G3f98bidJyvSfAZCHEsYVBA3KJb.jpg', '2025-10-02 12:27:18', '2025-10-02 12:27:18'),
(81, 38, 'field_5', 'kyc_images/26/38/UnDGS9YLobCpGbmImRGr8OEGaM8jdnFQLxEtnfT5.png', '2025-10-02 12:27:18', '2025-10-02 12:27:18'),
(82, 38, 'field_6', 'kyc_images/26/38/dXNscWRR6eUJZ3rAyKpc6HIBCYxaXwdOOOkHaMF8.jpg', '2025-10-02 12:27:18', '2025-10-02 12:27:18'),
(83, 39, 'field_1', 'kyc_images/26/39/TMp5UQG1ACva0KpjIPv7E6KdRfhh2Ey27lr9Y8mi.jpg', '2025-10-02 14:42:36', '2025-10-02 14:42:36'),
(84, 39, 'field_2', 'kyc_images/26/39/JcMIqa5dhC1CGi8PLMOfsnyLoxYAEuh5gVMpQZLC.jpg', '2025-10-02 14:42:36', '2025-10-02 14:42:36'),
(85, 39, 'field_3', 'kyc_images/26/39/pmLLeNbqF02ajpJORgD1k9VlcnnVd5DQ1tTLxIFW.jpg', '2025-10-02 14:42:36', '2025-10-02 14:42:36'),
(86, 39, 'field_4', 'kyc_images/26/39/e7TA5wW3apMccBVpsG3cYZdMMOrZDTbwiEnUradX.png', '2025-10-02 14:42:36', '2025-10-02 14:42:36'),
(87, 39, 'field_5', 'kyc_images/26/39/6SrjOjfXPfEceyKdAAuSwzS6id2R38y6G3reHxe9.png', '2025-10-02 14:42:36', '2025-10-02 14:42:36'),
(88, 39, 'field_6', 'kyc_images/26/39/S6ARHIUjpgGTRguo3LfoDW4m7ohbW9E9HlvnLfIf.jpg', '2025-10-02 14:42:36', '2025-10-02 14:42:36'),
(89, 40, 'field_1', 'kyc_images/24/40/OXCw2emkG3eHeY16cWPT1PZevWlTsUfC61a6wSuH.jpg', '2025-10-02 14:44:02', '2025-10-02 14:44:02'),
(90, 40, 'field_2', 'kyc_images/24/40/oqD8WllFTTDoz3E5wNPdJg7EIMZeLk7Eoii33ANF.jpg', '2025-10-02 14:44:02', '2025-10-02 14:44:02'),
(91, 41, 'field_1', 'kyc_images/24/41/3t0UWwqM1aRVfEBbP42uUiMqVMom7irjAGSzWTaY.jpg', '2025-10-02 14:44:47', '2025-10-02 14:44:47'),
(92, 41, 'field_2', 'kyc_images/24/41/hv3LkKhJ53eXWCkQEg2R5B7p1FjJ6jemQaElj7wb.png', '2025-10-02 14:44:47', '2025-10-02 14:44:47');

-- --------------------------------------------------------

--
-- Table structure for table `kyc_submissions`
--

CREATE TABLE `kyc_submissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kyc_form_id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kyc_submissions`
--

INSERT INTO `kyc_submissions` (`id`, `kyc_form_id`, `reference`, `created_at`, `updated_at`) VALUES
(3, 3, NULL, '2025-09-03 17:06:20', '2025-09-03 17:06:20'),
(4, 4, 'Atiqu', '2025-09-03 17:10:33', '2025-09-03 17:10:33'),
(5, 4, 'Atiqu', '2025-09-03 17:11:02', '2025-09-03 17:11:02'),
(6, 5, NULL, '2025-09-03 17:25:42', '2025-09-03 17:25:42'),
(7, 6, 'aTTIQUMASTER', '2025-09-03 17:32:49', '2025-09-03 17:32:49'),
(8, 6, NULL, '2025-09-03 19:53:51', '2025-09-03 19:53:51'),
(9, 7, NULL, '2025-09-03 20:02:52', '2025-09-03 20:02:52'),
(10, 8, NULL, '2025-09-03 20:14:57', '2025-09-03 20:14:57'),
(11, 9, NULL, '2025-09-03 20:48:39', '2025-09-03 20:48:39'),
(12, 10, NULL, '2025-09-03 22:02:28', '2025-09-03 22:02:28'),
(14, 6, NULL, '2025-09-04 09:27:39', '2025-09-04 09:27:39'),
(19, 16, NULL, '2025-09-04 11:15:00', '2025-09-04 11:15:00'),
(23, 16, NULL, '2025-09-04 12:43:41', '2025-09-04 12:43:41'),
(24, 10, NULL, '2025-09-04 12:47:07', '2025-09-04 12:47:07'),
(25, 17, NULL, '2025-09-04 12:50:08', '2025-09-04 12:50:08'),
(26, 18, NULL, '2025-09-04 17:39:19', '2025-09-04 17:39:19'),
(27, 23, NULL, '2025-09-17 00:24:45', '2025-09-17 00:24:45'),
(28, 24, NULL, '2025-09-17 00:44:43', '2025-09-17 00:44:43'),
(29, 25, NULL, '2025-09-17 00:48:46', '2025-09-17 00:48:46'),
(30, 25, NULL, '2025-09-17 01:10:56', '2025-09-17 01:10:56'),
(31, 25, NULL, '2025-09-17 01:11:54', '2025-09-17 01:11:54'),
(32, 25, NULL, '2025-09-17 01:13:20', '2025-09-17 01:13:20'),
(33, 25, NULL, '2025-09-17 01:14:24', '2025-09-17 01:14:24'),
(34, 26, NULL, '2025-09-17 01:17:21', '2025-09-17 01:17:21'),
(35, 26, NULL, '2025-09-17 01:19:49', '2025-09-17 01:19:49'),
(36, 4, NULL, '2025-10-02 10:07:09', '2025-10-02 10:07:09'),
(37, 26, NULL, '2025-10-02 10:41:07', '2025-10-02 10:41:07'),
(38, 26, NULL, '2025-10-02 12:27:18', '2025-10-02 12:27:18'),
(39, 26, NULL, '2025-10-02 14:42:36', '2025-10-02 14:42:36'),
(40, 24, NULL, '2025-10-02 14:44:02', '2025-10-02 14:44:02'),
(41, 24, NULL, '2025-10-02 14:44:47', '2025-10-02 14:44:47');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '0001_01_01_000003_add_is_admin_to_users_table', 2),
(5, '0001_01_01_000004_create_kyc_forms_table', 2),
(6, '0001_01_01_000005_create_kyc_submissions_table', 2),
(7, '0001_01_01_000006_create_kyc_images_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('5FeBCem5Ii4pTNTd1040VPWyCKxlf07x5VnqRFPI', NULL, '119.160.114.229', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlk4VjMzOVowa1ZtT0ZIb2h6ZDdKWU1ONlE3RFlXcWFncjBLU094eSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzk6Imh0dHBzOi8vZXJheG9uZGVtby54eXova3ljLXN5c3RlbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1759604531),
('JOna3wPOvUP9eZejireoR5Z7LVQSKtlZYCAOeaWe', NULL, '59.103.201.50', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemJMcXVBQnNvVTFMbGFvZXMwRzJ6TFpQOXZWbUNhRVRPcUZaY2NFMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzk6Imh0dHBzOi8vZXJheG9uZGVtby54eXova3ljLXN5c3RlbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1759604525),
('KHsQR0t8VUZcwyjGlCOxl3oSvXZgFjAp0LlvxB0g', NULL, '119.153.111.196', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUm92Sm5oeEZNb0daTFF0YU1FTmZhcEZZVVd2MFVmeXBqMGxWVkxjOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHBzOi8vZXJheG9uZGVtby54eXova3ljLXN5c3RlbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1759604523);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT 0,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `is_admin`, `remember_token`, `created_at`, `updated_at`) VALUES
(3, 'Attiq ur rehman', 'eraxonattiq333@gmail.com', NULL, '$2y$12$cjzWjjz6qPZNzMF5CqKWPOf9JcejozkY.fA4eStB9//TEztPqzMW.', 1, NULL, '2025-09-03 16:00:26', '2025-09-03 16:00:26'),
(4, 'new user', 'attiqurrehman1024@gmail.com', NULL, '$2y$12$oU1FHy6R2AeS/iSNJmsSZOL1d6bAZX10Qmola1lHQqkK3NbzVr6m2', 1, NULL, '2025-09-03 22:04:08', '2025-09-03 22:04:08'),
(5, 'Hammad Ashfaq', 'devopslogics@gmail.com', NULL, '$2y$12$r85RNIM7Ot3ggJmHPosreOqaetNC9jqyeHOxX7V7yAvLNH28Ai1vm', 1, NULL, '2025-09-03 22:09:53', '2025-09-03 22:09:53'),
(6, 'Attiq ur Rehman', 'devopslogicsd@gmail.com', NULL, '$2y$12$G39V1sh3DCNPGMHGNCQDDuCJUUkSvufatH9rxvYEev/oZabNFDReS', 1, NULL, '2025-09-03 22:12:56', '2025-09-03 22:12:56'),
(7, 'Shoaib', 'tshoaib10@gmail.com', NULL, '$2y$12$.6nbZjBspZowwSlPh7nMjOn0Z2uG3.FnpQDzg9ClBHvu.shYIIqAG', 1, 'zj7AXylZUaNcL359BXgjCWg1dxbrlfASIZraV0eY7LPIUqQ2gCs73lVKGp4N', '2025-09-04 17:37:16', '2025-09-04 17:37:16'),
(8, 'Tim', 'tim@s0cialhub.33mail.com', NULL, '$2y$12$q8wWSyuXOulrgitSRXFEWe2bfl6Y9LdQifCkt9tpgLLJLc8jPM2dG', 1, NULL, '2025-09-06 02:38:23', '2025-09-06 02:38:23'),
(9, 'Jewsee', 'jewseejackson@outlook.com', NULL, '$2y$12$lsZeS/2cglVg//0zYK/k/edEDKx6zzM.W.ZNK1EgPDbSqHfT49Myq', 1, NULL, '2025-09-16 22:14:21', '2025-09-16 22:14:21'),
(10, 'Marine', 'marine@s0cialhub.33mail.com', NULL, '$2y$12$Iszh4Si15S0LVTDLY0wOVeBsZYzSp45cluzY46GK0sk4gfF/rSCr.', 1, NULL, '2025-09-17 00:13:25', '2025-09-17 00:13:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kyc_forms`
--
ALTER TABLE `kyc_forms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kyc_forms_slug_unique` (`slug`),
  ADD KEY `kyc_forms_user_id_foreign` (`user_id`);

--
-- Indexes for table `kyc_images`
--
ALTER TABLE `kyc_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kyc_images_kyc_submission_id_foreign` (`kyc_submission_id`);

--
-- Indexes for table `kyc_submissions`
--
ALTER TABLE `kyc_submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kyc_submissions_kyc_form_id_foreign` (`kyc_form_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kyc_forms`
--
ALTER TABLE `kyc_forms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `kyc_images`
--
ALTER TABLE `kyc_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT for table `kyc_submissions`
--
ALTER TABLE `kyc_submissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `kyc_forms`
--
ALTER TABLE `kyc_forms`
  ADD CONSTRAINT `kyc_forms_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `kyc_images`
--
ALTER TABLE `kyc_images`
  ADD CONSTRAINT `kyc_images_kyc_submission_id_foreign` FOREIGN KEY (`kyc_submission_id`) REFERENCES `kyc_submissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `kyc_submissions`
--
ALTER TABLE `kyc_submissions`
  ADD CONSTRAINT `kyc_submissions_kyc_form_id_foreign` FOREIGN KEY (`kyc_form_id`) REFERENCES `kyc_forms` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
