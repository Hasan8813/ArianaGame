-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               13.0.2-MariaDB - MariaDB Server
-- Server OS:                    Win64
-- HeidiSQL Version:             12.20.0.7320
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.access_tokens
CREATE TABLE IF NOT EXISTS `access_tokens` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `token` varchar(40) NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `last_activity_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `type` varchar(100) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `last_ip_address` varchar(45) DEFAULT NULL,
  `last_user_agent` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `access_tokens_token_unique` (`token`),
  KEY `access_tokens_user_id_foreign` (`user_id`),
  KEY `access_tokens_type_index` (`type`),
  CONSTRAINT `access_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.access_tokens: ~5 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.api_keys
CREATE TABLE IF NOT EXISTS `api_keys` (
  `key` varchar(100) NOT NULL,
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `allowed_ips` varchar(255) DEFAULT NULL,
  `scopes` varchar(255) DEFAULT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `last_activity_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `api_keys_key_unique` (`key`),
  KEY `api_keys_user_id_foreign` (`user_id`),
  CONSTRAINT `api_keys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.api_keys: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.asset_revisions
CREATE TABLE IF NOT EXISTS `asset_revisions` (
  `file` varchar(255) NOT NULL,
  `revision` varchar(32) NOT NULL,
  PRIMARY KEY (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.asset_revisions: ~44 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_ai_conversations
CREATE TABLE IF NOT EXISTS `canela_ai_conversations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `persona` varchar(50) DEFAULT NULL,
  `message_count` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `canela_ai_conversations_user_id_updated_at_index` (`user_id`,`updated_at`),
  CONSTRAINT `canela_ai_conversations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_ai_conversations: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_ai_embeddings
CREATE TABLE IF NOT EXISTS `canela_ai_embeddings` (
  `discussion_id` int(10) unsigned NOT NULL,
  `model` varchar(100) NOT NULL,
  `digest` char(40) NOT NULL,
  `vector` mediumtext NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`discussion_id`),
  CONSTRAINT `canela_ai_embeddings_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_ai_embeddings: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_ai_messages
CREATE TABLE IF NOT EXISTS `canela_ai_messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `conversation_id` int(10) unsigned NOT NULL,
  `role` varchar(20) NOT NULL,
  `content` mediumtext NOT NULL,
  `tools` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tools`)),
  `model` varchar(100) DEFAULT NULL,
  `input_tokens` int(10) unsigned NOT NULL DEFAULT 0,
  `output_tokens` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `canela_ai_messages_conversation_id_id_index` (`conversation_id`,`id`),
  CONSTRAINT `canela_ai_messages_conversation_id_foreign` FOREIGN KEY (`conversation_id`) REFERENCES `canela_ai_conversations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_ai_messages: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_ai_page_translations
CREATE TABLE IF NOT EXISTS `canela_ai_page_translations` (
  `source` varchar(40) NOT NULL,
  `locale` varchar(16) NOT NULL,
  `source_locale` varchar(16) NOT NULL,
  `title` varchar(255) NOT NULL,
  `html` mediumtext NOT NULL,
  `source_hash` char(40) NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`source`,`locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_ai_page_translations: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_ai_post_locales
CREATE TABLE IF NOT EXISTS `canela_ai_post_locales` (
  `post_id` int(10) unsigned NOT NULL,
  `locale` varchar(16) NOT NULL,
  `source` varchar(10) NOT NULL,
  `source_hash` char(40) NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`post_id`),
  CONSTRAINT `canela_ai_post_locales_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_ai_post_locales: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_ai_post_translations
CREATE TABLE IF NOT EXISTS `canela_ai_post_translations` (
  `post_id` int(10) unsigned NOT NULL,
  `locale` varchar(16) NOT NULL,
  `source_locale` varchar(16) NOT NULL,
  `content_html` mediumtext NOT NULL,
  `source_hash` char(40) NOT NULL,
  `model` varchar(100) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`post_id`,`locale`),
  CONSTRAINT `canela_ai_post_translations_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_ai_post_translations: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_ai_summaries
CREATE TABLE IF NOT EXISTS `canela_ai_summaries` (
  `discussion_id` int(10) unsigned NOT NULL,
  `summary` text DEFAULT NULL,
  `summary_post_number` int(10) unsigned DEFAULT NULL,
  `summary_post_count` int(10) unsigned DEFAULT NULL,
  `summary_model` varchar(100) DEFAULT NULL,
  `summary_updated_at` datetime DEFAULT NULL,
  `gist` varchar(500) DEFAULT NULL,
  `gist_post_number` int(10) unsigned DEFAULT NULL,
  `gist_updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`discussion_id`),
  CONSTRAINT `canela_ai_summaries_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_ai_summaries: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_ai_title_translations
CREATE TABLE IF NOT EXISTS `canela_ai_title_translations` (
  `discussion_id` int(10) unsigned NOT NULL,
  `locale` varchar(16) NOT NULL,
  `source_locale` varchar(16) NOT NULL,
  `title` varchar(255) NOT NULL,
  `source_hash` char(40) NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`discussion_id`,`locale`),
  CONSTRAINT `canela_ai_title_translations_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_ai_title_translations: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_ai_translation_usage
CREATE TABLE IF NOT EXISTS `canela_ai_translation_usage` (
  `day` date NOT NULL,
  `requests` int(10) unsigned NOT NULL DEFAULT 0,
  `input_tokens` int(10) unsigned NOT NULL DEFAULT 0,
  `output_tokens` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`day`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_ai_translation_usage: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_ai_usage
CREATE TABLE IF NOT EXISTS `canela_ai_usage` (
  `user_id` int(10) unsigned NOT NULL,
  `day` date NOT NULL,
  `requests` int(10) unsigned NOT NULL DEFAULT 0,
  `input_tokens` bigint(20) unsigned NOT NULL DEFAULT 0,
  `output_tokens` bigint(20) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_id`,`day`),
  CONSTRAINT `canela_ai_usage_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_ai_usage: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_assistant_pending
CREATE TABLE IF NOT EXISTS `canela_assistant_pending` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `discussion_id` int(10) unsigned NOT NULL,
  `actor_id` int(10) unsigned NOT NULL,
  `post_id` int(10) unsigned DEFAULT NULL,
  `due_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `canela_assistant_pending_discussion_id_foreign` (`discussion_id`),
  KEY `canela_assistant_pending_actor_id_foreign` (`actor_id`),
  KEY `canela_assistant_pending_due_at_index` (`due_at`),
  CONSTRAINT `canela_assistant_pending_actor_id_foreign` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_assistant_pending_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_assistant_pending: ~0 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_badge_groupings
CREATE TABLE IF NOT EXISTS `canela_badge_groupings` (
  `code` varchar(16) NOT NULL,
  `name` varchar(100) NOT NULL,
  `position` smallint(5) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_badge_groupings: ~5 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_badge_types
CREATE TABLE IF NOT EXISTS `canela_badge_types` (
  `code` varchar(16) NOT NULL,
  `name` varchar(100) NOT NULL,
  `position` smallint(5) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_badge_types: ~3 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_badges
CREATE TABLE IF NOT EXISTS `canela_badges` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `long_description` text DEFAULT NULL,
  `icon` varchar(100) NOT NULL DEFAULT 'fas fa-certificate',
  `type` varchar(10) NOT NULL DEFAULT 'bronze',
  `grouping` varchar(30) NOT NULL DEFAULT 'other',
  `position` int(10) unsigned NOT NULL DEFAULT 0,
  `multiple_grant` tinyint(1) NOT NULL DEFAULT 0,
  `enabled` tinyint(1) NOT NULL DEFAULT 1,
  `listable` tinyint(1) NOT NULL DEFAULT 1,
  `system` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `allow_title` tinyint(1) NOT NULL DEFAULT 0,
  `manual_grant` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_badges_slug_unique` (`slug`),
  KEY `canela_badges_enabled_listable_index` (`enabled`,`listable`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_badges: ~34 rows (approximately)

-- Dumping database structure for flarum
CREATE DATABASE IF NOT EXISTS `flarum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `flarum`;

-- Dumping structure for table flarum.canela_bookmarks
