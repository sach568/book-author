-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 02, 2026 at 02:28 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `book_author_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `authors`
--

CREATE TABLE `authors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `birth_date` date DEFAULT NULL,
  `biography` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `authors`
--

INSERT INTO `authors` (`id`, `name`, `email`, `birth_date`, `biography`, `created_at`, `updated_at`) VALUES
(1, 'sumit', 'sumit@example.com', '2014-03-13', 'sumitdadadada', '2026-02-02 05:00:02', '2026-02-02 05:06:27'),
(2, 'ar', 'ar@example.net', '2011-02-07', 'addsdad', '2026-02-02 05:00:02', '2026-02-02 05:06:56'),
(3, 'ewrw', 'rwer@example.net', '1977-02-20', 'sdgsgdsg', '2026-02-02 05:00:02', '2026-02-02 05:07:41'),
(4, 'gdgd', 'dgdg@example.org', '1981-04-12', 'dgdgdg', '2026-02-02 05:00:02', '2026-02-02 05:08:07'),
(5, 'gfhfg', 'fhh@example.com', '1990-04-12', 'fghfh', '2026-02-02 05:00:02', '2026-02-02 05:08:34'),
(6, 'khjk', 'hjkjhk@example.net', '2022-05-15', 'hjkhjkjh', '2026-02-02 05:00:02', '2026-02-02 05:09:00'),
(7, 'mbmb', 'mbm@example.com', '2023-04-22', 'bmnmbb', '2026-02-02 05:00:02', '2026-02-02 05:09:33'),
(8, 'cb', 'cb@example.com', '1983-04-25', 'cbbbfffffc', '2026-02-02 05:00:02', '2026-02-02 05:10:00'),
(9, 'fhfh', 'fghfg9@example.net', '2016-07-20', 'fhhfh', '2026-02-02 05:00:02', '2026-02-02 05:10:28'),
(11, 'sachin', 'sa@gmail.com', '2026-02-04', 'dasdad', '2026-02-02 05:01:06', '2026-02-02 05:01:06'),
(12, 'dsa', 'd@g.com', '2026-02-02', NULL, '2026-02-02 07:53:36', '2026-02-02 07:53:36');

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `author_id` bigint(20) UNSIGNED NOT NULL,
  `isbn` varchar(255) NOT NULL,
  `published_date` date DEFAULT NULL,
  `price` decimal(8,2) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `title`, `author_id`, `isbn`, `published_date`, `price`, `description`, `created_at`, `updated_at`) VALUES
