/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 100414
 Source Host           : localhost:3306
 Source Schema         : hyperhire_test

 Target Server Type    : MySQL
 Target Server Version : 100414
 File Encoding         : 65001

 Date: 05/12/2025 18:20:25
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cache
-- ----------------------------
DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache`  (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for cache_locks
-- ----------------------------
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks`  (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for failed_jobs
-- ----------------------------
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp(0) NOT NULL DEFAULT current_timestamp(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `failed_jobs_uuid_unique`(`uuid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for job_batches
-- ----------------------------
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches`  (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `cancelled_at` int(11) NULL DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for jobs
-- ----------------------------
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED NULL DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `jobs_queue_index`(`queue`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for likes
-- ----------------------------
DROP TABLE IF EXISTS `likes`;
CREATE TABLE `likes`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `person_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('like','dislike') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'like',
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `likes_user_id_person_id_unique`(`user_id`, `person_id`) USING BTREE,
  INDEX `likes_person_id_foreign`(`person_id`) USING BTREE,
  CONSTRAINT `likes_person_id_foreign` FOREIGN KEY (`person_id`) REFERENCES `persons` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `likes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of likes
-- ----------------------------
INSERT INTO `likes` VALUES (1, 1, 5, 'like', '2025-12-05 10:51:46', '2025-12-05 10:51:46');

-- ----------------------------
-- Table structure for migrations
-- ----------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 86 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of migrations
-- ----------------------------
INSERT INTO `migrations` VALUES (79, '0001_01_01_000000_create_users_table', 1);
INSERT INTO `migrations` VALUES (80, '0001_01_01_000001_create_cache_table', 1);
INSERT INTO `migrations` VALUES (81, '0001_01_01_000002_create_jobs_table', 1);
INSERT INTO `migrations` VALUES (82, '2025_11_01_175743_create_personal_access_tokens_table', 1);
INSERT INTO `migrations` VALUES (83, '2025_11_02_125950_create_tasks_table', 1);
INSERT INTO `migrations` VALUES (84, '2025_12_05_070636_create_persons_table', 1);
INSERT INTO `migrations` VALUES (85, '2025_12_05_071003_create_likes_table', 1);

-- ----------------------------
-- Table structure for password_reset_tokens
-- ----------------------------
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens`  (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`email`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for personal_access_tokens
-- ----------------------------
DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE `personal_access_tokens`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `last_used_at` timestamp(0) NULL DEFAULT NULL,
  `expires_at` timestamp(0) NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `personal_access_tokens_token_unique`(`token`) USING BTREE,
  INDEX `personal_access_tokens_tokenable_type_tokenable_id_index`(`tokenable_type`, `tokenable_id`) USING BTREE,
  INDEX `personal_access_tokens_expires_at_index`(`expires_at`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for persons
-- ----------------------------
DROP TABLE IF EXISTS `persons`;
CREATE TABLE `persons`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` tinyint(4) NOT NULL,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `like_count` int(11) NOT NULL DEFAULT 0,
  `dislike_count` int(11) NOT NULL DEFAULT 0,
  `notified` enum('true','false') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `persons_user_id_foreign`(`user_id`) USING BTREE,
  CONSTRAINT `persons_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of persons
-- ----------------------------
INSERT INTO `persons` VALUES (1, 1, 'John Doe', 28, NULL, 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop', 'New York, USA', 40, 3, 'false', '2025-12-05 10:32:37', '2025-12-05 10:32:37');
INSERT INTO `persons` VALUES (2, 2, 'Jane Smith', 25, NULL, 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=400&h=400&fit=crop', 'Los Angeles, USA', 40, 2, 'false', '2025-12-05 10:32:37', '2025-12-05 10:32:37');
INSERT INTO `persons` VALUES (3, 3, 'Alex Johnson', 32, NULL, 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400&h=400&fit=crop', 'San Francisco, USA', 40, 5, 'false', '2025-12-05 10:32:37', '2025-12-05 10:32:37');
INSERT INTO `persons` VALUES (4, 4, 'Emily Wilson', 29, NULL, 'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=400&h=400&fit=crop', 'Chicago, USA', 40, 4, 'false', '2025-12-05 10:32:37', '2025-12-05 10:32:37');
INSERT INTO `persons` VALUES (5, 5, 'Michael Brown', 35, NULL, 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&h=400&fit=crop', 'Miami, USA', 41, 7, 'false', '2025-12-05 10:32:37', '2025-12-05 10:51:46');
INSERT INTO `persons` VALUES (6, 6, 'Herbert Rath', 34, NULL, 'https://picsum.photos/400/400?random=6', 'New York, USA', 40, 10, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (7, 7, 'Adrian Graham', 35, NULL, 'https://picsum.photos/400/400?random=7', 'Hong Kong', 40, 14, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (8, 8, 'Ms. Mina Prohaska', 31, NULL, 'https://picsum.photos/400/400?random=8', 'Singapore', 40, 17, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (9, 9, 'Stacy Torphy', 52, NULL, 'https://picsum.photos/400/400?random=9', 'Sydney, Australia', 40, 14, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (10, 10, 'Prof. Monica Spencer DVM', 25, NULL, 'https://picsum.photos/400/400?random=10', 'Hong Kong', 40, 11, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (11, 11, 'Boris Lindgren', 56, NULL, 'https://picsum.photos/400/400?random=11', 'Sydney, Australia', 40, 3, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (12, 12, 'Damian Mitchell', 37, NULL, 'https://picsum.photos/400/400?random=12', 'Houston, USA', 40, 10, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (13, 13, 'Kirstin Muller', 48, NULL, 'https://picsum.photos/400/400?random=13', 'Hong Kong', 40, 7, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (14, 14, 'Aurelie Bergstrom', 53, NULL, 'https://picsum.photos/400/400?random=14', 'Houston, USA', 40, 0, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (15, 15, 'Ms. Alta Von II', 56, NULL, 'https://picsum.photos/400/400?random=15', 'Tokyo, Japan', 40, 6, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (16, 16, 'Fatima Gutkowski', 60, NULL, 'https://picsum.photos/400/400?random=16', 'Tokyo, Japan', 40, 15, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (17, 17, 'Georgianna Armstrong', 45, NULL, 'https://picsum.photos/400/400?random=17', 'London, UK', 40, 20, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (18, 18, 'Peter Koss', 58, NULL, 'https://picsum.photos/400/400?random=18', 'Toronto, Canada', 52, 10, 'true', '2025-12-05 10:32:38', '2025-12-05 10:34:13');
INSERT INTO `persons` VALUES (19, 19, 'Kiara Keebler', 56, NULL, 'https://picsum.photos/400/400?random=19', 'Berlin, Germany', 52, 20, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `persons` VALUES (20, 20, 'Eloy Gutkowski', 19, NULL, 'https://picsum.photos/400/400?random=20', 'Paris, France', 52, 15, 'false', '2025-12-05 10:32:38', '2025-12-05 10:32:38');

-- ----------------------------
-- Table structure for sessions
-- ----------------------------
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions`  (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `sessions_user_id_index`(`user_id`) USING BTREE,
  INDEX `sessions_last_activity_index`(`last_activity`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for tasks
-- ----------------------------
DROP TABLE IF EXISTS `tasks`;
CREATE TABLE `tasks`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `status` enum('pending','in_progress','completed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp(0) NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `users_email_unique`(`email`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'John Doe', 'john@example.com', NULL, '$2y$12$RdmROYn73uSZzzrR5m.wM.eSL4SN5AahmQ5zCKKXWbDlhrboOnY8W', NULL, '2025-12-05 10:32:37', '2025-12-05 10:32:37');
INSERT INTO `users` VALUES (2, 'Jane Smith', 'jane@example.com', NULL, '$2y$12$gwOTMnJeG9vFSHPZliE4iuxbst2fnm2lV6eu7wtsAIQx16ZLHnrma', NULL, '2025-12-05 10:32:37', '2025-12-05 10:32:37');
INSERT INTO `users` VALUES (3, 'Alex Johnson', 'alex@example.com', NULL, '$2y$12$sdlaqXgoSRWwqylMvK1QF.8fIJ4GUX9SI0z2enIXexuFgfwCcNqnW', NULL, '2025-12-05 10:32:37', '2025-12-05 10:32:37');
INSERT INTO `users` VALUES (4, 'Emily Wilson', 'emily@example.com', NULL, '$2y$12$uqit61JmSNVJAB0atsykYuFC7RJu1hVcU5ToFa/SDhMyATGMOduGy', NULL, '2025-12-05 10:32:37', '2025-12-05 10:32:37');
INSERT INTO `users` VALUES (5, 'Michael Brown', 'michael@example.com', NULL, '$2y$12$XLRkN7ruJDttSucD7hNov.Z4Kvi/hPZvuEJQ25pTnTkKKFUIvgyWS', NULL, '2025-12-05 10:32:37', '2025-12-05 10:32:37');
INSERT INTO `users` VALUES (6, 'Herbert Rath', 'hallie48@example.org', '2025-12-05 10:32:37', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', 'VsiGz25x0C', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (7, 'Adrian Graham', 'lmoore@example.net', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', 'dtNrbUeV2x', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (8, 'Ms. Mina Prohaska', 'gus41@example.org', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', 'Bav7fS8pZa', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (9, 'Stacy Torphy', 'eugenia75@example.net', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', 'a4RFOzL0RR', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (10, 'Prof. Monica Spencer DVM', 'carlo.mcglynn@example.com', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', 'COKE1dYo3G', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (11, 'Boris Lindgren', 'patience95@example.org', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', 'Ji2oj97O1Y', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (12, 'Damian Mitchell', 'konopelski.carlie@example.org', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', 'kgT9Gi8AY3', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (13, 'Kirstin Muller', 'tracy.oberbrunner@example.org', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', 'fI2YlgMqGX', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (14, 'Aurelie Bergstrom', 'schmitt.verna@example.net', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', '72tnmvwT5g', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (15, 'Ms. Alta Von II', 'breana05@example.org', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', '0n8HPYG5jS', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (16, 'Fatima Gutkowski', 'natalia68@example.net', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', '3xEHX0v7yl', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (17, 'Georgianna Armstrong', 'kian.hettinger@example.com', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', 'igsaxmlNCc', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (18, 'Peter Koss', 'cecilia53@example.org', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', '70GteFbFSW', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (19, 'Kiara Keebler', 'audrey00@example.com', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', 'weJcBjgDab', '2025-12-05 10:32:38', '2025-12-05 10:32:38');
INSERT INTO `users` VALUES (20, 'Eloy Gutkowski', 'arturo88@example.com', '2025-12-05 10:32:38', '$2y$12$8qwsJbu7dQ1SXheIyhv8pufHROLWa/YJlXXQ8/N.CLQdywpt/VpdS', 'GsL0qYDIhC', '2025-12-05 10:32:38', '2025-12-05 10:32:38');

SET FOREIGN_KEY_CHECKS = 1;
