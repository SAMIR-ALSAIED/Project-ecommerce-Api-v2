-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 14, 2025 at 12:10 AM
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
-- Database: `apishop`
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
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`options`)),
  `item_id` varchar(255) NOT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `name`, `price`, `quantity`, `options`, `item_id`, `session_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'pheaney', 1848.00, 1, '[]', '1', 'Mzm9NqjoVexPqVFcxsuC27XN67a052ljPziqGVQP', 1, '2025-09-13 07:53:48', '2025-09-13 07:53:48'),
(2, 'darrick83', 1470.00, 1, '[]', '2', 'b3TBWblRJf36rYQvrvLYz87peCmD7oq3bsMeYpjz', 1, '2025-09-13 07:53:55', '2025-09-13 07:53:55');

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
(4, '2025_09_06_000200_create_personal_access_tokens_table', 1),
(5, '2025_09_06_002120_create_products_table', 1),
(6, '2025_09_08_234902_create_phones_table', 1),
(7, 'create_cart_items_table', 1);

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
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 12, 'Test-token', 'a8f4796aa4599abc849e2a7e6a59be12ffe5b986f46f8941f08e09d9ad68ca25', '[\"*\"]', NULL, NULL, '2025-09-13 07:52:14', '2025-09-13 07:52:14'),
(2, 'App\\Models\\User', 1, 'Test-token', '320c5e7e5c530da1b75051e887a50345cf86be8de0ab6664338eae60bf40c820', '[\"*\"]', '2025-09-13 08:06:36', NULL, '2025-09-13 07:53:34', '2025-09-13 08:06:36');

-- --------------------------------------------------------

--
-- Table structure for table `phones`
--

CREATE TABLE `phones` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `number` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phones`
--

