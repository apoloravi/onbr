-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: iptv_iptv-onbr:3306
-- Tempo de geração: 26/12/2025 às 14:33
-- Versão do servidor: 9.5.0
-- Versão do PHP: 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `iptv`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `activation_codes`
--

CREATE TABLE `activation_codes` (
  `id` varchar(36) NOT NULL,
  `code` varchar(50) NOT NULL,
  `xtream_server_id` varchar(36) NOT NULL,
  `status` enum('active','inactive','expired','blocked') DEFAULT 'active',
  `max_devices` int NOT NULL DEFAULT '2',
  `expiration_date` datetime DEFAULT NULL,
  `notes` text,
  `created_by_id` varchar(36) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `admin_users`
--

CREATE TABLE `admin_users` (
  `id` varchar(36) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `role` enum('admin','operator') NOT NULL DEFAULT 'operator',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `last_login` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `admin_users`
--

INSERT INTO `admin_users` (`id`, `email`, `password_hash`, `full_name`, `role`, `status`, `last_login`, `created_at`, `updated_at`) VALUES
('32a0f705-dd10-11f0-bcd4-02420a000102', 'luizducho23@gmail.com', '$2a$10$8WwHa08Fr5EG8sJhpRcMwea8eH6pFQL8yf29UXZqKFp0bkDAb8JKC', 'Luiz', 'admin', 'active', '2025-12-26 13:27:57', '2025-12-19 19:23:28', '2025-12-26 13:27:57');

-- --------------------------------------------------------

--
-- Estrutura para tabela `app_settings`
--

CREATE TABLE `app_settings` (
  `id` int NOT NULL DEFAULT '1',
  `login_bg_image` longtext,
  `app_name` varchar(255) DEFAULT 'ONBR Player',
  `app_logo` text,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `app_settings`
--

INSERT INTO `app_settings` (`id`, `login_bg_image`, `app_name`, `app_logo`, `updated_at`) VALUES
(1, 'login-bg-1766719190533.jpeg', 'ONBR Player', 'login-bg-1766637262823.jpeg', '2025-12-26 03:19:50');

-- --------------------------------------------------------

--
-- Estrutura para tabela `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` varchar(36) NOT NULL,
  `event_type` varchar(50) NOT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `device_id` varchar(36) DEFAULT NULL,
  `stream_id` varchar(255) DEFAULT NULL,
  `details` json DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `device_id`, `stream_id`, `details`, `ip_address`, `user_agent`, `created_at`) VALUES
('089c168b-e2cc-4c93-9432-08a796320a21', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-21 21:20:00'),
('08b72329-3d21-49ae-bbc3-03a5b42ac366', 'LOGIN_FAILED', 'testeapp', 'webos_i9jxr9ch9u_1766719204046', NULL, '{\"reason\": \"invalid_credentials\", \"server_id\": \"c0ab2dcb-5593-4f01-9d28-b4b42adf8533\", \"xtream_error\": \"Request failed with status code 404\"}', '148.222.197.67', NULL, '2025-12-26 04:14:46'),
('08cc12c2-ec12-4c0b-b2ab-277016339291', 'LOGIN', 'testeapp', '213d11a7-9ce0-4679-859d-fc49dbc44bc1', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '177.183.84.253', NULL, '2025-12-21 19:49:45'),
('0ae7e2d5-4f5e-47d0-a8ee-a31d51be8579', 'LOGIN', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '143.105.25.172', NULL, '2025-12-21 05:05:41'),
('183773a6-4798-44f8-92f1-05fb2ebca0a9', 'LOGIN', 'testeapp', 'd3235709-f68c-4213-b1c2-552ccfc72268', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '189.32.60.21', NULL, '2025-12-26 14:30:47'),
('1b8c3ac3-b732-4e5b-9ff7-09b686cfdc61', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-22 23:34:17'),
('202a4981-77e2-42d8-955f-9ecd881ebc26', 'LOGIN', 'testeapp', '2fc79354-2c61-4e2b-b52f-7dc537cd83be', NULL, '{\"success\": true, \"platform\": \"tizen\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"Samsung Tizen TV\"}', '148.227.86.85', NULL, '2025-12-23 21:24:13'),
('26803902-aab3-4cee-a243-715299d0da29', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-22 23:26:12'),
('28a32bef-f97d-4e1e-a7fd-a1e815e38760', 'LOGIN', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '216.234.209.158', NULL, '2025-12-20 03:07:08'),
('2aeb2c6e-4c90-45e9-a10b-690578c25ec4', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '200.189.28.231', NULL, '2025-12-24 20:56:27'),
('357ce787-452f-44bc-903f-4f46f52c34c6', 'LOGIN', 'testeapp', '4eb13b63-ea0f-4402-9e7d-8082f15392d5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '143.105.25.172', NULL, '2025-12-21 04:08:28'),
('3a1f6898-e6ed-418e-88e0-3c33c9072fb9', 'LOGIN', 'testeapp', '4eb13b63-ea0f-4402-9e7d-8082f15392d5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '143.105.25.172', NULL, '2025-12-21 04:54:58'),
('3b2975ab-1b1d-4252-b983-daa77df6e2ce', 'LOGIN', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-21 20:44:38'),
('3c57d750-5f52-4313-a899-a7c0bc74ab0f', 'LOGIN', 'testeapp', '026608a7-2714-480c-822a-4e586abc1470', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '148.222.197.67', NULL, '2025-12-26 03:14:00'),
('41690c9c-63ed-4aba-a065-2c07c90e1a86', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '149.19.166.99', NULL, '2025-12-24 05:46:09'),
('51e71fb1-dc6e-4748-9b96-356f6e3cc957', 'LOGIN', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-23 02:43:34'),
('561f550c-6d70-4162-b989-6668becdcded', 'LOGIN', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '143.105.25.217', NULL, '2025-12-19 20:23:08'),
('59c4dc39-b394-49bd-a5e1-c4798807bff0', 'LOGIN', 'apolo99', '2d3b1d21-6dd3-4699-bc3c-630821ae319c', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '179.42.69.135', NULL, '2025-12-21 22:04:02'),
('5c00af6c-93ba-4f4f-b003-175551de137d', 'LOGIN', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9edb41af-c6a9-4686-abb7-c7214b6a1f87\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-21 19:46:59'),
('6ba6d4bf-64b2-4c06-9ca3-85ed9affb333', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-22 23:32:08'),
('6c261c95-399d-44a0-ba7d-a4802634e4ad', 'LOGIN', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-21 19:02:08'),
('6e025c2e-816b-4cec-816a-571e7d48f972', 'LOGIN', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-22 20:12:57'),
('6e9ee621-d939-428f-a196-6f10fe1537bf', 'LOGIN', 'testeapp', 'ca63753f-d7b8-44f9-97ea-340fa0c2c80b', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '200.189.28.231', NULL, '2025-12-25 04:53:43'),
('6f28e142-6328-45b5-976d-c5401129c31e', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-22 23:27:55'),
('72ba8284-3125-4337-a770-7bce4baea532', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '200.189.28.231', NULL, '2025-12-24 20:43:40'),
('797b53dc-ce20-469e-b728-1858a8b96449', 'LOGIN', 'testeapp', 'abd4c6fa-ebc9-4886-82ed-4019066ff2d9', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '216.234.209.158', NULL, '2025-12-21 05:55:41'),
('7a656cd4-561a-469f-a511-91de8e48e7ea', 'LOGIN', '79S4XeAQkb', '655c9246-a211-474a-9529-4137fbfe121b', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"c0ab2dcb-5593-4f01-9d28-b4b42adf8533\", \"device_model\": \"WebOS TV\"}', '189.32.60.21', NULL, '2025-12-25 15:23:42'),
('7aa03ec4-5c18-4474-9f62-8528747bdbad', 'LOGIN', 'testeapp', '8a9fe465-7a35-4bf0-b5c4-08b3996a7b95', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '148.222.197.67', NULL, '2025-12-26 02:59:38'),
('7b7fad9a-06c8-4734-a0c1-96b4c37cb4e5', 'LOGIN', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-22 01:34:38'),
('7c646fa4-a115-4abb-b7d3-f94b61053375', 'LOGIN_FAILED', 'apolo99', '', NULL, '{\"code\": \"00182\", \"reason\": \"invalid_server_code\"}', '179.42.69.135', NULL, '2025-12-21 22:03:11'),
('7f55f83a-95d0-44cf-9b68-4714d67754fa', 'LOGIN', 'juniorgabriel', '284c92bf-bae4-477f-ab0c-178939cb7979', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"900197e0-970a-4cc4-b940-c4454541183d\", \"device_model\": \"WebOS Browser\"}', '177.183.84.253', NULL, '2025-12-21 19:59:15'),
('813b33d4-6251-4310-bec8-2841522b8ef1', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '200.189.28.231', NULL, '2025-12-24 17:20:54'),
('861b0e86-183f-494b-bf25-94eb4703949c', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-23 02:43:25'),
('86d24db1-ec92-4d08-94ab-cff034182ed1', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '200.189.28.231', NULL, '2025-12-24 19:22:12'),
('8bc4ce08-fb68-4801-99f9-d76616938683', 'LOGIN', 'apolo99', '4c8d3c9d-64ec-4940-bb9b-da53cb8f621f', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '45.232.249.254', NULL, '2025-12-21 21:49:16'),
('8f9c91bf-2b9e-450c-81fc-28268b3c645b', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Standalone\"}', '216.234.209.158', NULL, '2025-12-21 05:44:40'),
('905d8c7b-12f2-4c0b-b852-92dcabe29765', 'LOGIN', 'testeapp', '67a9e169-d6d2-4eae-9235-ce64ceadee79', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '148.222.197.67', NULL, '2025-12-26 02:34:16'),
('9288c1db-36aa-4df7-9ed2-409f6fed896a', 'LOGIN', 'testeapp', '48b5f43b-0516-4c8f-96a6-fa95d97d4bc5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '148.222.197.67', NULL, '2025-12-26 02:55:46'),
('9902e69a-c54b-4bc8-8f75-60b6a3b12126', 'LOGIN', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '148.227.86.85', NULL, '2025-12-23 21:35:20'),
('9bfa3904-821f-487c-882e-2537b8906c0f', 'LOGIN_FAILED', 'apolo99', '', NULL, '{\"reason\": \"invalid_credentials\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"xtream_error\": \"Request failed with status code 404\"}', '179.42.69.135', NULL, '2025-12-21 22:03:45'),
('a02bbefd-2824-4c53-9620-ec8c4e71e265', 'LOGIN', 'testeapp', 'c37cf667-4a70-4711-a558-7060d6783b7e', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '148.222.197.67', NULL, '2025-12-25 16:10:23'),
('a20d71c8-5c25-4800-b88b-bca0ac9ac48b', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Standalone\"}', '216.234.209.158', NULL, '2025-12-21 05:40:53'),
('a265c364-e743-436b-a586-7ed74b27caf6', 'LOGIN', 'testeapp', '02238093-e386-440f-ac66-53138d5b248a', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '200.189.28.231', NULL, '2025-12-24 16:58:11'),
('a2b175af-8a6e-4e68-8128-0475d998b626', 'LOGIN', 'testeapp', 'd5ce54de-c3c2-437c-a0f3-28e073107fa8', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '201.21.133.141', NULL, '2025-12-22 13:29:02'),
('a78af36e-e466-4d1d-bfd8-3d3da82ca789', 'LOGIN', 'testeapp', '385e4122-74cf-46ba-ae91-06f6bd4482c7', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '189.32.60.21', NULL, '2025-12-24 12:48:38'),
('a92e1a81-627e-42a0-a040-0742b4b7675a', 'LOGIN', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '143.105.25.172', NULL, '2025-12-21 04:03:06'),
('ada94c17-dfb8-4d1d-9b3e-51813ba9404c', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '200.189.28.231', NULL, '2025-12-24 20:26:27'),
('aed1a761-7a92-4d81-8dc6-8636a46940c0', 'LOGIN', 'testeapp', 'ec5ee848-1d47-46df-97e1-eaf406ea01c9', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-23 14:42:29'),
('b1789e13-00fa-4989-b3fa-d9a14479e0eb', 'LOGIN', 'testeapp', 'b06e5359-2334-442a-961e-1cff59ecb37f', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-22 00:11:18'),
('b6521bf2-1984-4851-8362-3c23fc143355', 'LOGIN_FAILED', 'testeapp', 'webos_flxtqyrdpg_1766640077324', NULL, '{\"reason\": \"invalid_credentials\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"xtream_error\": \"Request failed with status code 404\"}', '200.189.28.231', NULL, '2025-12-25 05:21:27'),
('b6e2c85a-729f-4da3-a628-5a8df1cc5925', 'LOGIN', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-23 15:13:07'),
('ba623a05-f245-49e0-b2bc-1a65f56f6fed', 'LOGIN', 'testeapp', '30810ebe-1726-4ffb-9e46-c45e054a54cc', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '216.234.209.158', NULL, '2025-12-21 06:57:34'),
('bcb2c0cb-537c-4e1c-9e9e-4d57aec17400', 'LOGIN', 'testeapp', 'a76663eb-b465-45ed-b59e-f706e923635e', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '189.32.60.21', NULL, '2025-12-21 21:29:11'),
('c0477200-2aca-4772-b291-50f475b5fb7c', 'LOGIN', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-25 19:51:32'),
('c441490a-98f5-4108-9ad0-a364732eebc9', 'LOGIN', 'testeapp', '53e4666a-abc3-46b4-a443-394c0cee10ae', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '189.32.60.21', NULL, '2025-12-23 01:19:31'),
('c58a20fe-604f-4855-9c79-b50204d6a5d8', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-23 02:32:05'),
('c6c55394-53c8-4cd5-9e28-92b481212c26', 'LOGIN', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '143.105.25.217', NULL, '2025-12-19 21:03:19'),
('cd4108d7-a8a8-430f-984d-f887642661b4', 'LOGIN', 'testeapp', '9ee230d6-b1bd-4830-9184-3212756f47ef', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '148.222.197.67', NULL, '2025-12-26 03:20:04'),
('d19896d6-94cc-422d-88d0-9979506c2834', 'LOGOUT', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"manual\": true}', '189.32.60.21', NULL, '2025-12-23 15:11:24'),
('d2b1f239-3c64-4346-8e03-96049e2f0553', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-22 23:28:38'),
('d619f6c9-a038-499d-9008-7ae445bfb415', 'LOGIN', 'testeapp', '063d93b8-78a0-43f3-a5ea-ff5ea9f8d8d8', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-21 20:39:51'),
('d800b284-f593-4e45-859d-dd63f2cbc2d3', 'LOGIN', 'testeapp', 'e3d7c4b0-6659-4911-8a76-ef3285525d9e', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '216.234.209.158', NULL, '2025-12-21 06:38:31'),
('d844a8f8-8cce-4d09-b72c-140fea725961', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-22 23:34:44'),
('d9b344f0-73a6-43f6-9f54-191f81f83283', 'LOGIN', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '143.105.25.217', NULL, '2025-12-19 20:35:17'),
('dde8c23e-31b9-4e18-aaaa-6147dfae81bf', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-22 22:10:50'),
('e82898bb-c2eb-4375-86f9-5690191fed62', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '148.227.86.85', NULL, '2025-12-24 04:19:11'),
('e85362e3-e20d-4945-bc40-9a3f38f2f958', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '148.227.86.85', NULL, '2025-12-23 21:19:31'),
('ea39c6a3-8d21-403e-bdfe-1ff9a2f2f3ce', 'LOGIN', 'testeapp', 'cef7d465-8541-46bf-95fe-ef3a4920405e', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '200.189.28.231', NULL, '2025-12-25 05:03:26'),
('eac69277-882d-4d06-b294-ef0502d6648a', 'LOGIN', 'testeapp', '16821f3f-49ea-4a87-b619-ba6d75ab8c73', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '143.105.25.172', NULL, '2025-12-21 04:43:06'),
('ebaec9a8-306c-4528-8810-848c4b6feb89', 'LOGIN', 'testeapp', '0fb3bf36-bafc-4b1c-b492-df69342ff03b', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '186.205.22.217', NULL, '2025-12-21 17:42:44'),
('ecee81e5-7fea-4e77-8c5d-a04aaee90978', 'LOGIN_FAILED', 'testeapp', 'webos_flxtqyrdpg_1766640077324', NULL, '{\"reason\": \"invalid_credentials\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"xtream_error\": \"Request failed with status code 404\"}', '200.189.28.231', NULL, '2025-12-25 05:21:17'),
('ed3b94b0-55ce-4636-98ff-7577688362d2', 'LOGIN', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-24 14:10:17'),
('ed694494-0ca3-44aa-844b-f2ea6432a5b5', 'LOGOUT', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"manual\": true}', '189.32.60.21', NULL, '2025-12-23 15:14:00'),
('edbcd421-d891-4d3c-8220-0945d78efce8', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-21 21:00:03'),
('f0710915-cda8-4f67-8516-34d77bc3f0f1', 'LOGIN_FAILED', 'testeapp', 'webos_flxtqyrdpg_1766640077324', NULL, '{\"reason\": \"invalid_credentials\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"xtream_error\": \"Request failed with status code 404\"}', '200.189.28.231', NULL, '2025-12-25 05:21:44'),
('f0fd8fcd-c141-4041-82a5-4abe5cb3d70b', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '200.189.28.231', NULL, '2025-12-25 02:49:54'),
('f3a0d234-345f-4bfb-84f0-3e54c017f519', 'LOGIN', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '143.105.25.172', NULL, '2025-12-21 21:27:50'),
('f40d90a9-7037-4028-99ae-2d944dc40a3e', 'LOGIN', 'testeapp', '27cf98f9-cac8-4606-8fd8-a226566570e8', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '143.105.25.172', NULL, '2025-12-21 20:58:39'),
('f89f8abe-db57-424d-b3cd-336e74fafe1b', 'LOGIN', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '189.32.60.21', NULL, '2025-12-23 15:17:58'),
('fcec9ac7-7031-4aa9-865d-f88926511374', 'LOGOUT', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"manual\": true}', '189.32.60.21', NULL, '2025-12-24 19:38:10'),
('fe737b52-3aee-45be-ac81-422fdb26273e', 'LOGOUT', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', NULL, '{\"manual\": true}', '189.32.60.21', NULL, '2025-12-24 00:09:28'),
('fe87c30a-f99c-4016-85bf-5112dabb5d99', 'LOGIN', '79S4XeAQkb', '1f379a91-7e0a-4491-83f6-c487be02371b', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"c0ab2dcb-5593-4f01-9d28-b4b42adf8533\", \"device_model\": \"WebOS TV\"}', '148.222.197.67', NULL, '2025-12-26 04:15:11'),
('ff6afe39-8d85-4404-85ca-1ced6afa2c29', 'LOGIN', 'testeapp', '14a5c945-9014-4efc-9b2c-d5b66af503f6', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS Browser\"}', '186.205.22.217', NULL, '2025-12-21 19:51:16'),
('ffee8c82-dec2-491b-afa2-2f3c161578fa', 'LOGIN', 'testeapp', 'df74dea9-fb93-4782-a798-df632458ef0c', NULL, '{\"success\": true, \"platform\": \"webos\", \"server_id\": \"9f6858b7-0921-4b03-be0a-49f29fef7c80\", \"device_model\": \"WebOS TV\"}', '200.189.28.231', NULL, '2025-12-24 15:58:26');

-- --------------------------------------------------------

--
-- Estrutura para tabela `continue_watching`
--

CREATE TABLE `continue_watching` (
  `id` varchar(36) NOT NULL,
  `session_id` varchar(36) NOT NULL,
  `stream_id` varchar(255) NOT NULL,
  `stream_type` enum('movie','series') NOT NULL,
  `stream_name` varchar(255) DEFAULT NULL,
  `timestamp_seconds` int NOT NULL,
  `duration_seconds` int DEFAULT NULL,
  `percentage` int DEFAULT NULL,
  `last_watched` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `devices`
--

CREATE TABLE `devices` (
  `id` varchar(36) NOT NULL,
  `device_key` varchar(64) NOT NULL,
  `mac_address` varchar(17) DEFAULT NULL,
  `model` varchar(255) DEFAULT NULL,
  `platform` enum('webos','tizen','roku','web') NOT NULL DEFAULT 'web',
  `os_version` varchar(50) DEFAULT NULL,
  `app_version` varchar(20) DEFAULT NULL,
  `last_active` datetime DEFAULT NULL,
  `status` enum('active','blocked') DEFAULT 'active',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `devices`
--

INSERT INTO `devices` (`id`, `device_key`, `mac_address`, `model`, `platform`, `os_version`, `app_version`, `last_active`, `status`, `created_at`, `updated_at`) VALUES
('02238093-e386-440f-ac66-53138d5b248a', 'webos_93215ba0-f934-4337-8f50-22343f333f6b_1766595491467', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-24 16:58:11', 'active', '2025-12-24 16:58:11', '2025-12-24 16:58:11'),
('026608a7-2714-480c-822a-4e586abc1470', 'webos_c9287074-6368-4d5b-827e-81a57b0ead75_1766718840092', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-26 03:14:00', 'active', '2025-12-26 03:14:00', '2025-12-26 03:14:00'),
('063d93b8-78a0-43f3-a5ea-ff5ea9f8d8d8', 'webos_a88e4906-2613-40ed-9d7b-7f6b3723946e_1766349591530', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 20:39:51', 'active', '2025-12-21 20:39:51', '2025-12-21 20:39:51'),
('0fb3bf36-bafc-4b1c-b492-df69342ff03b', 'webos_451f35da-20c7-4a84-9948-4f372389f6f3_1766338964220', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 17:42:44', 'active', '2025-12-21 17:42:44', '2025-12-21 17:42:44'),
('14a5c945-9014-4efc-9b2c-d5b66af503f6', 'webos_88c83c47-f26a-4904-b003-ed6ac26ce03b_1766346676488', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 19:51:16', 'active', '2025-12-21 19:51:16', '2025-12-21 19:51:16'),
('16821f3f-49ea-4a87-b619-ba6d75ab8c73', 'webos_3678a1e8-d385-417e-ab9e-74d5591df35d_1766292186937', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 04:43:06', 'active', '2025-12-21 04:43:06', '2025-12-21 04:43:06'),
('1a5af137-4b41-4cfa-a3f2-cf7226529c3a', 'webos_14ab3576-a85e-4d9c-937c-97b1332023e2_1766343728571', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-25 19:51:32', 'active', '2025-12-21 19:02:08', '2025-12-25 19:51:32'),
('1f379a91-7e0a-4491-83f6-c487be02371b', 'webos_e02823af-7d4b-46e9-ba75-e930f230caf0_1766722511261', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-26 04:15:11', 'active', '2025-12-26 04:15:11', '2025-12-26 04:15:11'),
('213d11a7-9ce0-4679-859d-fc49dbc44bc1', 'webos_63344206-702b-4aff-8e5c-0a195bce974e_1766346585600', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 19:49:45', 'active', '2025-12-21 19:49:45', '2025-12-21 19:49:45'),
('27cf98f9-cac8-4606-8fd8-a226566570e8', 'webos_26d9638c-bb58-4ce8-8dfe-a4a7c374e6c9_1766350719118', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 20:58:39', 'active', '2025-12-21 20:58:39', '2025-12-21 20:58:39'),
('284c92bf-bae4-477f-ab0c-178939cb7979', 'webos_d99e4aec-af1e-4af0-ada4-123cc103cade_1766347155891', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 19:59:15', 'active', '2025-12-21 19:59:15', '2025-12-21 19:59:15'),
('2d3b1d21-6dd3-4699-bc3c-630821ae319c', 'webos_b17d7276-ed4d-472c-b43b-1d75d7cd74bf_1766354642381', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 22:04:02', 'active', '2025-12-21 22:04:02', '2025-12-21 22:04:02'),
('2fc79354-2c61-4e2b-b52f-7dc537cd83be', 'tizen_1c4f630c-f167-4389-a88e-d55f7b17482b_1766525053214', 'samsung-tv', 'Samsung Tizen TV', 'tizen', NULL, '1.0.0', '2025-12-23 21:24:13', 'active', '2025-12-23 21:24:13', '2025-12-23 21:24:13'),
('30810ebe-1726-4ffb-9e46-c45e054a54cc', 'webos_09d06d12-08fb-4955-b1a0-a76ddb196f97_1766300254287', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 06:57:34', 'active', '2025-12-21 06:57:34', '2025-12-21 06:57:34'),
('385e4122-74cf-46ba-ae91-06f6bd4482c7', 'webos_7973ad13-bcef-45e7-9e75-494b99e31c23_1766580518701', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-24 12:48:38', 'active', '2025-12-24 12:48:38', '2025-12-24 12:48:38'),
('48b5f43b-0516-4c8f-96a6-fa95d97d4bc5', 'webos_c4ddacaa-d794-4157-a663-524ab0af2ea8_1766717746791', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-26 02:55:46', 'active', '2025-12-26 02:55:46', '2025-12-26 02:55:46'),
('4c8d3c9d-64ec-4940-bb9b-da53cb8f621f', 'webos_14c6e421-4cc5-4e98-8bf5-82589eb3c376_1766353756038', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 21:49:16', 'active', '2025-12-21 21:49:16', '2025-12-21 21:49:16'),
('4eb13b63-ea0f-4402-9e7d-8082f15392d5', 'webos_a06f09e2-45ab-4bb2-baf3-f4ad4e6e877b_1766290108070', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 04:54:58', 'active', '2025-12-21 04:08:28', '2025-12-21 04:54:58'),
('53e4666a-abc3-46b4-a443-394c0cee10ae', 'webos_ce8e2da2-ded8-4ea4-bd4d-19761d997256_1766452771853', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-23 01:19:31', 'active', '2025-12-23 01:19:31', '2025-12-23 01:19:31'),
('655c9246-a211-474a-9529-4137fbfe121b', 'webos_eb4ddad5-2bb0-4aca-8a9e-857dfa40c28b_1766676222471', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-25 15:23:42', 'active', '2025-12-25 15:23:42', '2025-12-25 15:23:42'),
('67a9e169-d6d2-4eae-9235-ce64ceadee79', 'webos_97028ad5-8883-4fd8-8ab4-f75b4e9d50f6_1766716456609', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-26 02:34:16', 'active', '2025-12-26 02:34:16', '2025-12-26 02:34:16'),
('865d19c9-0425-424c-816e-a2926aeb4e32', 'webos_8445d527-01e1-4191-a194-a7730de01de9_1766175788615', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-23 21:35:20', 'active', '2025-12-19 20:23:08', '2025-12-23 21:35:20'),
('8a9fe465-7a35-4bf0-b5c4-08b3996a7b95', 'webos_09be4ee4-e4d2-468a-b356-068e1e0d5546_1766717978083', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-26 02:59:38', 'active', '2025-12-26 02:59:38', '2025-12-26 02:59:38'),
('9ee230d6-b1bd-4830-9184-3212756f47ef', 'webos_fa06f1be-2a5a-43c9-bdd3-e68de959750a_1766719204188', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-26 03:20:04', 'active', '2025-12-26 03:20:04', '2025-12-26 03:20:04'),
('a76663eb-b465-45ed-b59e-f706e923635e', 'webos_2528b145-0a77-41ef-b60c-deb8817d6683_1766352551266', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-21 21:29:11', 'active', '2025-12-21 21:29:11', '2025-12-21 21:29:11'),
('abd4c6fa-ebc9-4886-82ed-4019066ff2d9', 'webos_8399ae18-7e2f-4660-9129-4e1a4d64cf92_1766296541901', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 05:55:41', 'active', '2025-12-21 05:55:41', '2025-12-21 05:55:41'),
('b06e5359-2334-442a-961e-1cff59ecb37f', 'webos_6de08be0-b431-41b4-919e-49b21c0ef43b_1766362278833', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-22 00:11:18', 'active', '2025-12-22 00:11:18', '2025-12-22 00:11:18'),
('c37cf667-4a70-4711-a558-7060d6783b7e', 'webos_f62d1255-f114-4378-8ad9-30ce8eea6d03_1766679023686', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-25 16:10:23', 'active', '2025-12-25 16:10:23', '2025-12-25 16:10:23'),
('ca63753f-d7b8-44f9-97ea-340fa0c2c80b', 'webos_1756a23c-b1bb-4b2d-9e54-60af637e8310_1766638423717', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-25 04:53:43', 'active', '2025-12-25 04:53:43', '2025-12-25 04:53:43'),
('cef7d465-8541-46bf-95fe-ef3a4920405e', 'webos_805a3c99-14c7-48c6-8689-21c02f62b5b2_1766639006206', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-25 05:03:26', 'active', '2025-12-25 05:03:26', '2025-12-25 05:03:26'),
('d3235709-f68c-4213-b1c2-552ccfc72268', 'webos_d1da4a8b-53c2-414f-85a2-b3b17b103a9c_1766759447196', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-26 14:30:47', 'active', '2025-12-26 14:30:47', '2025-12-26 14:30:47'),
('d5ce54de-c3c2-437c-a0f3-28e073107fa8', 'webos_1e2745e2-eaa4-4cf0-9159-cef3b9bf5444_1766410142429', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-22 13:29:02', 'active', '2025-12-22 13:29:02', '2025-12-22 13:29:02'),
('d75d225e-d1f2-4e4a-ba99-114f9119a1b5', 'webos_b20281fa-cd12-481b-a3b6-25969ab1e053_1766295653555', 'webos-standalone', 'WebOS Standalone', 'webos', NULL, '2.0.0', '2025-12-25 02:49:54', 'active', '2025-12-21 05:40:53', '2025-12-25 02:49:54'),
('df74dea9-fb93-4782-a798-df632458ef0c', 'webos_3a68960d-db4d-4f11-838c-e53bbb89f640_1766591906089', 'webos-tv', 'WebOS TV', 'webos', NULL, '2.0.0', '2025-12-24 15:58:26', 'active', '2025-12-24 15:58:26', '2025-12-24 15:58:26'),
('e3d7c4b0-6659-4911-8a76-ef3285525d9e', 'webos_b8228e3a-f8a0-450b-9893-d1dc3f3fda8d_1766299111326', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-21 06:38:31', 'active', '2025-12-21 06:38:31', '2025-12-21 06:38:31'),
('ec5ee848-1d47-46df-97e1-eaf406ea01c9', 'webos_dd96ad13-ce80-4941-bda5-996bd428773a_1766500949310', 'webos-browser', 'WebOS Browser', 'webos', NULL, '1.0.0', '2025-12-23 14:42:29', 'active', '2025-12-23 14:42:29', '2025-12-23 14:42:29');

-- --------------------------------------------------------

--
-- Estrutura para tabela `favorites`
--

CREATE TABLE `favorites` (
  `id` varchar(36) NOT NULL,
  `session_id` varchar(36) NOT NULL,
  `stream_id` varchar(255) NOT NULL,
  `stream_type` enum('live','movie','series') NOT NULL,
  `stream_name` varchar(255) DEFAULT NULL,
  `added_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(36) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `device_id` varchar(36) NOT NULL,
  `xtream_server_id` varchar(36) NOT NULL,
  `xtream_token` text,
  `jwt_token` text NOT NULL,
  `expires_at` datetime NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `last_activity` datetime DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `device_id`, `xtream_server_id`, `xtream_token`, `jwt_token`, `expires_at`, `is_active`, `last_activity`, `ip_address`, `created_at`) VALUES
('00be2bfb-6637-4f4e-bc6a-64e8f16e8dab', 'apolo99', '2d3b1d21-6dd3-4699-bc3c-630821ae319c', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"apolo99\",\"password\":\"00000000\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"1826161199\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1765309725\",\"max_connections\":\"2\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiYXBvbG85OSIsImRldmljZV9pZCI6IjJkM2IxZDIxLTZkZDMtNDY5OS1iYzNjLTYzMDgyMWFlMzE5YyIsInh0cmVhbV9zZXJ2ZXJfaWQiOiI5ZjY4NThiNy0wOTIxLTRiMDMtYmUwYS00OWYyOWZlZjdjODAiLCJpYXQiOjE3NjYzNTQ2NDIsImV4cCI6MTc2Njk1OTQ0Mn0.jCAwkdNvQlGwVjB38dYgYL4sCT1b9SloJulpNTW-P-o', '2025-12-22 22:04:02', 1, '2025-12-21 22:04:02', '179.42.69.135', '2025-12-21 22:04:02'),
('0361f97c-ffc8-49af-808c-2c209cd21202', 'testeapp', '9ee230d6-b1bd-4830-9184-3212756f47ef', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI5ZWUyMzBkNi1iMWJkLTQ4MzAtOTE4NC0zMjEyNzU2ZjQ3ZWYiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NzE5MjA0LCJleHAiOjE3NjczMjQwMDR9.BjUcey12QKNABZREguUZIPxmLGrAbX031hLAvmGarDU', '2025-12-27 03:20:04', 1, '2025-12-26 03:20:04', '148.222.197.67', '2025-12-26 03:20:04'),
('03ec699b-37d9-40a9-9153-b6a9c1b72f28', 'testeapp', 'd3235709-f68c-4213-b1c2-552ccfc72268', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkMzIzNTcwOS1mNjhjLTQyMTMtYjFjMi01NTJjY2ZjNzIyNjgiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NzU5NDQ3LCJleHAiOjE3NjczNjQyNDd9.ZoQHXCsnmFuiRdaWspgAj5oo6F8Ucqlsfd3eFLxafnQ', '2025-12-27 14:30:47', 1, '2025-12-26 14:30:47', '189.32.60.21', '2025-12-26 14:30:47'),
('050fa327-a270-4688-91e9-9e161a6a0049', 'testeapp', '14a5c945-9014-4efc-9b2c-d5b66af503f6', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"3\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxNGE1Yzk0NS05MDE0LTRlZmMtOWIyYy1kNWI2NmFmNTAzZjYiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzQ2Njc2LCJleHAiOjE3NjY5NTE0NzZ9.h4z7500hVXLgrW-gnOGZshOutxid7IrGtq9CDR8NzX8', '2025-12-22 19:51:16', 1, '2025-12-21 19:51:16', '186.205.22.217', '2025-12-21 19:51:16'),
('06845bc0-c0d9-4efb-a37c-cf5c23520706', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxYTVhZjEzNy00YjQxLTRjZmEtYTNmMi1jZjcyMjY1MjljM2EiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NjkyMjkyLCJleHAiOjE3NjcyOTcwOTJ9._FRqlHhzAFa9g0c3xC0eF5o1DKX9nJ6rM6ANzWtPT10', '2025-12-26 19:51:32', 1, '2025-12-25 19:51:32', '189.32.60.21', '2025-12-25 19:51:32'),
('08fa440a-a5c6-4146-9504-f9e4af245df4', 'juniorgabriel', '284c92bf-bae4-477f-ab0c-178939cb7979', '900197e0-970a-4cc4-b940-c4454541183d', '{\"username\":\"juniorgabriel\",\"password\":\"263801\",\"message\":\"Welcome to XUI.one\",\"auth\":1,\"status\":\"Active\",\"exp_date\":null,\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1760315127\",\"max_connections\":\"100\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoianVuaW9yZ2FicmllbCIsImRldmljZV9pZCI6IjI4NGM5MmJmLWJhZTQtNDc3Zi1hYjBjLTE3ODkzOWNiNzk3OSIsInh0cmVhbV9zZXJ2ZXJfaWQiOiI5MDAxOTdlMC05NzBhLTRjYzQtYjk0MC1jNDQ1NDU0MTE4M2QiLCJpYXQiOjE3NjYzNDcxNTUsImV4cCI6MTc2Njk1MTk1NX0.Apd2hS6o0-imMrWcYYvkwvAOqxBFTrTgyt15kI8LiFA', '2025-12-22 19:59:16', 1, '2025-12-21 19:59:15', '177.183.84.253', '2025-12-21 19:59:15'),
('14eff993-2188-49d7-a54e-045e431b95a6', '79S4XeAQkb', '655c9246-a211-474a-9529-4137fbfe121b', 'c0ab2dcb-5593-4f01-9d28-b4b42adf8533', '{\"username\":\"79S4XeAQkb\",\"password\":\"5893BHXWcwgc\",\"message\":null,\"auth\":1,\"status\":\"Active\",\"exp_date\":\"1769309999\",\"is_trial\":\"0\",\"active_cons\":0,\"created_at\":\"1752951969\",\"max_connections\":\"1\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNzlTNFhlQVFrYiIsImRldmljZV9pZCI6IjY1NWM5MjQ2LWEyMTEtNDc0YS05NTI5LTQxMzdmYmZlMTIxYiIsInh0cmVhbV9zZXJ2ZXJfaWQiOiJjMGFiMmRjYi01NTkzLTRmMDEtOWQyOC1iNGI0MmFkZjg1MzMiLCJpYXQiOjE3NjY2NzYyMjIsImV4cCI6MTc2NzI4MTAyMn0.XhlwKMoVjHJdG_sPxiopz_c7UnL615Pa46iA5VpN0g8', '2025-12-26 15:23:42', 1, '2025-12-25 15:23:42', '189.32.60.21', '2025-12-25 15:23:42'),
('20f8463f-6da1-46bd-a53b-d5d05094ba69', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI4NjVkMTljOS0wNDI1LTQyNGMtODE2ZS1hMjkyNmFlYjRlMzIiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MTc1Nzg4LCJleHAiOjE3NjY3ODA1ODh9.z1L2dP3WnevCerRyQ-RfT2ZqqRhSRCD9887C75EU-Ok', '2025-12-20 20:23:09', 0, '2025-12-19 20:23:08', '143.105.25.217', '2025-12-19 20:23:08'),
('2688c0c9-14f0-4e34-8aa6-19fe65c8b918', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"4\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzUyNDcwLCJleHAiOjE3NjY5NTcyNzB9.KhVfgKJbJwEc5gw0208RADHYS1QQRsGV9Hx74QY9q0U', '2025-12-22 21:27:50', 0, '2025-12-21 21:27:50', '143.105.25.172', '2025-12-21 21:27:50'),
('26c543d0-d712-49eb-9cf3-628ffb09cdbb', 'apolo99', '4c8d3c9d-64ec-4940-bb9b-da53cb8f621f', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"apolo99\",\"password\":\"00000000\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"1826161199\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1765309725\",\"max_connections\":\"2\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiYXBvbG85OSIsImRldmljZV9pZCI6IjRjOGQzYzlkLTY0ZWMtNDk0MC1iYjliLWRhNTNjYjhmNjIxZiIsInh0cmVhbV9zZXJ2ZXJfaWQiOiI5ZjY4NThiNy0wOTIxLTRiMDMtYmUwYS00OWYyOWZlZjdjODAiLCJpYXQiOjE3NjYzNTM3NTYsImV4cCI6MTc2Njk1ODU1Nn0.V8b5Il4A7C_WrM8NfGKtzbopyba1_p3UxwKG-FQcxCw', '2025-12-22 21:49:16', 1, '2025-12-21 21:49:16', '45.232.249.254', '2025-12-21 21:49:16'),
('2c1ed7e4-d0ae-44a6-b9a8-20c33a008c85', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTI0NzcxLCJleHAiOjE3NjcxMjk1NzF9.XExfJOikVn5xHaLgzz14hqVp44atuCCpGzZWbn5wsoM', '2025-12-24 21:19:31', 0, '2025-12-23 21:19:31', '148.227.86.85', '2025-12-23 21:19:31'),
('3047ffce-822e-45d6-a8ee-f36cdaaf9dda', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxYTVhZjEzNy00YjQxLTRjZmEtYTNmMi1jZjcyMjY1MjljM2EiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTAyNzg3LCJleHAiOjE3NjcxMDc1ODd9.8RrVUaRIKSXXS8yw6-POtb92CT7Lfc7hSo4OHdspa_8', '2025-12-24 15:13:07', 0, '2025-12-23 15:13:07', '189.32.60.21', '2025-12-23 15:13:07'),
('36e624fa-1410-496f-a16c-411901ded19a', 'testeapp', 'd5ce54de-c3c2-437c-a0f3-28e073107fa8', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNWNlNTRkZS1jM2MyLTQzN2MtYTBmMy0yOGUwNzMxMDdmYTgiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDEwMTQyLCJleHAiOjE3NjcwMTQ5NDJ9.dDJPX5VXC_jJAnR--GhbLcy8gIbmwVSeRm4mwRKSU9Q', '2025-12-23 13:29:02', 1, '2025-12-22 13:29:02', '201.21.133.141', '2025-12-22 13:29:02'),
('3a40197a-c10f-4a06-9756-db38e20eedc9', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDQ2MTE4LCJleHAiOjE3NjcwNTA5MTh9.fZkkO4FPgcezxVSvE5HuVHsXaK9ZVDZzWJZRmtm0jE0', '2025-12-23 23:28:38', 0, '2025-12-22 23:28:38', '143.105.25.172', '2025-12-22 23:28:38'),
('3bb89dc4-e0ca-434e-adb4-7455af7ab7ca', 'testeapp', '67a9e169-d6d2-4eae-9235-ce64ceadee79', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI2N2E5ZTE2OS1kNmQyLTRlYWUtOTIzNS1jZTY0Y2VhZGVlNzkiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NzE2NDU2LCJleHAiOjE3NjczMjEyNTZ9.J4wbzJR-yhPTQFpM2KiLsD6KpgY-h-c4aVjRm9R3QAQ', '2025-12-27 02:34:17', 1, '2025-12-26 02:34:16', '148.222.197.67', '2025-12-26 02:34:16'),
('3f05b5cb-fe2d-4377-ba28-25a972f61421', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxYTVhZjEzNy00YjQxLTRjZmEtYTNmMi1jZjcyMjY1MjljM2EiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTAzMDc4LCJleHAiOjE3NjcxMDc4Nzh9.423KH5u7dDD2xR6ADwDCxZYPp08-UzQ3NoZRvGYY2hQ', '2025-12-24 15:17:58', 0, '2025-12-23 15:17:58', '189.32.60.21', '2025-12-23 15:17:58'),
('3f825207-f4d1-437b-bf08-31042d8e37b1', 'testeapp', '4eb13b63-ea0f-4402-9e7d-8082f15392d5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI0ZWIxM2I2My1lYTBmLTQ0MDItOWU3ZC04MDgyZjE1MzkyZDUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MjkyODk4LCJleHAiOjE3NjY4OTc2OTh9._LuO71Ahf442u8Zy3blsR_cYP5-nR5z41MxigOSe9r8', '2025-12-22 04:54:59', 1, '2025-12-21 04:54:58', '143.105.25.172', '2025-12-21 04:54:58'),
('464f4400-e577-4f8d-b411-b65a488a6b07', 'testeapp', 'cef7d465-8541-46bf-95fe-ef3a4920405e', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJjZWY3ZDQ2NS04NTQxLTQ2YmYtOTVmZS1lZjNhNDkyMDQwNWUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NjM5MDA2LCJleHAiOjE3NjcyNDM4MDZ9.d7-qzpN_sCqQEsc9rzV49N9mnzpHGvDvFPNEVTOh0zY', '2025-12-26 05:03:26', 1, '2025-12-25 05:03:26', '200.189.28.231', '2025-12-25 05:03:26'),
('4a5fcf38-5982-484d-a133-abee840d14e6', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTU1MTY5LCJleHAiOjE3NjcxNTk5Njl9.VKgg_qCGzefwRoKNjOmpIyfT1zS9iWJSjcCetMGSNzk', '2025-12-25 05:46:09', 0, '2025-12-24 05:46:09', '149.19.166.99', '2025-12-24 05:46:09'),
('50fa2bd8-609d-40ae-9d63-58beabe3781b', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', '9edb41af-c6a9-4686-abb7-c7214b6a1f87', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxYTVhZjEzNy00YjQxLTRjZmEtYTNmMi1jZjcyMjY1MjljM2EiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWVkYjQxYWYtYzZhOS00Njg2LWFiYjctYzcyMTRiNmExZjg3IiwiaWF0IjoxNzY2MzQ2NDE5LCJleHAiOjE3NjY5NTEyMTl9.jgFOFC5A9l7KcIFSLPRIHz6Nu5awvR-TDOKCIbAGggc', '2025-12-22 19:46:59', 0, '2025-12-21 19:46:59', '189.32.60.21', '2025-12-21 19:46:59'),
('54b48636-57b0-4b4e-8b18-001001ddad40', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDQ2NDg0LCJleHAiOjE3NjcwNTEyODR9.XkcYdoZpBnLBc3XxmK5kJkhYmzV9wAIpqVQGte8yhXc', '2025-12-23 23:34:45', 0, '2025-12-22 23:34:44', '143.105.25.172', '2025-12-22 23:34:44'),
('579d07fa-0356-4cd7-90bf-be67bedd3fd6', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI4NjVkMTljOS0wNDI1LTQyNGMtODE2ZS1hMjkyNmFlYjRlMzIiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTI1NzIwLCJleHAiOjE3NjcxMzA1MjB9.xlujaQU5jSASQ_pRG9NXCmQNdYyjfn6NaYgQmCUvXeI', '2025-12-24 21:35:20', 1, '2025-12-23 21:35:20', '148.227.86.85', '2025-12-23 21:35:20'),
('58918e20-4d3d-4703-abde-d34c0f0aab9c', '79S4XeAQkb', '1f379a91-7e0a-4491-83f6-c487be02371b', 'c0ab2dcb-5593-4f01-9d28-b4b42adf8533', '{\"username\":\"79S4XeAQkb\",\"password\":\"5893BHXWcwgc\",\"message\":null,\"auth\":1,\"status\":\"Active\",\"exp_date\":\"1769309999\",\"is_trial\":\"0\",\"active_cons\":0,\"created_at\":\"1752951969\",\"max_connections\":\"1\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNzlTNFhlQVFrYiIsImRldmljZV9pZCI6IjFmMzc5YTkxLTdlMGEtNDQ5MS04M2Y2LWM0ODdiZTAyMzcxYiIsInh0cmVhbV9zZXJ2ZXJfaWQiOiJjMGFiMmRjYi01NTkzLTRmMDEtOWQyOC1iNGI0MmFkZjg1MzMiLCJpYXQiOjE3NjY3MjI1MTEsImV4cCI6MTc2NzMyNzMxMX0.RXVmEHmk_98QJv7xv5TejkUeii7h13iYQmBLLEf0NVI', '2025-12-27 04:15:11', 1, '2025-12-26 04:15:11', '148.222.197.67', '2025-12-26 04:15:11'),
('58dc7caf-f3d4-48dc-8908-46c2a2a68fd7', 'testeapp', 'ec5ee848-1d47-46df-97e1-eaf406ea01c9', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJlYzVlZTg0OC0xZDQ3LTQ2ZGYtOTdlMS1lYWY0MDZlYTAxYzkiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTAwOTQ5LCJleHAiOjE3NjcxMDU3NDl9.EL-mZh-ZQnutxBYMki_asKuw3-FxLIp1C-TSAKkR4wI', '2025-12-24 14:42:29', 1, '2025-12-23 14:42:29', '189.32.60.21', '2025-12-23 14:42:29'),
('59bff7aa-1da2-4024-9d8c-b2ed303d803b', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NjA0MTMyLCJleHAiOjE3NjcyMDg5MzJ9.WV4ibDVdX7FL9iF0EXCwgaUFp_BEMv9ZZcK-3jvJMOY', '2025-12-25 19:22:12', 0, '2025-12-24 19:22:12', '200.189.28.231', '2025-12-24 19:22:12'),
('5dd63a4a-453c-431e-a5fe-39d59a13fe9a', 'testeapp', '4eb13b63-ea0f-4402-9e7d-8082f15392d5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI0ZWIxM2I2My1lYTBmLTQ0MDItOWU3ZC04MDgyZjE1MzkyZDUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MjkwMTA4LCJleHAiOjE3NjY4OTQ5MDh9.i5mMZaTh0y90Arx3eFz_z8OZInx7hFpnAdRWjEQSnx4', '2025-12-22 04:08:28', 0, '2025-12-21 04:08:28', '143.105.25.172', '2025-12-21 04:08:28'),
('6469d840-8935-4374-98d4-20d93b7e151a', 'testeapp', 'df74dea9-fb93-4782-a798-df632458ef0c', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkZjc0ZGVhOS1mYjkzLTQ3ODItYTc5OC1kZjYzMjQ1OGVmMGMiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTkxOTA2LCJleHAiOjE3NjcxOTY3MDZ9.oRxQVO4M5Pr_8IKoZA1zW8otqje5LhuVcrV9m_Ms9zk', '2025-12-25 15:58:26', 1, '2025-12-24 15:58:26', '200.189.28.231', '2025-12-24 15:58:26'),
('656aedfe-90b5-4d37-98ea-46f5d8631987', 'testeapp', '16821f3f-49ea-4a87-b619-ba6d75ab8c73', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxNjgyMWYzZi00OWVhLTRhODctYjYxOS1iYTZkNzVhYjhjNzMiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MjkyMTg2LCJleHAiOjE3NjY4OTY5ODZ9.NYoKI9Q28j0U8y06br18QpDAgkHh_6SuCQgjd41F2zw', '2025-12-22 04:43:07', 1, '2025-12-21 04:43:06', '143.105.25.172', '2025-12-21 04:43:06'),
('6ad2c6bc-c6c4-474f-92d2-73adb790710f', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDQ2MDc1LCJleHAiOjE3NjcwNTA4NzV9.s14hTtin41cio9wXhiRBCr-DXK11_u4i7EnjGJCySeo', '2025-12-23 23:27:56', 0, '2025-12-22 23:27:55', '143.105.25.172', '2025-12-22 23:27:55'),
('6bee796a-c4d4-4ff6-a658-b2cb98913311', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTk2ODU0LCJleHAiOjE3NjcyMDE2NTR9.2WoiNXyO77V5J_-F3EPp9o96VMnw5VEZVDc0U9myurY', '2025-12-25 17:20:55', 0, '2025-12-24 17:20:54', '200.189.28.231', '2025-12-24 17:20:54'),
('6c1be3b5-a42b-47e7-b166-7d68d0722570', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxYTVhZjEzNy00YjQxLTRjZmEtYTNmMi1jZjcyMjY1MjljM2EiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzY3Mjc4LCJleHAiOjE3NjY5NzIwNzh9.mRiuPLl9ILf0u_BGQ9EDLdQzFrTroqfU4exv3DPw_oo', '2025-12-23 01:34:39', 0, '2025-12-22 01:34:38', '189.32.60.21', '2025-12-22 01:34:38'),
('6c2ec71f-ea5c-4a38-a88b-1b7cbee2bfbd', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI4NjVkMTljOS0wNDI1LTQyNGMtODE2ZS1hMjkyNmFlYjRlMzIiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MjkzNTQxLCJleHAiOjE3NjY4OTgzNDF9.M-dkcVHYy4G8HzmrKLqzimGwChbAykG7wre-a5i91jU', '2025-12-22 05:05:41', 0, '2025-12-21 05:05:41', '143.105.25.172', '2025-12-21 05:05:41'),
('6c94f418-d9e0-4e0b-994b-a94e9d76ead1', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NjMwOTk0LCJleHAiOjE3NjcyMzU3OTR9.Y-spHCwMBxANrhB7bFZK5W9NK_zH3Ak_6SY8AbD9I0s', '2025-12-26 02:49:54', 1, '2025-12-25 02:49:54', '200.189.28.231', '2025-12-25 02:49:54'),
('6e4baa49-3d45-4f7e-8798-a6692d8cff59', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI4NjVkMTljOS0wNDI1LTQyNGMtODE2ZS1hMjkyNmFlYjRlMzIiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MTc2NTE3LCJleHAiOjE3NjY3ODEzMTd9.m6UVXxlMuXeZ0SkdoE4FoOAswJaTMRsaUXDGH5cYRbQ', '2025-12-20 20:35:18', 0, '2025-12-19 20:35:17', '143.105.25.217', '2025-12-19 20:35:17'),
('7aa6ed29-8f9f-4610-ba15-2dacfec7b609', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"5\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzUwODAzLCJleHAiOjE3NjY5NTU2MDN9.KEjf8fqXjpl0k6d_OeFpL2a76vBg9ux7xu891IJ4MHA', '2025-12-22 21:00:04', 0, '2025-12-21 21:00:03', '143.105.25.172', '2025-12-21 21:00:03'),
('7dba6fda-8f7f-43e1-a27a-bbc78c762a9a', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"3\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDQ1OTcyLCJleHAiOjE3NjcwNTA3NzJ9.WKyorTQCKWQ_JcnUQC8u-edvA9ps_PTFrV5NjrR_JFY', '2025-12-23 23:26:12', 0, '2025-12-22 23:26:12', '143.105.25.172', '2025-12-22 23:26:12'),
('7eb7e94f-615a-47ad-9846-f426cfa2287d', 'testeapp', '27cf98f9-cac8-4606-8fd8-a226566570e8', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"5\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIyN2NmOThmOS1jYWM4LTQ2MDYtOGZkOC1hMjI2NTY2NTcwZTgiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzUwNzE5LCJleHAiOjE3NjY5NTU1MTl9.sOD1CLgJH6Iu8yuzj0gzLr4REjnC9xawDTWRKBqGxtk', '2025-12-22 20:58:39', 1, '2025-12-21 20:58:39', '143.105.25.172', '2025-12-21 20:58:39'),
('7f19463a-8328-4142-bb57-0b0539265333', 'testeapp', 'b06e5359-2334-442a-961e-1cff59ecb37f', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJiMDZlNTM1OS0yMzM0LTQ0MmEtOTYxZS0xY2ZmNTllY2IzN2YiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzYyMjc4LCJleHAiOjE3NjY5NjcwNzh9.6fjQvoHL3dmtKDe8ePJv0bIpF9vkmag1rT5YztfY4YU', '2025-12-23 00:11:19', 1, '2025-12-22 00:11:18', '189.32.60.21', '2025-12-22 00:11:18'),
('8051dc91-980b-4f3c-9ecb-7c3813ca8141', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDU3MTI1LCJleHAiOjE3NjcwNjE5MjV9.Bct68BE-5Eqb10Uo0p53kutQE_xnDXKlRp1oveZDtKs', '2025-12-24 02:32:06', 0, '2025-12-23 02:32:05', '143.105.25.172', '2025-12-23 02:32:05'),
('8800f38c-36b0-430e-90c9-97113aacac3f', 'testeapp', 'c37cf667-4a70-4711-a558-7060d6783b7e', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJjMzdjZjY2Ny00YTcwLTQ3MTEtYTU1OC03MDYwZDY3ODNiN2UiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2Njc5MDIzLCJleHAiOjE3NjcyODM4MjN9.3FzJqbuKM_qvdzYyKNoY0G35CUkLYGodVOT0xpkkfso', '2025-12-26 16:10:24', 1, '2025-12-25 16:10:23', '148.222.197.67', '2025-12-25 16:10:23'),
('8a0de914-d95a-477b-aad8-93dfdcfbf5b2', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI4NjVkMTljOS0wNDI1LTQyNGMtODE2ZS1hMjkyNmFlYjRlMzIiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MjAwMDI4LCJleHAiOjE3NjY4MDQ4Mjh9.osVe1p4mUwLy0ujnCBGdOO2OQSt-RaghpjNq8Aceh5o', '2025-12-21 03:07:09', 0, '2025-12-20 03:07:08', '216.234.209.158', '2025-12-20 03:07:08'),
('903af5b9-7657-46e2-998c-21c7f90e17b9', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI4NjVkMTljOS0wNDI1LTQyNGMtODE2ZS1hMjkyNmFlYjRlMzIiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2Mjg5Nzg2LCJleHAiOjE3NjY4OTQ1ODZ9.zelp-7v0Napp6LUCUBn-PLG8NByRq1Vl0GM_sqCZnC4', '2025-12-22 04:03:06', 0, '2025-12-21 04:03:06', '143.105.25.172', '2025-12-21 04:03:06'),
('9a78244c-6a25-4601-8424-50546fee641f', 'testeapp', '53e4666a-abc3-46b4-a443-394c0cee10ae', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI1M2U0NjY2YS1hYmMzLTQ2YjQtYTQ0My0zOTRjMGNlZTEwYWUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDUyNzcxLCJleHAiOjE3NjcwNTc1NzF9.kkSLCFSYrBEsIe65DLGeo5wqSX1BjVBTJh_YxVDcVso', '2025-12-24 01:19:32', 1, '2025-12-23 01:19:31', '189.32.60.21', '2025-12-23 01:19:31'),
('9da9e7ff-f8f7-494c-86ac-86f4917cc35e', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxYTVhZjEzNy00YjQxLTRjZmEtYTNmMi1jZjcyMjY1MjljM2EiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDM0Mzc3LCJleHAiOjE3NjcwMzkxNzd9.GpA3RDrM1U8VqLqXKVxiHDj-IJCwWU_TJGmwckB1u7o', '2025-12-23 20:12:58', 0, '2025-12-22 20:12:57', '189.32.60.21', '2025-12-22 20:12:57'),
('a621abdc-52de-41a3-9b72-726c8adc84b4', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDQ2MzI4LCJleHAiOjE3NjcwNTExMjh9.dJz2BJSl1oMyFGhehHxr-fSkM100fQlZVHg7piL7dMo', '2025-12-23 23:32:08', 0, '2025-12-22 23:32:08', '143.105.25.172', '2025-12-22 23:32:08'),
('a80ef98e-d420-4b5a-a42d-cd20cb277787', 'testeapp', '0fb3bf36-bafc-4b1c-b492-df69342ff03b', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIwZmIzYmYzNi1iYWZjLTRiMWMtYjQ5Mi1kZjY5MzQyZmYwM2IiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzM4OTY0LCJleHAiOjE3NjY5NDM3NjR9.g5d0srpAW8jbYjdmJu7fP0GNyt0cTJH75azx8UqyfSw', '2025-12-22 17:42:44', 1, '2025-12-21 17:42:44', '186.205.22.217', '2025-12-21 17:42:44'),
('afd54ddb-0184-4e97-a016-3ce7409403e0', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"3\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxYTVhZjEzNy00YjQxLTRjZmEtYTNmMi1jZjcyMjY1MjljM2EiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzQzNzI4LCJleHAiOjE3NjY5NDg1Mjh9.00tRM43B965mWl_PbkwM9C1ip2ELYygzGR_K_T-n7Dw', '2025-12-22 19:02:09', 0, '2025-12-21 19:02:08', '189.32.60.21', '2025-12-21 19:02:08'),
('b78615b6-a890-421c-a3de-cb0b554401b3', 'testeapp', '213d11a7-9ce0-4679-859d-fc49dbc44bc1', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIyMTNkMTFhNy05Y2UwLTQ2NzktODU5ZC1mYzQ5ZGJjNDRiYzEiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzQ2NTg1LCJleHAiOjE3NjY5NTEzODV9.A5XEZpPbDP-iwAXc2oYSoczDcxH00FzcmUBmzzEFEuE', '2025-12-22 19:49:46', 1, '2025-12-21 19:49:45', '177.183.84.253', '2025-12-21 19:49:45'),
('b78bb662-eea2-470b-bdaa-93c66bf5cdcb', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDU3ODA1LCJleHAiOjE3NjcwNjI2MDV9.iwEwdiWVqYXv4lkQ1RbCmwKQpiXCgFYeiYRee76d6k8', '2025-12-24 02:43:25', 0, '2025-12-23 02:43:25', '143.105.25.172', '2025-12-23 02:43:25'),
('bd5efa7c-efb1-4ca8-b0b2-227e4beb4502', 'testeapp', '02238093-e386-440f-ac66-53138d5b248a', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIwMjIzODA5My1lMzg2LTQ0MGYtYWM2Ni01MzEzOGQ1YjI0OGEiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTk1NDkxLCJleHAiOjE3NjcyMDAyOTF9.pjBAmuekJe-EW4QHG_jFSes0GLwTVdbkvngYzE-j3d0', '2025-12-25 16:58:11', 1, '2025-12-24 16:58:11', '200.189.28.231', '2025-12-24 16:58:11'),
('bf162c0b-e5eb-45d8-8314-615f6a56d8ae', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NjA5Nzg3LCJleHAiOjE3NjcyMTQ1ODd9.fcD2NLf1fxwJUzw0z0O_Cx-9kNA30h4b3NhnY6u95vU', '2025-12-25 20:56:27', 0, '2025-12-24 20:56:27', '200.189.28.231', '2025-12-24 20:56:27'),
('c1661beb-ceb3-47e8-8bdb-4c979995e46d', 'testeapp', 'a76663eb-b465-45ed-b59e-f706e923635e', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"5\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJhNzY2NjNlYi1iNDY1LTQ1ZWQtYjU5ZS1mNzA2ZTkyMzYzNWUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzUyNTUxLCJleHAiOjE3NjY5NTczNTF9._8o2RnQ-WCLt_E2ZVQUeYgYtO0IVRb5xqmTt2b3EkT4', '2025-12-22 21:29:11', 1, '2025-12-21 21:29:11', '189.32.60.21', '2025-12-21 21:29:11'),
('c7931fdd-4134-4018-951e-f65617c83336', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDQxNDUwLCJleHAiOjE3NjcwNDYyNTB9.S52_Q0eIXh6ogSKJWXHlojAf-hi8CLsqZotXEBhEEgk', '2025-12-23 22:10:51', 0, '2025-12-22 22:10:50', '143.105.25.172', '2025-12-22 22:10:50'),
('c7ec7b24-2c53-43d9-8f52-5aea4e4ec9c2', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2Mjk1ODgwLCJleHAiOjE3NjY5MDA2ODB9.H32QWH_gJXUSfueA-_8eSKXCeKJuc__Nh1VrYKrNJr8', '2025-12-22 05:44:40', 0, '2025-12-21 05:44:40', '216.234.209.158', '2025-12-21 05:44:40'),
('c9b5c4d9-997b-4308-9502-2a48375d692d', 'testeapp', 'abd4c6fa-ebc9-4886-82ed-4019066ff2d9', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJhYmQ0YzZmYS1lYmM5LTQ4ODYtODJlZC00MDE5MDY2ZmYyZDkiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2Mjk2NTQxLCJleHAiOjE3NjY5MDEzNDF9.ZEsqFTveRKvPRaIJ3DYjOT7tz4t42h4gsjWNHYngpV4', '2025-12-22 05:55:42', 1, '2025-12-21 05:55:41', '216.234.209.158', '2025-12-21 05:55:41'),
('ca7af086-2ba7-485a-957b-070b12424adb', 'testeapp', 'ca63753f-d7b8-44f9-97ea-340fa0c2c80b', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJjYTYzNzUzZi1kN2I4LTQ0ZjktOTdlYS0zNDBmYTBjMmM4MGIiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NjM4NDIzLCJleHAiOjE3NjcyNDMyMjN9.sedCAh4HOXg4SfnmKmlioUeK3uHff2grOsvE47_JhjY', '2025-12-26 04:53:44', 1, '2025-12-25 04:53:43', '200.189.28.231', '2025-12-25 04:53:43'),
('d3a74d1e-637a-43d6-a723-0004b9bde4a1', 'testeapp', '063d93b8-78a0-43f3-a5ea-ff5ea9f8d8d8', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"3\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIwNjNkOTNiOC03OGEwLTQzZjMtYTVlYS1mZjVlYTlmOGQ4ZDgiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzQ5NTkxLCJleHAiOjE3NjY5NTQzOTF9.s-zrDMZp3F-WEImT12FA-rksqJ5sMXjFjyH0pE3MJ7U', '2025-12-22 20:39:52', 1, '2025-12-21 20:39:51', '189.32.60.21', '2025-12-21 20:39:51');
INSERT INTO `sessions` (`id`, `user_id`, `device_id`, `xtream_server_id`, `xtream_token`, `jwt_token`, `expires_at`, `is_active`, `last_activity`, `ip_address`, `created_at`) VALUES
('d8cadb7f-4631-4203-bd4e-f732aca924fe', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2Mjk1NjUzLCJleHAiOjE3NjY5MDA0NTN9.FjLD3j--9WHDK6vwF_E3ofuALbYPuTbXgbXYkX_IQFc', '2025-12-22 05:40:54', 0, '2025-12-21 05:40:53', '216.234.209.158', '2025-12-21 05:40:53'),
('dcdd42f2-d9a9-42f1-bcca-9ea57a165d56', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NjA5MDIwLCJleHAiOjE3NjcyMTM4MjB9.zXG8tJHciL36S1DemLifOGVD8XN5zR-QGN-moLK4AUg', '2025-12-25 20:43:41', 0, '2025-12-24 20:43:40', '200.189.28.231', '2025-12-24 20:43:40'),
('dd337150-6414-42a8-846a-91567080da04', 'testeapp', 'e3d7c4b0-6659-4911-8a76-ef3285525d9e', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJlM2Q3YzRiMC02NjU5LTQ5MTEtOGE3Ni1lZjMyODU1MjVkOWUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2Mjk5MTExLCJleHAiOjE3NjY5MDM5MTF9.8kWidvvy3JK0e2v9MuIZwaJ3CrUiuc8lrjiOu2uFaNc', '2025-12-22 06:38:31', 1, '2025-12-21 06:38:31', '216.234.209.158', '2025-12-21 06:38:31'),
('ddfc3939-d142-4ed8-b9b8-4220ef937b62', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTQ5OTUxLCJleHAiOjE3NjcxNTQ3NTF9.JSLrOrtGCxi5EIgkmaiHyUFmkx2GgEJh-vOu_DC2aw4', '2025-12-25 04:19:11', 0, '2025-12-24 04:19:11', '148.227.86.85', '2025-12-24 04:19:11'),
('ddfe7e44-557f-4e7c-a778-f64dceff7142', 'testeapp', '865d19c9-0425-424c-816e-a2926aeb4e32', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI4NjVkMTljOS0wNDI1LTQyNGMtODE2ZS1hMjkyNmFlYjRlMzIiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MTc4MTk5LCJleHAiOjE3NjY3ODI5OTl9.janXzRCAF5D4rFx2v50nHIvvZrrxTIU0zon_4NAByS0', '2025-12-20 21:03:20', 0, '2025-12-19 21:03:19', '143.105.25.217', '2025-12-19 21:03:19'),
('dfdc40e2-328a-477c-a933-fd932ba2fa52', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDQ2NDU3LCJleHAiOjE3NjcwNTEyNTd9.d5nV1CRfQwDiscc8-eb7ezCrLK6f3WxitHwnuRSkWwA', '2025-12-23 23:34:18', 0, '2025-12-22 23:34:17', '143.105.25.172', '2025-12-22 23:34:17'),
('e25118e5-c5a8-47e8-a0db-05dcb7f34f8b', 'testeapp', '30810ebe-1726-4ffb-9e46-c45e054a54cc', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIzMDgxMGViZS0xNzI2LTRmZmItOWU0Ni1jNDVlMDU0YTU0Y2MiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzAwMjU0LCJleHAiOjE3NjY5MDUwNTR9.mQXIERlbu9QkCZD0IC_2jSgmufaAOmkmlfVVco04boc', '2025-12-22 06:57:34', 1, '2025-12-21 06:57:34', '216.234.209.158', '2025-12-21 06:57:34'),
('e531a931-531c-4777-ab2f-44961bfec9df', 'testeapp', '8a9fe465-7a35-4bf0-b5c4-08b3996a7b95', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI4YTlmZTQ2NS03YTM1LTRiZjAtYjVjNC0wOGIzOTk2YTdiOTUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NzE3OTc4LCJleHAiOjE3NjczMjI3Nzh9.UWxy734qErgvQwSytht9Dk6_JjT8bR-cL1B9UaR4pEo', '2025-12-27 02:59:38', 1, '2025-12-26 02:59:38', '148.222.197.67', '2025-12-26 02:59:38'),
('e5aab3eb-eec5-49a3-b3a5-17597b7596e2', 'testeapp', '48b5f43b-0516-4c8f-96a6-fa95d97d4bc5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiI0OGI1ZjQzYi0wNTE2LTRjOGYtOTZhNi1mYTk1ZDk3ZDRiYzUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NzE3NzQ2LCJleHAiOjE3NjczMjI1NDZ9.1Hyn6u4lwFiv2uE_Y_3pbR20FpIL13KLJP57Y_QOd5k', '2025-12-27 02:55:47', 1, '2025-12-26 02:55:46', '148.222.197.67', '2025-12-26 02:55:46'),
('e60d95b5-eafc-4a0a-a513-39698a72ce9e', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"4\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzUyMDAwLCJleHAiOjE3NjY5NTY4MDB9.FmGCetXIw9--AKH2nw4oeMNQfOcs8uS1fIfyfcOdNXY', '2025-12-22 21:20:01', 0, '2025-12-21 21:20:00', '143.105.25.172', '2025-12-21 21:20:00'),
('e8ec6407-6a31-4d0c-8bcf-18f8bdafc7a8', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxYTVhZjEzNy00YjQxLTRjZmEtYTNmMi1jZjcyMjY1MjljM2EiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTg1NDE3LCJleHAiOjE3NjcxOTAyMTd9.EFlOOh4FazynD_MDvzehepRxTeybsV9idBgGjjLOSpM', '2025-12-25 14:10:18', 0, '2025-12-24 14:10:17', '189.32.60.21', '2025-12-24 14:10:17'),
('eb962a31-223f-4373-95b8-9401085853ae', 'testeapp', 'd75d225e-d1f2-4e4a-ba99-114f9119a1b5', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiJkNzVkMjI1ZS1kMWYyLTRlNGEtYmE5OS0xMTRmOTExOWExYjUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NjA3OTg3LCJleHAiOjE3NjcyMTI3ODd9.sfp6iArmtvsHNi0J1lxHrGDXe5MFUR3nVXk2WSqz_3Q', '2025-12-25 20:26:27', 0, '2025-12-24 20:26:27', '200.189.28.231', '2025-12-24 20:26:27'),
('f1ce3f0a-85d6-4763-ad01-d2d0fa5cd9af', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"5\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxYTVhZjEzNy00YjQxLTRjZmEtYTNmMi1jZjcyMjY1MjljM2EiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2MzQ5ODc4LCJleHAiOjE3NjY5NTQ2Nzh9.usHBPJzgy2NL-eDspvCEfsVgs14kdgtDhUMGKS_yFrc', '2025-12-22 20:44:38', 0, '2025-12-21 20:44:38', '189.32.60.21', '2025-12-21 20:44:38'),
('f40109c8-6958-4b3c-bd2e-e51d3911be6f', 'testeapp', '1a5af137-4b41-4cfa-a3f2-cf7226529c3a', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"1\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIxYTVhZjEzNy00YjQxLTRjZmEtYTNmMi1jZjcyMjY1MjljM2EiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NDU3ODE0LCJleHAiOjE3NjcwNjI2MTR9.Sd1a4zfi9DG8S4mwnl9hzdzPBD5rsB57v8hRvdwx-XA', '2025-12-24 02:43:35', 0, '2025-12-23 02:43:34', '189.32.60.21', '2025-12-23 02:43:34'),
('f644a83d-247c-470a-8be5-0a3bb57c32ca', 'testeapp', '2fc79354-2c61-4e2b-b52f-7dc537cd83be', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"2\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIyZmM3OTM1NC0yYzYxLTRlMmItYjUyZi03ZGM1MzdjZDgzYmUiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTI1MDUzLCJleHAiOjE3NjcxMjk4NTN9.N2f0VR1c4kTjVkf2QFeTr4ae4BN7_jlGP_Kh4uAI-R4', '2025-12-24 21:24:13', 1, '2025-12-23 21:24:13', '148.227.86.85', '2025-12-23 21:24:13'),
('f8fdf4bc-3e0d-4fd1-bfe9-48d21db95c16', 'testeapp', '385e4122-74cf-46ba-ae91-06f6bd4482c7', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIzODVlNDEyMi03NGNmLTQ2YmEtYWU5MS0wNmY2YmQ0NDgyYzciLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NTgwNTE4LCJleHAiOjE3NjcxODUzMTh9.aidaRXb-jutflgSehTNerIKYfiapvHb3y_3Rp-Q7cm8', '2025-12-25 12:48:39', 1, '2025-12-24 12:48:38', '189.32.60.21', '2025-12-24 12:48:38'),
('ffb4d349-1071-486d-9151-44b433871bdc', 'testeapp', '026608a7-2714-480c-822a-4e586abc1470', '9f6858b7-0921-4b03-be0a-49f29fef7c80', '{\"username\":\"testeapp\",\"password\":\"testeapp2024\",\"message\":\"_Seja bem vindo(a) ao melhor servidor do *Brasil* !_\",\"auth\":1,\"status\":\"Active\",\"exp_date\":\"2147483647\",\"is_trial\":\"0\",\"active_cons\":\"0\",\"created_at\":\"1762978695\",\"max_connections\":\"10\",\"allowed_output_formats\":[\"m3u8\",\"ts\",\"rtmp\"]}', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdGVhcHAiLCJkZXZpY2VfaWQiOiIwMjY2MDhhNy0yNzE0LTQ4MGMtODIyYS00ZTU4NmFiYzE0NzAiLCJ4dHJlYW1fc2VydmVyX2lkIjoiOWY2ODU4YjctMDkyMS00YjAzLWJlMGEtNDlmMjlmZWY3YzgwIiwiaWF0IjoxNzY2NzE4ODQwLCJleHAiOjE3NjczMjM2NDB9.QKylEForAVVw0C2i9LpyZFuScDt5Tgjol09GOvs8Ej4', '2025-12-27 03:14:00', 1, '2025-12-26 03:14:00', '148.222.197.67', '2025-12-26 03:14:00');

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_favorites`
--

CREATE TABLE `user_favorites` (
  `id` varchar(36) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  `content_type` enum('movie','series','live','radio') NOT NULL,
  `content_id` varchar(255) NOT NULL,
  `content_name` varchar(500) DEFAULT NULL,
  `content_poster` text,
  `added_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `user_favorites`
--

INSERT INTO `user_favorites` (`id`, `user_id`, `content_type`, `content_id`, `content_name`, `content_poster`, `added_at`) VALUES
('c9e3771c-c404-4abf-8fca-0e70950594a1', 'testeapp', 'series', '72183', 'Ruptura (2022) (2022)', 'https://iptv-webos-bk.kltoq7.easypanel.host/api/media/logo?url=http%3A%2F%2Flbvod.cdninfo.top%3A80%2Fimages%2F1CX9HZ1TpsR6jq_dGSnHkF7DaaYG-JnaH_5zbvTz1M5mB5g6BUIWNSoocDNYisyLiozQba7JhXnflwEgRrSwk-tYigTBwPJEtGiVDefCWBc.jpg', '2025-12-26 03:24:41');

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_watch_history`
--

CREATE TABLE `user_watch_history` (
  `id` varchar(36) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  `content_type` enum('live','movie','series','vod','radio') NOT NULL,
  `content_id` varchar(100) NOT NULL,
  `content_name` varchar(255) DEFAULT NULL,
  `content_poster` varchar(500) DEFAULT NULL,
  `watched_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `watch_duration` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_watch_progress`
--

CREATE TABLE `user_watch_progress` (
  `id` varchar(36) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  `content_type` enum('live','movie','series','vod') NOT NULL DEFAULT 'vod',
  `content_id` varchar(100) NOT NULL,
  `content_name` varchar(255) DEFAULT NULL,
  `content_poster` varchar(500) DEFAULT NULL,
  `current_time` int DEFAULT '0',
  `duration` int DEFAULT '0',
  `percentage` decimal(5,2) DEFAULT '0.00',
  `episode_id` varchar(100) DEFAULT NULL,
  `season_num` int DEFAULT NULL,
  `episode_num` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `watch_progress`
--

CREATE TABLE `watch_progress` (
  `id` varchar(36) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  `content_type` enum('movie','series','live') NOT NULL,
  `content_id` varchar(255) NOT NULL,
  `content_name` varchar(500) DEFAULT NULL,
  `content_poster` text,
  `watch_position` int NOT NULL DEFAULT '0',
  `total_duration` int NOT NULL DEFAULT '0',
  `progress_percent` decimal(5,2) DEFAULT '0.00',
  `last_watched` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `watch_progress`
--

INSERT INTO `watch_progress` (`id`, `user_id`, `content_type`, `content_id`, `content_name`, `content_poster`, `watch_position`, `total_duration`, `progress_percent`, `last_watched`) VALUES
('07ade637-bd65-4895-9876-de2ca8acb76a', 'testeapp', 'movie', '4204122', 'Batman e Arlequina: Pancadas e Risadas', 'https://image.tmdb.org/t/p/w400/caxUCH1LbLTgmBRy4mZz2SkZYz4.jpg', 35, 4449, 0.78, '2025-12-22 01:15:00'),
('5616ac92-f11f-4182-b5c5-a1dcafb1d1fe', 'testeapp', 'movie', '4532220', 'Morra, Amor', 'https://iptv-webos-bk.kltoq7.easypanel.host/api/media/logo?url=https%3A%2F%2Fimage.tmdb.org%2Ft%2Fp%2Fw600_and_h900_bestv2%2FfROIhakCWyWX6Jb6Y4fF5fUoXM6.jpg', 2302, 7163, 32.13, '2025-12-24 05:46:33'),
('6373cea5-326c-48fc-8061-8ac61effc7cd', 'testeapp', 'movie', '4231556', 'Good News', 'https://image.tmdb.org/t/p/w600_and_h900_bestv2/kc09qEaxC1dyyJtkBIx4hgFqng3.jpg', 18, 8332, 0.21, '2025-12-22 00:25:21'),
('776a3903-8980-473c-b4f3-9f1ef6003e26', '79S4XeAQkb', 'movie', '314469', 'Wicked [L]', 'https://iptv-webos-bk.kltoq7.easypanel.host/api/media/logo?url=http%3A%2F%2Ffile.gstaticontent.com%2F%2Ft%2Fp%2Fw600_and_h900_bestv2%2FqcaKkLwIXCAxJtpetVYHniCvLZj.jpg', 35, 9611, 0.36, '2025-12-26 04:27:11'),
('9351af82-15c9-426d-9df5-ea93b6e81f08', '79S4XeAQkb', 'movie', '317304', 'O Brutalista [L]', 'https://iptv-webos-bk.kltoq7.easypanel.host/api/media/logo?url=http%3A%2F%2Ffile.gstaticontent.com%2F%2Ft%2Fp%2Fw600_and_h900_bestv2%2FtsVRsCGJ4bZG1xWfQkUgt71ystL.jpg', 24, 12146, 0.20, '2025-12-26 04:27:52'),
('9f081fa4-227e-42f0-b144-bda941baf484', 'testeapp', 'series', '3970719', 'Destino Paranormal: Top 10 - S01E03 - Top 10: Atividade Poltergeist', '', 704, 2492, 28.26, '2025-12-21 23:08:28'),
('a2c335e6-c61a-4acc-a9ee-698eb1a41c29', 'testeapp', 'movie', '4532766', 'Truque de Mestre: O 3° Ato', 'https://iptv-webos-bk.kltoq7.easypanel.host/api/media/logo?url=https%3A%2F%2Fimage.tmdb.org%2Ft%2Fp%2Fw600_and_h900_bestv2%2FxUddC5HTjMWmClD007QBWR0BLHY.jpg', 424, 6776, 6.26, '2025-12-24 17:42:35'),
('b7facc87-9f09-487d-97c5-fc40b70d116c', 'testeapp', 'movie', '4231551', 'Fall Is a Good Time to Die', 'https://image.tmdb.org/t/p/w600_and_h900_bestv2/qmO97T9HWpLgQio7cPd6LcIzMe9.jpg', 76, 5481, 1.39, '2025-12-22 22:28:41'),
('bc63ae54-413c-4fff-a8fb-9d2857ddf302', 'testeapp', 'movie', '4351133', 'Avatar: Fogo e Cinzas (2025)', 'https://image.tmdb.org/t/p/w600_and_h900_bestv2/m0Wx79hH2mfIp8G4eKFtb4awolB.jpg', 23, 11457, 0.20, '2025-12-23 00:53:56'),
('da5dc0fe-5dcb-45b8-b55d-6f8e33f1b363', 'testeapp', 'movie', '4204524', 'Baby Ruby', 'https://image.tmdb.org/t/p/w400/xsQyj1RWeKYafKaDRDfA3x5IVcZ.jpg', 64, 5656, 1.12, '2025-12-22 01:19:02'),
('e7d015f1-be33-4107-bc8c-597c8aa2229a', 'testeapp', 'movie', '4231552', 'Pluto', 'https://image.tmdb.org/t/p/w600_and_h900_bestv2/nwIXvb1D2AXbeTxtk8ZdlqbHguZ.jpg', 120, 778, 15.38, '2025-12-22 22:57:03'),
('fc18a7a1-06d9-4c7b-ae7b-eb0ef83d98a3', 'testeapp', 'movie', '4231916', 'O Maravilhoso Mágico de Oz - Parte 1', 'https://image.tmdb.org/t/p/w600_and_h900_bestv2/s4pK8Cpna56SbYbmFGgKyBvLj7A.jpg', 19, 5860, 0.33, '2025-12-22 01:21:16'),
('ff7be545-493c-4b2f-8533-56f37b81f15a', 'testeapp', 'series', '3970718', 'Destino Paranormal: Top 10 - S01E02 - Top 10: Possessões Assustadoras', '', 184, 2477, 7.43, '2025-12-21 23:07:56');

-- --------------------------------------------------------

--
-- Estrutura para tabela `xtream_servers`
--

CREATE TABLE `xtream_servers` (
  `id` varchar(36) NOT NULL,
  `name` varchar(255) NOT NULL,
  `url` varchar(1024) NOT NULL,
  `server_code` varchar(20) DEFAULT NULL,
  `test_username` varchar(255) DEFAULT NULL,
  `test_password` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive','error') NOT NULL DEFAULT 'active',
  `description` text,
  `last_health_check` datetime DEFAULT NULL,
  `health_status` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `xtream_servers`
--

INSERT INTO `xtream_servers` (`id`, `name`, `url`, `server_code`, `test_username`, `test_password`, `status`, `description`, `last_health_check`, `health_status`, `created_at`, `updated_at`) VALUES
('900197e0-970a-4cc4-b940-c4454541183d', 'TESTE 2', 'http://raptorplay.top', '4545', 'testeapp', 'testeapp2024', 'active', '', '2025-12-26 04:14:12', 1, '2025-12-21 19:56:39', '2025-12-26 04:14:12'),
('9edb41af-c6a9-4686-abb7-c7214b6a1f87', 'TESTE', 'http://cdn.prov.top', '100', 'testeapp', 'testeapp2024', 'active', '', '2025-12-24 22:47:28', 1, '2025-12-21 19:30:48', '2025-12-24 22:47:28'),
('9f6858b7-0921-4b03-be0a-49f29fef7c80', 'LIVE CINEBR', 'http://livecinebr.top', '00180', 'testeapp', 'testeapp2024', 'active', '', '2025-12-25 19:43:39', 1, '2025-12-19 20:10:39', '2025-12-25 19:43:39'),
('c0ab2dcb-5593-4f01-9d28-b4b42adf8533', 'CLUB', 'http://linuxnovo1.com:80', '1010', '79S4XeAQkb', '5893BHXWcwgc', 'active', NULL, '2025-12-26 04:14:19', 1, '2025-12-25 15:14:20', '2025-12-26 04:14:19');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `activation_codes`
--
ALTER TABLE `activation_codes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_code` (`code`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_expiration` (`expiration_date`),
  ADD KEY `xtream_server_id` (`xtream_server_id`);

--
-- Índices de tabela `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `app_settings`
--
ALTER TABLE `app_settings`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_event_type` (`event_type`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Índices de tabela `continue_watching`
--
ALTER TABLE `continue_watching`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_session` (`session_id`);

--
-- Índices de tabela `devices`
--
ALTER TABLE `devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `device_key` (`device_key`),
  ADD KEY `idx_device_key` (`device_key`),
  ADD KEY `idx_status` (`status`);

--
-- Índices de tabela `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_session` (`session_id`);

--
-- Índices de tabela `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_device` (`device_id`),
  ADD KEY `idx_is_active` (`is_active`),
  ADD KEY `idx_server` (`xtream_server_id`);

--
-- Índices de tabela `user_favorites`
--
ALTER TABLE `user_favorites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_favorite` (`user_id`,`content_type`,`content_id`),
  ADD KEY `idx_user_favorites` (`user_id`);

--
-- Índices de tabela `user_watch_history`
--
ALTER TABLE `user_watch_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_watched_at` (`watched_at`);

--
-- Índices de tabela `user_watch_progress`
--
ALTER TABLE `user_watch_progress`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_content_type` (`content_type`),
  ADD KEY `idx_updated_at` (`updated_at`);

--
-- Índices de tabela `watch_progress`
--
ALTER TABLE `watch_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_progress` (`user_id`,`content_type`,`content_id`),
  ADD KEY `idx_user_progress` (`user_id`);

--
-- Índices de tabela `xtream_servers`
--
ALTER TABLE `xtream_servers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `server_code` (`server_code`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_server_code` (`server_code`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `activation_codes`
--
ALTER TABLE `activation_codes`
  ADD CONSTRAINT `activation_codes_ibfk_1` FOREIGN KEY (`xtream_server_id`) REFERENCES `xtream_servers` (`id`);

--
-- Restrições para tabelas `continue_watching`
--
ALTER TABLE `continue_watching`
  ADD CONSTRAINT `continue_watching_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `sessions` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `sessions` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `sessions`
--
ALTER TABLE `sessions`
  ADD CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`device_id`) REFERENCES `devices` (`id`),
  ADD CONSTRAINT `sessions_ibfk_2` FOREIGN KEY (`xtream_server_id`) REFERENCES `xtream_servers` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