(1, 'zxczc', 1, '9792812077745', '2006-09-21', '46.77', 'zczzzzzzzzzzzzzzzzzzzzzzzzzdfgdfg', '2026-02-02 05:00:02', '2026-02-02 05:11:46'),
(2, 'vhhvh', 1, '9798652671686', '1982-12-05', '61.54', 'fyyyyyyyyyyyyydydrdtydryr', '2026-02-02 05:00:02', '2026-02-02 05:12:11'),
(3, 'gdgdgdgd', 1, '9799727792619', '2024-08-17', '82.37', 'dgdgdgdgdg', '2026-02-02 05:00:02', '2026-02-02 05:13:32'),
(4, 'jghjgjg', 1, '9790307117396', '1978-07-19', '16.28', 'ghjgjgjgjgjg', '2026-02-02 05:00:02', '2026-02-02 05:14:01'),
(5, 'sdfsf', 2, '9787903598971', '2001-10-28', '21.00', 'sfsfsdgsgd', '2026-02-02 05:00:02', '2026-02-02 05:14:49'),
(6, 'fdfsfsd', 2, '9795599952717', '2021-02-14', '85.22', 'sdfsdfsdf', '2026-02-02 05:00:02', '2026-02-02 05:15:16'),
(7, 'AS', 3, '9791898874217', '1998-03-30', '11.54', 'asdsada', '2026-02-02 05:00:02', '2026-02-02 05:16:24'),
(8, 'cxcx', 3, '9782074495487', '1995-02-22', '8.99', 'xcxcxc', '2026-02-02 05:00:02', '2026-02-02 05:16:50'),
(9, 'aasdsad', 3, '9782188757846', '2014-12-11', '20.96', 'asdadsada', '2026-02-02 05:00:02', '2026-02-02 05:17:15'),
(10, 'Officiis harum eos.', 3, '9787501086870', '1989-07-11', '38.53', 'Quaerat et facilis laudantium suscipit et. Quia dignissimos voluptas autem voluptatem nisi perferendis laudantium. Ipsam perferendis aut laudantium dolorem asperiores rerum.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(11, 'Iure voluptatem autem tempora impedit.', 3, '9781566557641', '1985-04-07', '32.64', 'Dolor ipsam sequi possimus ipsam. Accusantium id vel qui placeat. Ut quasi consequuntur sint. Quia ipsam accusamus ea dolorem voluptas debitis et.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(12, 'Quaerat dolores est itaque quia.', 4, '9787364306191', '2008-11-26', '85.45', 'Voluptatem illum eos molestiae sed autem est. Quia voluptatem omnis ut et sit aut. Voluptatem dolorem aut quae non voluptate omnis. Nisi atque alias corrupti aut eaque minima dolorum.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(13, 'Quisquam possimus est.', 4, '9786565688723', '1996-09-08', '15.57', 'Consequatur exercitationem et non perferendis. Qui provident optio aut praesentium. Ut omnis commodi perferendis quis quia. Consectetur aut sint aliquam ipsa.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(14, 'Alias sit deserunt.', 4, '9784323853512', '2022-02-15', '13.75', 'Corporis et totam laborum officia esse. Neque quam odit commodi voluptatem. Impedit et quibusdam nihil ab ut quia. Eos excepturi consectetur qui aliquam beatae omnis.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(15, 'Soluta voluptatem quia qui.', 4, '9784592531821', '2007-05-02', '16.78', 'Eligendi rem ut sint eveniet quod sint perferendis. Quia rerum occaecati et consequatur. Consequuntur voluptatem ipsam facilis hic maiores enim optio quasi. Ipsa voluptas fuga blanditiis dolore sit.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(16, 'Et eum impedit porro.', 5, '9794232095040', '2010-09-25', '83.11', 'Exercitationem cumque et harum repellendus. Consectetur quis nesciunt in minima eaque porro dolores. Similique sit sit aut iste incidunt cumque quae. Eos consequuntur illo minima consequuntur incidunt tempora autem.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(17, 'Occaecati est maxime tenetur.', 5, '9787545855142', '2002-05-22', '96.28', 'Animi ea praesentium et debitis est. Eos nulla impedit enim ut quod iusto distinctio. Non placeat voluptates ea qui sequi expedita perspiciatis. Repellendus qui dignissimos beatae.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(18, 'Laborum qui blanditiis.', 5, '9790864885011', '1977-06-09', '50.18', 'Eos et aut ad rerum. Itaque sint at laudantium consequatur. Facilis error doloribus in odio et.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(19, 'Provident magnam aperiam.', 6, '9797655845582', '1988-08-06', '94.06', 'Culpa nostrum aut dolores quo autem illo. Hic id dolorum ipsam voluptatibus sed aut odio placeat.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(20, 'Quae ipsa aut voluptas.', 6, '9785784759481', '1970-02-14', '72.07', 'Qui dolor neque optio voluptas voluptatem odit. Quia quo ipsum nulla maiores voluptatem. Vel occaecati omnis nemo rerum eaque corrupti aperiam.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(21, 'Aperiam fuga mollitia.', 7, '9788809250277', '1988-09-18', '17.32', 'Quia totam culpa sunt qui. Suscipit quibusdam optio numquam doloremque nisi aut officia. Iste magni sed nemo rerum modi nemo. Ut neque dicta eos.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(22, 'A magnam minus.', 7, '9783431656084', '2007-12-08', '99.93', 'Perferendis quaerat aut aut at corporis neque fugit. Velit id aperiam laboriosam quo unde et. Et cupiditate nam illo nam at.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(23, 'Officia impedit doloribus aliquam.', 8, '9788612143933', '1985-06-28', '38.99', 'Atque quam et sint enim ut quaerat. Error iste officia enim placeat voluptas et. Ut ipsum vitae et qui.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(24, 'Architecto omnis assumenda aut.', 8, '9796155492821', '1989-04-09', '68.32', 'Animi ratione est laudantium et velit iste. Recusandae aspernatur corrupti dolores molestiae. Id omnis id distinctio ab qui. Et ut fugiat ut.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(25, 'Omnis eos voluptatum.', 8, '9789545566073', '1996-08-21', '57.17', 'Et aut voluptatem quis illo laboriosam unde. Et pariatur iure ea ipsum expedita. Maxime modi sit earum sit optio. Aut sed omnis et quos.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(26, 'Doloribus quaerat.', 8, '9789470411714', '1982-02-21', '27.18', 'Similique delectus sint similique ut quibusdam eius. Magnam sed pariatur et ea sint. Facilis et nihil corporis eos.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(27, 'Distinctio distinctio explicabo.', 8, '9781519560636', '1982-10-19', '64.25', 'Error non labore voluptatem iste id delectus. Aut doloremque perspiciatis omnis nulla voluptas sint.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(28, 'Porro quisquam dolore a.', 9, '9781804772263', '1973-02-25', '47.82', 'Deserunt eveniet repudiandae vel harum. Animi aut mollitia provident recusandae. Maiores magni et voluptatem qui quia ratione.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(29, 'Deserunt officia dolor est.', 9, '9785815025417', '2002-03-05', '32.85', 'Nulla sit deserunt impedit velit nihil est. Quisquam aliquid eveniet debitis repellendus. Pariatur sequi eligendi ipsam.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(30, 'Perferendis sint.', 9, '9784556026479', '1999-05-17', '24.34', 'Ut eaque itaque omnis voluptas voluptate qui. Quia voluptates et nesciunt laudantium. Libero perferendis quasi explicabo saepe.', '2026-02-02 05:00:02', '2026-02-02 05:00:02'),
(35, 'sa', 11, '121', '2026-02-03', '121.00', 'ddd', '2026-02-02 05:02:04', '2026-02-02 05:02:04');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(4, '2026_02_02_101337_create_authors_table', 1),
(5, '2026_02_02_101408_create_books_table', 1);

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
('9YshIgyzvaW743f7TBMd7ZgV0mZXWZd14NyXHmgV', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVUhlcUtjZTZsVkVtYnhJa0VlVWFVNmtLRFN2NTI4OTBLamVmanpGTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hdXRob3JzIjtzOjU6InJvdXRlIjtzOjEzOiJhdXRob3JzLmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770038638);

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
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `authors_email_unique` (`email`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `books_isbn_unique` (`isbn`),
  ADD KEY `books_author_id_foreign` (`author_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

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
-- AUTO_INCREMENT for table `authors`
--
ALTER TABLE `authors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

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
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `books_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `authors` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