INSERT INTO `phones` (`id`, `user_id`, `number`, `created_at`, `updated_at`) VALUES
(1, 2, '+13152144641', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(2, 2, '+13165067478', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(3, 2, '1-760-853-9512', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(4, 2, '346-365-3829', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(5, 2, '1-412-949-8680', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(6, 3, '914-316-7781', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(7, 3, '+1 (442) 738-5632', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(8, 3, '571-362-7083', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(9, 3, '678.346.7398', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(10, 3, '(601) 627-9105', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(11, 4, '+1 (989) 741-4234', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(12, 4, '458.242.4317', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(13, 4, '941-248-8768', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(14, 4, '+1-878-558-1033', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(15, 4, '+18704801863', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(16, 5, '(319) 547-7807', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(17, 5, '+13802857197', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(18, 5, '(435) 250-6082', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(19, 5, '361-924-7742', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(20, 5, '+1 (207) 321-3216', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(21, 6, '317-507-6667', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(22, 6, '816-864-2738', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(23, 6, '+17326155491', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(24, 6, '385-592-8586', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(25, 6, '+18125489125', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(26, 7, '(772) 714-1810', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(27, 7, '919.371.6407', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(28, 7, '+16677664388', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(29, 7, '+1 (901) 609-0105', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(30, 7, '814-400-4665', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(31, 8, '+17638513473', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(32, 8, '+1 (469) 841-8937', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(33, 8, '(838) 627-5542', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(34, 8, '920.724.7172', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(35, 8, '+1.915.510.7245', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(36, 9, '(848) 614-6326', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(37, 9, '1-540-523-1646', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(38, 9, '469.966.0670', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(39, 9, '1-646-436-2642', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(40, 9, '1-346-503-0813', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(41, 10, '424-701-4010', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(42, 10, '+1 (571) 210-3243', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(43, 10, '+1 (859) 350-4279', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(44, 10, '940-287-9346', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(45, 10, '+1-928-474-7048', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(46, 11, '1-260-557-7550', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(47, 11, '(954) 647-8554', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(48, 11, '+1.409.323.8582', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(49, 11, '1-423-716-4388', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(50, 11, '(425) 932-4990', '2025-09-13 07:51:57', '2025-09-13 07:51:57');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` double NOT NULL,
  `image` varchar(255) NOT NULL,
  `desc` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `image`, `desc`, `created_at`, `updated_at`) VALUES
(1, 'pheaney', 1848, 'https://via.placeholder.com/640x480.png/009977?text=ut', 'Magnam culpa ab officia quidem dicta velit aspernatur. Dolorum et accusamus qui quasi iure qui modi ex. Fugit eum id amet voluptatibus doloremque qui.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(2, 'darrick83', 1470, 'https://via.placeholder.com/640x480.png/003322?text=est', 'Dolor officiis corporis tenetur aliquid consequatur qui. Voluptatem voluptates omnis amet voluptas in sint aliquid voluptas. Ut qui atque et soluta. Mollitia et fuga repudiandae perferendis repudiandae.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(3, 'isobel05', 1090, 'https://via.placeholder.com/640x480.png/00bb55?text=est', 'Tenetur et ratione eveniet necessitatibus voluptatem. Minus nemo voluptatem similique qui non debitis. Atque possimus aut dolor molestiae excepturi dicta.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(4, 'ycrist', 1974, 'https://via.placeholder.com/640x480.png/00ee00?text=rerum', 'Itaque voluptas aut commodi. Quia porro totam aut vero architecto. Vitae dicta aut quis cupiditate ut suscipit.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(5, 'judson.mann', 1854, 'https://via.placeholder.com/640x480.png/000066?text=pariatur', 'Dolor officia sint quis esse vitae accusamus ut saepe. Autem nulla eum natus ab. Et quia alias sed accusantium iste et.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(6, 'schmitt.graham', 562, 'https://via.placeholder.com/640x480.png/003322?text=veritatis', 'Ea aut enim quae. Et labore blanditiis et est. Optio sed laborum aperiam quas illum.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(7, 'torphy.willow', 1650, 'https://via.placeholder.com/640x480.png/0055aa?text=et', 'Iure dolores voluptas officia soluta. Aut quo mollitia dolores voluptas ut eos id commodi. Dicta quia modi maxime quia veritatis.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(8, 'johan34', 533, 'https://via.placeholder.com/640x480.png/0033ee?text=nesciunt', 'Aut debitis harum voluptatem ut assumenda. Voluptate hic quaerat expedita odit explicabo id. Qui qui facere eaque molestiae animi voluptas magni. Expedita minus recusandae magnam.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(9, 'pdamore', 563, 'https://via.placeholder.com/640x480.png/003333?text=tempore', 'Neque provident alias possimus voluptate illo sed. Aut veniam maiores quas. Quis mollitia beatae pariatur vero qui. Accusantium ut aspernatur consequatur perspiciatis.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(10, 'margarett.lindgren', 516, 'https://via.placeholder.com/640x480.png/009911?text=vel', 'Commodi eaque voluptatem voluptate veniam soluta molestias ut. Excepturi qui quam rerum debitis. Vitae dolor mollitia vero ut corporis laudantium.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(11, 'cremin.aleen', 603, 'https://via.placeholder.com/640x480.png/003355?text=eos', 'Et hic et eligendi quia natus. Dolores rerum eos quia fugit quaerat cupiditate distinctio. Libero quia dolorem quia voluptate.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(12, 'ckoepp', 523, 'https://via.placeholder.com/640x480.png/00aadd?text=architecto', 'Omnis velit qui totam ex vitae et tenetur reiciendis. Porro doloribus molestiae animi. Nostrum amet accusamus eaque debitis cum.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(13, 'icie45', 552, 'https://via.placeholder.com/640x480.png/003388?text=eos', 'Ratione corporis mollitia quia optio et ea cum. Mollitia earum quam nam. Accusamus rerum fugit nobis architecto ut.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(14, 'eulalia.spinka', 1631, 'https://via.placeholder.com/640x480.png/00ffff?text=et', 'Nihil distinctio voluptatem voluptates qui asperiores excepturi nihil. Ab occaecati voluptas vel et sed et eius. Ut cum et facere.', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(15, 'wschulist', 786, 'https://via.placeholder.com/640x480.png/000044?text=non', 'Rerum in eius repudiandae quasi. Magnam aliquam magnam ducimus id modi soluta laborum. Id quidem et quos est ab omnis. Recusandae quam voluptate et aut dolor et.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(16, 'shyann.lesch', 781, 'https://via.placeholder.com/640x480.png/008899?text=voluptatibus', 'Ut dolor earum atque laborum possimus. Voluptatem laboriosam quam pariatur odio nesciunt. Recusandae voluptas hic numquam ipsa. Non aut voluptate deserunt dolorem et quidem id. Quam sunt id quae ad.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(17, 'xander46', 1547, 'https://via.placeholder.com/640x480.png/009955?text=ratione', 'Maxime et vel possimus vitae eaque officia nobis. Sapiente vel maiores temporibus reiciendis non. Eaque modi sit qui modi cum fugiat eveniet quisquam. Voluptatem ut consequatur dolorum aliquid et perspiciatis.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(18, 'trantow.forrest', 1048, 'https://via.placeholder.com/640x480.png/00cc77?text=neque', 'Nostrum voluptatem quisquam voluptate incidunt voluptas qui. Enim autem aliquam nulla quae. Omnis consequatur mollitia aliquid voluptas expedita.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(19, 'tquigley', 1026, 'https://via.placeholder.com/640x480.png/009911?text=non', 'Veritatis molestias nobis enim doloribus. Eos accusamus dolores quia ea aut doloribus necessitatibus. Quo nam minus et eveniet natus. Et voluptas natus ipsa sequi quod voluptas blanditiis sapiente.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(20, 'macie.wiza', 750, 'https://via.placeholder.com/640x480.png/00ddaa?text=est', 'In quia quis nihil illum quos et commodi. Placeat nesciunt voluptatibus aspernatur consequatur illo autem. Maxime quisquam esse dignissimos et enim velit mollitia voluptatem.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(21, 'benjamin69', 1294, 'https://via.placeholder.com/640x480.png/00bbff?text=libero', 'Qui quia omnis at blanditiis ut. Soluta assumenda vel molestiae. Odio excepturi eum voluptatum eaque.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(22, 'june83', 584, 'https://via.placeholder.com/640x480.png/00dd55?text=nobis', 'Eligendi qui sequi pariatur. Qui quis cum consequatur et aliquam. Dolores ullam ipsam quia velit quam non.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(23, 'chyna.turcotte', 1753, 'https://via.placeholder.com/640x480.png/007777?text=delectus', 'Sint nostrum omnis adipisci repudiandae. Id rerum voluptatum illo in est quia eos. Magnam consequatur quia cumque dolorum quibusdam possimus ea. Facilis sint repellendus quo adipisci quasi.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(24, 'deja.considine', 1244, 'https://via.placeholder.com/640x480.png/0000ff?text=aspernatur', 'Qui sapiente id quidem ut magni. Animi qui nulla voluptatem vel nisi molestias enim. Sit dignissimos iusto atque et et quam.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(25, 'xkoss', 1755, 'https://via.placeholder.com/640x480.png/00ee44?text=et', 'Neque alias molestias ea cum culpa repudiandae. Voluptas ut laboriosam ducimus magnam necessitatibus alias fuga. Aliquam recusandae in illum quae odio vitae corporis et. Tempore deleniti et iusto libero amet commodi.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(26, 'schaden.judge', 929, 'https://via.placeholder.com/640x480.png/0099bb?text=dolor', 'Voluptatem exercitationem aut accusamus tempora harum quia non quisquam. Dolores culpa quis quam maxime possimus sunt praesentium. Et nihil expedita quia nobis. Sit dolorum itaque ipsa.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(27, 'gusikowski.tiana', 1246, 'https://via.placeholder.com/640x480.png/002233?text=ipsam', 'Adipisci possimus ut labore aperiam deleniti maxime. Temporibus quia illum inventore aut eligendi atque accusantium nobis. Illum sapiente autem tempora non ad ex. Tempora nesciunt voluptatem quod autem aut sunt.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(28, 'haven.beatty', 1881, 'https://via.placeholder.com/640x480.png/000066?text=nulla', 'Et esse quod quis. Sit molestias alias aut reiciendis et. Ratione nisi aut repellat est quia. Eaque eos officia ipsum in.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(29, 'katlynn.schuppe', 1319, 'https://via.placeholder.com/640x480.png/00dd22?text=iusto', 'Ut iusto cupiditate delectus blanditiis perspiciatis id. Quidem cum cumque sit velit. Harum nihil adipisci aperiam quisquam voluptate et. Alias et repellat pariatur provident.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(30, 'dach.karley', 666, 'https://via.placeholder.com/640x480.png/000099?text=qui', 'Placeat est veritatis et harum consequatur. Est quas eos magni dolores enim dolore sunt. At id modi eum voluptas voluptate et ut. Rerum tempora molestias debitis natus at.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(31, 'dietrich.gabe', 1400, 'https://via.placeholder.com/640x480.png/0044aa?text=consequatur', 'Beatae dolor quibusdam aliquid enim. Architecto vero esse doloremque distinctio est. Quis sunt asperiores velit quis voluptas illo. Quaerat eos eum accusantium incidunt expedita dicta eos sed.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(32, 'zrodriguez', 1777, 'https://via.placeholder.com/640x480.png/0044bb?text=pariatur', 'Maiores reiciendis optio nostrum atque. Quo necessitatibus excepturi iste dolore sed autem. Exercitationem earum aut exercitationem fuga sint rerum ipsa. Dolore eos aut vel consequatur aspernatur voluptate.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(33, 'tbuckridge', 1120, 'https://via.placeholder.com/640x480.png/008800?text=autem', 'Aliquam qui atque ut similique eaque voluptatem autem. Excepturi ducimus numquam voluptatem consequatur voluptatum officiis. Quasi reprehenderit nesciunt quaerat nobis quis tempora. Aliquid expedita voluptates et dolorum commodi.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(34, 'pbashirian', 902, 'https://via.placeholder.com/640x480.png/0088aa?text=veritatis', 'Exercitationem a ducimus eveniet. Et iste quae impedit eos reiciendis minima vel deserunt. Laboriosam beatae unde reprehenderit magnam ullam. Quia nisi nesciunt omnis qui quisquam.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(35, 'hodkiewicz.junius', 1455, 'https://via.placeholder.com/640x480.png/0055dd?text=aut', 'Et enim et in odio architecto. Nostrum et magni qui doloremque inventore. Commodi nulla omnis consequatur quisquam voluptates nam. Labore aliquam sit dicta voluptatum voluptatem.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(36, 'goodwin.kyleigh', 1214, 'https://via.placeholder.com/640x480.png/009944?text=rerum', 'Autem suscipit dolor tempore reprehenderit. Ab quo quis dicta sequi asperiores est. Blanditiis modi molestias aperiam laborum ipsam quo velit. Quia dignissimos facere aut aut molestias ea.', '2025-09-13 07:51:58', '2025-09-13 07:51:58'),
(37, 'ejast', 1484, 'https://via.placeholder.com/640x480.png/003333?text=asperiores', 'Et et architecto natus quaerat iusto aut. Est reprehenderit consequatur et distinctio veritatis dignissimos. Praesentium officiis atque perferendis aut asperiores asperiores.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(38, 'graham.kiel', 1870, 'https://via.placeholder.com/640x480.png/00cc11?text=non', 'Error dolores aperiam fuga natus nemo numquam a. Harum ipsa numquam iure. Et voluptatum id ut eum dolor quod. Doloremque soluta consequuntur alias autem velit.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(39, 'lafayette31', 1699, 'https://via.placeholder.com/640x480.png/0022ee?text=laboriosam', 'Deleniti eaque nisi accusamus dolores ab. Soluta voluptatem quam sit labore. Temporibus omnis perspiciatis sint corporis mollitia. At cupiditate totam doloribus placeat.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(40, 'citlalli.champlin', 500, 'https://via.placeholder.com/640x480.png/005533?text=doloribus', 'Qui rerum rerum quod eum in quas ut. Molestiae qui quae saepe provident et.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(41, 'virginia.tremblay', 1311, 'https://via.placeholder.com/640x480.png/00ddcc?text=possimus', 'Sunt voluptatibus eum et beatae saepe minus. Earum sed laboriosam nam atque minima. Eos sed consequatur esse quidem iure quae enim. Perferendis perferendis quos sit fugit dolorem.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(42, 'sspinka', 1969, 'https://via.placeholder.com/640x480.png/00bb55?text=qui', 'Voluptates ut suscipit soluta laboriosam. Excepturi nihil nihil quis ullam repellendus non cum.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(43, 'quitzon.wyman', 1113, 'https://via.placeholder.com/640x480.png/001133?text=mollitia', 'Quibusdam qui qui placeat magnam ipsam. Qui magni eos ut voluptatibus. Voluptas amet autem accusamus consequatur error exercitationem atque. Voluptatem ad nihil deleniti.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(44, 'hkessler', 1573, 'https://via.placeholder.com/640x480.png/00cc66?text=neque', 'Autem doloribus ipsum omnis illum. Maxime eveniet sit aspernatur at placeat. Beatae tenetur veniam iure.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(45, 'vpredovic', 1686, 'https://via.placeholder.com/640x480.png/003300?text=libero', 'Et et voluptatem at dolor adipisci. Non consequatur voluptas amet tempore amet nihil. Quasi ratione et nobis ea vitae et.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(46, 'remington.gerhold', 842, 'https://via.placeholder.com/640x480.png/003366?text=et', 'Ea quisquam nulla quis consectetur. Illum delectus at minus nostrum incidunt placeat et. Ipsum animi laudantium dolor culpa. Fugiat labore quia et rem. Vitae maiores aperiam quidem aut aliquam maiores.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(47, 'mcglynn.rubie', 1028, 'https://via.placeholder.com/640x480.png/008833?text=ipsam', 'Aut eum modi et doloribus aliquam doloribus repellendus. Sequi ea incidunt et quasi quis non omnis consectetur. Molestiae dolorem mollitia atque iure consectetur cum ducimus. Iure vero incidunt sequi optio voluptatem voluptatem et.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(48, 'klocko.lavinia', 1217, 'https://via.placeholder.com/640x480.png/004455?text=cupiditate', 'Minus iusto voluptates qui fugit sunt quia cumque iste. Cupiditate porro enim tempora labore. Et adipisci atque accusantium soluta quae.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(49, 'kshlerin.ronaldo', 745, 'https://via.placeholder.com/640x480.png/007700?text=voluptas', 'Occaecati impedit odio molestiae tempore suscipit ut. Sit ipsa velit sit quidem non rerum. Facilis dolores vero reprehenderit. Dolor eos rerum soluta nostrum voluptatibus sed et.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(50, 'arianna50', 1453, 'https://via.placeholder.com/640x480.png/00bbdd?text=enim', 'Officia quod laboriosam nostrum numquam. Reprehenderit blanditiis incidunt magni ut accusantium. Ipsam ut sapiente est itaque aliquid ducimus voluptatem. Est et voluptatem ipsum fugit consequatur est numquam. Error repellat earum consequatur quia repellat et.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(51, 'patsy.bernhard', 827, 'https://via.placeholder.com/640x480.png/0011ff?text=numquam', 'Deserunt est natus ea. Vitae sed occaecati non neque autem. Ea similique possimus repellat autem labore asperiores.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(52, 'jrohan', 1210, 'https://via.placeholder.com/640x480.png/0000ff?text=eligendi', 'Tempore consequatur ut deserunt. Molestiae non ut consequatur possimus inventore. Fugiat at rerum autem ea voluptas harum.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(53, 'baumbach.randi', 722, 'https://via.placeholder.com/640x480.png/00ff77?text=voluptas', 'Officiis praesentium libero deleniti labore. Velit reiciendis et sed eum est. Ipsa labore cumque vitae rerum hic. Ratione et aliquam eius dolor.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(54, 'sofia.friesen', 1336, 'https://via.placeholder.com/640x480.png/005500?text=quia', 'Aut ratione commodi sunt ipsum numquam ullam eum culpa. Maxime corrupti ipsa velit non deserunt quia ut consequatur. Ab ipsa dolorem ea.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(55, 'eheaney', 845, 'https://via.placeholder.com/640x480.png/001133?text=nemo', 'Sit voluptatem ad sunt sit enim temporibus dolores. Quasi culpa blanditiis quis sed necessitatibus explicabo in. Molestiae sint voluptatem sit. Laudantium architecto libero omnis.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(56, 'ahmed87', 1292, 'https://via.placeholder.com/640x480.png/009944?text=iure', 'Et et consequuntur sint fugit quod assumenda optio. Laudantium tempora quae possimus ea qui quae. Voluptas et rerum hic et nostrum dolore asperiores.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(57, 'stokes.shemar', 1815, 'https://via.placeholder.com/640x480.png/0055aa?text=voluptatibus', 'Sint molestiae et quasi temporibus ut. Qui voluptas et omnis. Sint ad sint sunt incidunt. Facilis deleniti voluptatem assumenda eius. Voluptate aut quaerat rerum nam aut deleniti ratione.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(58, 'brock82', 1763, 'https://via.placeholder.com/640x480.png/00ddee?text=mollitia', 'Eum quibusdam voluptatem quibusdam reiciendis voluptatum ipsa. Occaecati ea beatae sint veritatis iure molestiae non dolor. Quo vero sunt minus et error sed. Officia quidem repellat in doloremque.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(59, 'imetz', 1306, 'https://via.placeholder.com/640x480.png/009933?text=quia', 'Cum et iure dolor sed voluptas tempora. Et aut beatae exercitationem et veritatis. Alias porro exercitationem soluta quia ab.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(60, 'berge.mia', 1227, 'https://via.placeholder.com/640x480.png/00ffaa?text=debitis', 'Explicabo at laudantium voluptatem quae et minus eum suscipit. Natus qui eius sit expedita ut omnis aut. Repellendus est est dolores.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(61, 'yrunolfsdottir', 1786, 'https://via.placeholder.com/640x480.png/00ee66?text=esse', 'Tenetur harum sequi sunt vel. Id at sed et qui magnam nostrum eius. Eligendi et repellat quia voluptates hic. Fugiat quo doloribus nihil quo est eos.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(62, 'ljohnson', 643, 'https://via.placeholder.com/640x480.png/00ee00?text=asperiores', 'Ab quis sed sunt magni. Dolor omnis nostrum amet autem adipisci quia aut. Laudantium ullam enim aut eum magni.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(63, 'tad96', 1019, 'https://via.placeholder.com/640x480.png/000011?text=molestiae', 'Nemo impedit aut magni. Enim et repudiandae voluptatibus consequuntur ipsa qui voluptatum quis. Nihil adipisci fugiat ex quam. Adipisci illo reiciendis cumque quam et. Qui quo et in quae.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(64, 'fbauch', 1526, 'https://via.placeholder.com/640x480.png/0033cc?text=dicta', 'Quis quia reiciendis debitis incidunt sunt sed aspernatur sit. Enim sed omnis nisi et corporis. Vero sint est iste recusandae.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(65, 'dlebsack', 1384, 'https://via.placeholder.com/640x480.png/00aabb?text=voluptates', 'Voluptatem ullam perferendis aut sit. Nostrum est nihil non quos et modi. Exercitationem culpa impedit consequatur doloribus quia nulla odio. Ex ut repellat molestias expedita laboriosam tempore doloremque.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(66, 'verda.rau', 1051, 'https://via.placeholder.com/640x480.png/002255?text=maiores', 'Quidem ut nobis quae voluptates adipisci aut est voluptatem. Et assumenda nisi dignissimos. Officia aut et et. Autem quos voluptates ducimus qui est. Quia dolore quia dolorem sint fuga fugit distinctio.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(67, 'bradtke.alexander', 1118, 'https://via.placeholder.com/640x480.png/0066ee?text=et', 'Sed neque cum neque hic velit. Similique facere culpa natus pariatur maxime. Corrupti atque provident et aut dolore sequi.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(68, 'conroy.earlene', 1422, 'https://via.placeholder.com/640x480.png/008822?text=perferendis', 'Molestiae modi eum molestiae cumque neque. Porro non sed ut earum quis. Est odio nisi provident aut rerum itaque.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(69, 'powlowski.angelica', 648, 'https://via.placeholder.com/640x480.png/00cccc?text=dolor', 'Sed exercitationem soluta odio eum et at. Perferendis inventore minus enim.', '2025-09-13 07:51:59', '2025-09-13 07:51:59'),
(70, 'russel.willis', 1231, 'https://via.placeholder.com/640x480.png/009988?text=repellat', 'Nisi ad totam veritatis consequatur facilis. Amet est aut velit est. Vel sit soluta rerum non suscipit ut et.', '2025-09-13 07:52:00', '2025-09-13 07:52:00');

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
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Ms. Aurore Rosenbaum PhD', 'hardy.moen@example.com', '2025-09-13 07:51:54', '$2y$12$bHb1l2cErNYvj4qObb11VuQn3jsuIsHdgnFxmVQci79xV6wmPBAdi', 'ManXpEn28a', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(2, 'Angie Ward IV', 'shanahan.mckenzie@example.org', '2025-09-13 07:51:55', '$2y$12$bHb1l2cErNYvj4qObb11VuQn3jsuIsHdgnFxmVQci79xV6wmPBAdi', 'ehecDQ8rnE', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(3, 'Clemmie Glover', 'francesca.rath@example.net', '2025-09-13 07:51:55', '$2y$12$bHb1l2cErNYvj4qObb11VuQn3jsuIsHdgnFxmVQci79xV6wmPBAdi', 'JTANlLpFD6', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(4, 'Prof. Tatyana Friesen I', 'maribel.wiza@example.com', '2025-09-13 07:51:55', '$2y$12$bHb1l2cErNYvj4qObb11VuQn3jsuIsHdgnFxmVQci79xV6wmPBAdi', 'DOpSPYJ10m', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(5, 'Aurelie Rath', 'kaela.dicki@example.org', '2025-09-13 07:51:55', '$2y$12$bHb1l2cErNYvj4qObb11VuQn3jsuIsHdgnFxmVQci79xV6wmPBAdi', 'wyLwNrUuGx', '2025-09-13 07:51:55', '2025-09-13 07:51:55'),
(6, 'Mr. Reuben Gerhold DVM', 'jose05@example.org', '2025-09-13 07:51:55', '$2y$12$bHb1l2cErNYvj4qObb11VuQn3jsuIsHdgnFxmVQci79xV6wmPBAdi', 'h7LFJOh1Kk', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(7, 'Aliya Hettinger', 'bahringer.mohammad@example.net', '2025-09-13 07:51:55', '$2y$12$bHb1l2cErNYvj4qObb11VuQn3jsuIsHdgnFxmVQci79xV6wmPBAdi', 'imqkmgtOpN', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(8, 'Mr. Trenton Reinger', 'herman.robbie@example.net', '2025-09-13 07:51:55', '$2y$12$bHb1l2cErNYvj4qObb11VuQn3jsuIsHdgnFxmVQci79xV6wmPBAdi', 'zlfrrr3pHB', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(9, 'Dr. Rocky Nitzsche', 'connelly.jayme@example.com', '2025-09-13 07:51:55', '$2y$12$bHb1l2cErNYvj4qObb11VuQn3jsuIsHdgnFxmVQci79xV6wmPBAdi', 'dLWKhUaGwf', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(10, 'Prof. Korey Zemlak II', 'kelsie72@example.org', '2025-09-13 07:51:55', '$2y$12$bHb1l2cErNYvj4qObb11VuQn3jsuIsHdgnFxmVQci79xV6wmPBAdi', 'sMtE9iSFrP', '2025-09-13 07:51:56', '2025-09-13 07:51:56'),
(11, 'Prof. Jarred Corkery', 'terry.tyra@example.net', '2025-09-13 07:51:55', '$2y$12$bHb1l2cErNYvj4qObb11VuQn3jsuIsHdgnFxmVQci79xV6wmPBAdi', 'zFP5li02xV', '2025-09-13 07:51:57', '2025-09-13 07:51:57'),
(12, 'ahmed', 'ahmed@gamil.com', NULL, '$2y$12$vJqHmcsmkZExYtY3DJtHgu6YOc.3Ku.zZGeywD5N3j5CVxor6hMMe', NULL, '2025-09-13 07:52:14', '2025-09-13 07:52:14');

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
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_items_session_id_index` (`session_id`),
  ADD KEY `cart_items_user_id_index` (`user_id`);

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
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `phones`
--
ALTER TABLE `phones`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `phones`
--
ALTER TABLE `phones`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
