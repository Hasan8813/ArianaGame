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

-- Dumping data for table flarum.access_tokens: ~4 rows (approximately)
INSERT INTO `access_tokens` (`id`, `token`, `user_id`, `last_activity_at`, `created_at`, `type`, `title`, `last_ip_address`, `last_user_agent`) VALUES
	(9, 'zSGHFuOIQd0MrXcCOk0G1WhcnUXNPNe4PLKrklrZ', 1, '2026-12-14 18:21:26', '2026-12-14 13:58:24', 'session_remember', NULL, '18.221.71.214', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0'),
	(11, '2lkepIOvPLoBuvU6GYAO2U7wMf8usKx7ozFFnrEn', 3, '2026-12-14 16:16:29', '2026-12-14 16:09:33', 'session_remember', NULL, '2.147.33.16', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36'),
	(16, 'YLA1K7povDBsen4UO1t6YTpLwNnGxyIw27Tq2BXa', 1, '2026-12-15 15:40:54', '2026-12-15 13:26:08', 'session', NULL, '52.14.30.5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0'),
	(19, '9phwaLr2tafO1ZrBK9MSkdTxdAzYtCxwzgXxToRC', 4, '2026-12-15 14:53:28', '2026-12-15 14:53:28', 'session', NULL, '2.147.56.246', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Mobile Safari/537.36 EdgA/157.0.0.0'),
	(20, 'tlSeX7lcxEZX6mESbeuCAIwW01DMi8xSMirQXzLD', 1, '2026-12-15 17:03:55', '2026-12-15 15:31:16', 'session', NULL, '2.147.56.246', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36');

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

-- Dumping structure for table flarum.asset_revisions
CREATE TABLE IF NOT EXISTS `asset_revisions` (
  `file` varchar(255) NOT NULL,
  `revision` varchar(32) NOT NULL,
  PRIMARY KEY (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.asset_revisions: ~44 rows (approximately)
INSERT INTO `asset_revisions` (`file`, `revision`) VALUES
	('admin-en.css', 'empty'),
	('admin-en.js', '9f8d080f'),
	('admin-fa.css', 'empty'),
	('admin-fa.js', 'c81b07ba'),
	('admin.css', 'a347ce4e'),
	('admin.js', '2e0a9a9d'),
	('common-en.css', 'empty'),
	('common-en.js', 'empty'),
	('common-fa.css', 'empty'),
	('common-fa.js', 'empty'),
	('common.css', 'empty'),
	('common.js', 'empty'),
	('forum-en.css', 'empty'),
	('forum-en.js', '926d4fb6'),
	('forum-fa.css', 'empty'),
	('forum-fa.js', '1f8d0dd3'),
	('forum.css', '5dfe8df8'),
	('forum.js', '65518948'),
	('js\\core\\admin\\components/FailedJobsModal.js', 'd7edfd11'),
	('js\\core\\admin\\components/FontAwesomePreviewModal.js', '89bc712d'),
	('js\\core\\admin\\components/ResetExtensionSettingsModal.js', '2da46eff'),
	('js\\core\\admin\\utils/loadSortable.js', '46dc85f6'),
	('js\\core\\common\\components/EditUserModal.js', '9e26d12e'),
	('js\\core\\common\\components/SearchModal.js', '758e3a85'),
	('js\\core\\forum\\components/Composer.js', '8463bdef'),
	('js\\core\\forum\\components/DiscussionComposer.js', 'd1b704b2'),
	('js\\core\\forum\\components/DiscussionsUserPage.js', 'b4d5916a'),
	('js\\core\\forum\\components/EditPostComposer.js', 'eac5a8fb'),
	('js\\core\\forum\\components/LogInModal.js', 'd0bd99f6'),
	('js\\core\\forum\\components/NotificationsPage.js', '8093f502'),
	('js\\core\\forum\\components/PostStream.js', 'a70675ba'),
	('js\\core\\forum\\components/PostStreamScrubber.js', '5cfb9c8d'),
	('js\\core\\forum\\components/ReplyComposer.js', '577b2ab6'),
	('js\\core\\forum\\components/SettingsPage.js', '8b51f388'),
	('js\\core\\forum\\components/SignUpModal.js', 'f3b6bf07'),
	('js\\core\\forum\\components/UserSecurityPage.js', '002ef63a'),
	('js\\ernestdefoe-skylight\\forum\\components/StudioModal.js', 'bd10f827'),
	('js\\flarum-emoji\\forum\\emojiMap.js', 'f1666ac8'),
	('js\\flarum-flags\\forum\\components/FlagPostModal.js', '121dd9b5'),
	('js\\flarum-messages\\forum\\components/DialogDropdownList.js', '80669c68'),
	('js\\flarum-messages\\forum\\components/MessageComposer.js', '211181ed'),
	('js\\flarum-messages\\forum\\components/MessagesPage.js', '75ee4cb4'),
	('js\\flarum-tags\\common\\components/TagSelectionModal.js', '3c4b220a'),
	('js\\flarum-tags\\forum\\components/TagDiscussionModal.js', '9abf457e');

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

-- Dumping structure for table flarum.canela_ai_translation_usage
CREATE TABLE IF NOT EXISTS `canela_ai_translation_usage` (
  `day` date NOT NULL,
  `requests` int(10) unsigned NOT NULL DEFAULT 0,
  `input_tokens` int(10) unsigned NOT NULL DEFAULT 0,
  `output_tokens` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`day`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_ai_translation_usage: ~0 rows (approximately)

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

-- Dumping structure for table flarum.canela_badge_groupings
CREATE TABLE IF NOT EXISTS `canela_badge_groupings` (
  `code` varchar(16) NOT NULL,
  `name` varchar(100) NOT NULL,
  `position` smallint(5) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_badge_groupings: ~5 rows (approximately)
INSERT INTO `canela_badge_groupings` (`code`, `name`, `position`) VALUES
	('community', 'Comunidade', 1),
	('getting_started', 'Primeiros passos', 0),
	('other', 'Outros', 4),
	('posting', 'Postagens', 2),
	('trust_level', 'Nível de confiança', 3);

-- Dumping structure for table flarum.canela_badge_types
CREATE TABLE IF NOT EXISTS `canela_badge_types` (
  `code` varchar(16) NOT NULL,
  `name` varchar(100) NOT NULL,
  `position` smallint(5) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_badge_types: ~3 rows (approximately)
INSERT INTO `canela_badge_types` (`code`, `name`, `position`) VALUES
	('bronze', 'Bronze', 2),
	('gold', 'Ouro', 0),
	('silver', 'Prata', 1);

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
INSERT INTO `canela_badges` (`id`, `slug`, `name`, `description`, `long_description`, `icon`, `type`, `grouping`, `position`, `multiple_grant`, `enabled`, `listable`, `system`, `created_at`, `image_url`, `allow_title`, `manual_grant`) VALUES
	(1, 'first_like', 'Primeira curtida', 'Curtiu uma postagem', NULL, 'fas fa-heart', 'bronze', 'getting_started', 1, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(2, 'first_quote', 'Primeira citação', 'Citou uma postagem', NULL, 'fas fa-quote-right', 'bronze', 'getting_started', 2, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(3, 'first_link', 'Primeiro link', 'Adicionou um link para outra discussão', NULL, 'fas fa-link', 'bronze', 'getting_started', 3, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(4, 'first_mention', 'Primeira menção', 'Mencionou um(a) usuário(a) em uma postagem', NULL, 'fas fa-at', 'bronze', 'getting_started', 4, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(5, 'first_emoji', 'Primeiro emoji', 'Utilizou um emoji em uma postagem', NULL, 'fas fa-face-smile', 'bronze', 'getting_started', 5, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(6, 'first_flag', 'Primeiro sinalizador', 'Sinalizou uma postagem', NULL, 'fas fa-flag', 'bronze', 'getting_started', 6, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(7, 'editor', 'Editor(a)', 'Primeira edição de postagem', NULL, 'fas fa-pen', 'bronze', 'getting_started', 7, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(8, 'autobiographer', 'Autobiógrafo', 'Preencheu informações de perfil', NULL, 'fas fa-user-pen', 'bronze', 'getting_started', 8, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(9, 'reader', 'Leitor(a)', 'Leu todas as respostas em uma discussão com mais de 100 respostas', NULL, 'fas fa-book-open-reader', 'bronze', 'getting_started', 9, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(10, 'new_user_of_the_month', 'Novo(a) usuário(a) do mês', 'Contribuições notáveis no primeiro mês', NULL, 'fas fa-medal', 'bronze', 'getting_started', 10, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(11, 'welcome', 'Boas-vindas', 'Recebeu uma curtida', NULL, 'fas fa-heart', 'bronze', 'community', 11, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(12, 'anniversary', 'Aniversário', 'Membro ativo por um ano, postou ao menos uma vez', NULL, 'fas fa-cake-candles', 'silver', 'community', 12, 1, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(13, 'appreciated', 'Apreciado', 'Recebeu uma curtida em 20 postagens', NULL, 'fas fa-heart', 'bronze', 'community', 13, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(14, 'respected', 'Respeitado(a)', 'Recebeu 2 curtidas em 100 postagens', NULL, 'fas fa-heart', 'silver', 'community', 14, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(15, 'admired', 'Admirado(a)', 'Recebeu cinco curtidas em 300 postagens', NULL, 'fas fa-heart', 'gold', 'community', 15, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(16, 'thank_you', 'Obrigado', 'Teve 20 postagens curtidas e curtiu dez postagens', NULL, 'fas fa-heart', 'bronze', 'community', 16, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(17, 'gives_back', 'Retribuidor(a)', 'Curtiu 100 postagens e teve 100 postagens curtidas', NULL, 'fas fa-heart', 'silver', 'community', 17, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(18, 'empathetic', 'Empático(a)', 'Curtiu 1.000 postagens e teve 500 postagens curtidas', NULL, 'fas fa-heart', 'gold', 'community', 18, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(19, 'out_of_love', 'Por amor', 'Usou o máximo de curtidas no mesmo dia', NULL, 'fas fa-heart', 'bronze', 'community', 19, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(20, 'higher_love', 'Amor maior', 'Usou o máximo de curtidas no mesmo dia cinco vezes', NULL, 'fas fa-heart', 'silver', 'community', 20, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(21, 'crazy_in_love', 'Apaixonado(a)', 'Usou o máximo de curtidas no mesmo dia 20 vezes', NULL, 'fas fa-heart', 'gold', 'community', 21, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(22, 'enthusiast', 'Entusiasta', 'Acessou durante dez dias consecutivos', NULL, 'far fa-eye', 'bronze', 'community', 22, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(23, 'aficionado', 'Aficionado(a)', 'Acessou durante 100 dias consecutivos', NULL, 'far fa-eye', 'silver', 'community', 23, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(24, 'devotee', 'Devoto(a)', 'Acessou 365 dias consecutivos', NULL, 'far fa-eye', 'gold', 'community', 24, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(25, 'nice_post', 'Resposta interessante', 'Recebeu dez curtidas em uma resposta', NULL, 'fas fa-reply', 'bronze', 'posting', 25, 1, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(26, 'good_post', 'Resposta boa', 'Recebeu 25 curtidas em uma resposta', NULL, 'fas fa-reply', 'silver', 'posting', 26, 1, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(27, 'great_post', 'Resposta excelente', 'Recebeu 50 curtidas em uma resposta', NULL, 'fas fa-reply', 'gold', 'posting', 27, 1, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(28, 'nice_topic', 'Discussão interessante', 'Recebeu 10 curtidas em uma discussão', NULL, 'fas fa-file-signature', 'bronze', 'posting', 28, 1, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(29, 'good_topic', 'Boa discussão', 'Recebeu 25 curtidas em uma discussão', NULL, 'fas fa-file-signature', 'silver', 'posting', 29, 1, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(30, 'great_topic', 'Discussão excelente', 'Recebeu 50 curtidas em uma discussão', NULL, 'fas fa-file-signature', 'gold', 'posting', 30, 1, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(31, 'basic_user', 'Básico', 'Concedido uso de todas as funções essenciais da comunidade', NULL, 'fas fa-user', 'bronze', 'trust_level', 31, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(32, 'member', 'Membro', 'Concedido uso de mensagens, mais curtidas e mais confiança', NULL, 'fas fa-user', 'bronze', 'trust_level', 32, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(33, 'regular', 'Regular', 'Concedida a confiança de um(a) colaborador(a) constante', NULL, 'fas fa-user', 'silver', 'trust_level', 33, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0),
	(34, 'leader', 'Líder', 'Escolhido(a) pela equipe como exemplo para a comunidade', NULL, 'fas fa-user', 'gold', 'trust_level', 34, 0, 1, 1, 1, '2026-12-15 07:42:03', NULL, 0, 0);

-- Dumping structure for table flarum.canela_bookmarks
CREATE TABLE IF NOT EXISTS `canela_bookmarks` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `post_id` int(10) unsigned NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `reminder_at` datetime DEFAULT NULL,
  `reminded_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_bookmarks_user_id_post_id_unique` (`user_id`,`post_id`),
  KEY `canela_bookmarks_reminded_at_reminder_at_index` (`reminded_at`,`reminder_at`),
  KEY `canela_bookmarks_post_id_foreign` (`post_id`),
  CONSTRAINT `canela_bookmarks_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_bookmarks_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_bookmarks: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_bug_report_kinds
CREATE TABLE IF NOT EXISTS `canela_bug_report_kinds` (
  `code` varchar(16) NOT NULL,
  `name` varchar(100) NOT NULL,
  `position` smallint(5) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_bug_report_kinds: ~4 rows (approximately)
INSERT INTO `canela_bug_report_kinds` (`code`, `name`, `position`) VALUES
	('bug', 'Problema', 0),
	('content', 'Conteúdo', 1),
	('design', 'Design', 2),
	('idea', 'Ideia', 3);

-- Dumping structure for table flarum.canela_bug_report_statuses
CREATE TABLE IF NOT EXISTS `canela_bug_report_statuses` (
  `code` varchar(16) NOT NULL,
  `name` varchar(100) NOT NULL,
  `position` smallint(5) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_bug_report_statuses: ~5 rows (approximately)
INSERT INTO `canela_bug_report_statuses` (`code`, `name`, `position`) VALUES
	('fixed', 'Resolvido', 3),
	('in_progress', 'Em andamento', 2),
	('open', 'Aberto', 0),
	('reviewed', 'Analisado', 1),
	('wontfix', 'Não será corrigido', 4);

-- Dumping structure for table flarum.canela_bug_reports
CREATE TABLE IF NOT EXISTS `canela_bug_reports` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `kind` varchar(16) NOT NULL DEFAULT 'bug',
  `status` varchar(20) NOT NULL DEFAULT 'open',
  `description` text NOT NULL,
  `current_text` text DEFAULT NULL,
  `suggested_text` text DEFAULT NULL,
  `url` varchar(1000) NOT NULL DEFAULT '',
  `title` varchar(200) NOT NULL DEFAULT '',
  `context` mediumtext DEFAULT NULL,
  `region_path` varchar(100) DEFAULT NULL,
  `full_path` varchar(100) DEFAULT NULL,
  `admin_note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `canela_bug_reports_status_id_index` (`status`,`id`),
  KEY `canela_bug_reports_user_id_index` (`user_id`),
  CONSTRAINT `canela_bug_reports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_bug_reports: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_channel_types
CREATE TABLE IF NOT EXISTS `canela_channel_types` (
  `code` varchar(16) NOT NULL,
  `name` varchar(100) NOT NULL,
  `position` smallint(5) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_channel_types: ~2 rows (approximately)
INSERT INTO `canela_channel_types` (`code`, `name`, `position`) VALUES
	('direct', 'Mensagem direta', 1),
	('public', 'Público', 0);

-- Dumping structure for table flarum.canela_chat_channels
CREATE TABLE IF NOT EXISTS `canela_chat_channels` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(20) NOT NULL,
  `tag_id` int(10) unsigned DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `slug` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `emoji` varchar(64) DEFAULT NULL,
  `status` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `threading_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `allow_channel_wide_mentions` tinyint(1) NOT NULL DEFAULT 1,
  `auto_join` tinyint(1) NOT NULL DEFAULT 0,
  `direct_key` varchar(191) DEFAULT NULL,
  `last_message_id` int(10) unsigned DEFAULT NULL,
  `messages_count` int(10) unsigned NOT NULL DEFAULT 0,
  `user_count` int(10) unsigned NOT NULL DEFAULT 0,
  `created_by_id` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_chat_channels_direct_key_unique` (`direct_key`),
  KEY `canela_chat_channels_type_status_index` (`type`,`status`),
  KEY `canela_chat_channels_tag_id_index` (`tag_id`),
  KEY `canela_chat_channels_slug_index` (`slug`),
  KEY `canela_chat_channels_created_by_id_foreign` (`created_by_id`),
  CONSTRAINT `canela_chat_channels_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_chat_channels: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_chat_memberships
CREATE TABLE IF NOT EXISTS `canela_chat_memberships` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `channel_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `following` tinyint(1) NOT NULL DEFAULT 1,
  `muted` tinyint(1) NOT NULL DEFAULT 0,
  `notification_level` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `starred` tinyint(1) NOT NULL DEFAULT 0,
  `last_read_message_id` int(10) unsigned DEFAULT NULL,
  `last_viewed_at` datetime DEFAULT NULL,
  `last_viewed_pins_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_chat_memberships_channel_id_user_id_unique` (`channel_id`,`user_id`),
  KEY `canela_chat_memberships_user_id_following_index` (`user_id`,`following`),
  CONSTRAINT `canela_chat_memberships_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `canela_chat_channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_chat_memberships_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_chat_memberships: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_chat_mentions
CREATE TABLE IF NOT EXISTS `canela_chat_mentions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `message_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `kind` varchar(10) NOT NULL DEFAULT 'user',
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_chat_mentions_message_id_user_id_unique` (`message_id`,`user_id`),
  KEY `canela_chat_mentions_user_id_message_id_index` (`user_id`,`message_id`),
  CONSTRAINT `canela_chat_mentions_message_id_foreign` FOREIGN KEY (`message_id`) REFERENCES `canela_chat_messages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_chat_mentions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_chat_mentions: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_chat_messages
CREATE TABLE IF NOT EXISTS `canela_chat_messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `channel_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `thread_id` int(10) unsigned DEFAULT NULL,
  `in_reply_to_id` int(10) unsigned DEFAULT NULL,
  `message` mediumtext NOT NULL,
  `cooked` mediumtext NOT NULL,
  `last_editor_id` int(10) unsigned DEFAULT NULL,
  `edited_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by_id` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `canela_chat_messages_channel_id_id_index` (`channel_id`,`id`),
  KEY `canela_chat_messages_thread_id_id_index` (`thread_id`,`id`),
  KEY `canela_chat_messages_channel_id_updated_at_index` (`channel_id`,`updated_at`),
  KEY `canela_chat_messages_in_reply_to_id_index` (`in_reply_to_id`),
  KEY `canela_chat_messages_created_at_index` (`created_at`),
  KEY `canela_chat_messages_user_id_foreign` (`user_id`),
  KEY `canela_chat_messages_last_editor_id_foreign` (`last_editor_id`),
  KEY `canela_chat_messages_deleted_by_id_foreign` (`deleted_by_id`),
  CONSTRAINT `canela_chat_messages_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `canela_chat_channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_chat_messages_deleted_by_id_foreign` FOREIGN KEY (`deleted_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `canela_chat_messages_in_reply_to_id_foreign` FOREIGN KEY (`in_reply_to_id`) REFERENCES `canela_chat_messages` (`id`) ON DELETE SET NULL,
  CONSTRAINT `canela_chat_messages_last_editor_id_foreign` FOREIGN KEY (`last_editor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `canela_chat_messages_thread_id_foreign` FOREIGN KEY (`thread_id`) REFERENCES `canela_chat_threads` (`id`) ON DELETE SET NULL,
  CONSTRAINT `canela_chat_messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_chat_messages: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_chat_pins
CREATE TABLE IF NOT EXISTS `canela_chat_pins` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `channel_id` int(10) unsigned NOT NULL,
  `message_id` int(10) unsigned NOT NULL,
  `pinned_by_id` int(10) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_chat_pins_message_id_unique` (`message_id`),
  KEY `canela_chat_pins_channel_id_created_at_index` (`channel_id`,`created_at`),
  KEY `canela_chat_pins_pinned_by_id_foreign` (`pinned_by_id`),
  CONSTRAINT `canela_chat_pins_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `canela_chat_channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_chat_pins_message_id_foreign` FOREIGN KEY (`message_id`) REFERENCES `canela_chat_messages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_chat_pins_pinned_by_id_foreign` FOREIGN KEY (`pinned_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_chat_pins: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_chat_reactions
CREATE TABLE IF NOT EXISTS `canela_chat_reactions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `message_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `emoji` varchar(64) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_chat_reactions_message_id_user_id_emoji_unique` (`message_id`,`user_id`,`emoji`),
  KEY `canela_chat_reactions_user_id_index` (`user_id`),
  CONSTRAINT `canela_chat_reactions_message_id_foreign` FOREIGN KEY (`message_id`) REFERENCES `canela_chat_messages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_chat_reactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_chat_reactions: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_chat_thread_memberships
CREATE TABLE IF NOT EXISTS `canela_chat_thread_memberships` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `thread_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `last_read_message_id` int(10) unsigned DEFAULT NULL,
  `notification_level` tinyint(3) unsigned NOT NULL DEFAULT 2,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_chat_thread_memberships_thread_id_user_id_unique` (`thread_id`,`user_id`),
  KEY `canela_chat_thread_memberships_user_id_index` (`user_id`),
  CONSTRAINT `canela_chat_thread_memberships_thread_id_foreign` FOREIGN KEY (`thread_id`) REFERENCES `canela_chat_threads` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_chat_thread_memberships_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_chat_thread_memberships: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_chat_threads
CREATE TABLE IF NOT EXISTS `canela_chat_threads` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `channel_id` int(10) unsigned NOT NULL,
  `original_message_id` int(10) unsigned NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `last_message_id` int(10) unsigned DEFAULT NULL,
  `replies_count` int(10) unsigned NOT NULL DEFAULT 0,
  `status` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_chat_threads_original_message_id_unique` (`original_message_id`),
  KEY `canela_chat_threads_channel_id_last_message_id_index` (`channel_id`,`last_message_id`),
  CONSTRAINT `canela_chat_threads_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `canela_chat_channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_chat_threads_original_message_id_foreign` FOREIGN KEY (`original_message_id`) REFERENCES `canela_chat_messages` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_chat_threads: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_chat_uploads
CREATE TABLE IF NOT EXISTS `canela_chat_uploads` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `message_id` int(10) unsigned DEFAULT NULL,
  `path` varchar(255) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `mime` varchar(100) NOT NULL,
  `size` int(10) unsigned NOT NULL,
  `width` smallint(5) unsigned DEFAULT NULL,
  `height` smallint(5) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `canela_chat_uploads_message_id_index` (`message_id`),
  KEY `canela_chat_uploads_user_id_created_at_index` (`user_id`,`created_at`),
  CONSTRAINT `canela_chat_uploads_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_chat_uploads: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_dialog_events
CREATE TABLE IF NOT EXISTS `canela_dialog_events` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `dialog_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `type` varchar(32) NOT NULL,
  `target_user_id` int(10) unsigned DEFAULT NULL,
  `target_group_id` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `canela_dialog_events_dialog_id_index` (`dialog_id`),
  KEY `canela_dialog_events_user_id_foreign` (`user_id`),
  KEY `canela_dialog_events_target_user_id_foreign` (`target_user_id`),
  CONSTRAINT `canela_dialog_events_dialog_id_foreign` FOREIGN KEY (`dialog_id`) REFERENCES `dialogs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_dialog_events_target_user_id_foreign` FOREIGN KEY (`target_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `canela_dialog_events_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_dialog_events: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_dialog_message_reactions
CREATE TABLE IF NOT EXISTS `canela_dialog_message_reactions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `message_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `reaction` varchar(64) NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_dmr_message_user_unique` (`message_id`,`user_id`),
  KEY `canela_dialog_message_reactions_user_id_foreign` (`user_id`),
  CONSTRAINT `canela_dialog_message_reactions_message_id_foreign` FOREIGN KEY (`message_id`) REFERENCES `dialog_messages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_dialog_message_reactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_dialog_message_reactions: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_drafts
CREATE TABLE IF NOT EXISTS `canela_drafts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `draft_key` varchar(100) NOT NULL,
  `data` mediumtext NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_drafts_user_id_draft_key_unique` (`user_id`,`draft_key`),
  KEY `canela_drafts_user_id_updated_at_index` (`user_id`,`updated_at`),
  CONSTRAINT `canela_drafts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_drafts: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_event_invitees
CREATE TABLE IF NOT EXISTS `canela_event_invitees` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `event_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `status` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_event_invitees_event_id_user_id_unique` (`event_id`,`user_id`),
  KEY `canela_event_invitees_event_id_status_index` (`event_id`,`status`),
  KEY `canela_event_invitees_user_id_index` (`user_id`),
  CONSTRAINT `canela_event_invitees_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `canela_events` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_event_invitees_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_event_invitees: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_event_types
CREATE TABLE IF NOT EXISTS `canela_event_types` (
  `code` varchar(16) NOT NULL,
  `name` varchar(100) NOT NULL,
  `position` smallint(5) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_event_types: ~2 rows (approximately)
INSERT INTO `canela_event_types` (`code`, `name`, `position`) VALUES
	('public', 'Público', 0),
	('standalone', 'Avulso', 1);

-- Dumping structure for table flarum.canela_events
CREATE TABLE IF NOT EXISTS `canela_events` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `name` varchar(200) DEFAULT NULL,
  `starts_at` datetime NOT NULL,
  `ends_at` datetime DEFAULT NULL,
  `timezone` varchar(64) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'public',
  `recurrence` varchar(30) DEFAULT NULL,
  `recurrence_until` datetime DEFAULT NULL,
  `url` varchar(1000) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `max_attendees` int(10) unsigned DEFAULT NULL,
  `chat_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `chat_channel_id` int(10) unsigned DEFAULT NULL,
  `going_count` int(10) unsigned NOT NULL DEFAULT 0,
  `interested_count` int(10) unsigned NOT NULL DEFAULT 0,
  `not_going_count` int(10) unsigned NOT NULL DEFAULT 0,
  `reminded_start` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_events_post_id_unique` (`post_id`),
  KEY `canela_events_starts_at_recurrence_index` (`starts_at`,`recurrence`),
  KEY `canela_events_user_id_foreign` (`user_id`),
  KEY `canela_events_chat_channel_id_foreign` (`chat_channel_id`),
  CONSTRAINT `canela_events_chat_channel_id_foreign` FOREIGN KEY (`chat_channel_id`) REFERENCES `canela_chat_channels` (`id`) ON DELETE SET NULL,
  CONSTRAINT `canela_events_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_events_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_events: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_invite_redemptions
CREATE TABLE IF NOT EXISTS `canela_invite_redemptions` (
  `user_id` int(10) unsigned NOT NULL,
  `invite_id` int(10) unsigned NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  KEY `canela_invite_redemptions_invite_id_index` (`invite_id`),
  CONSTRAINT `canela_invite_redemptions_invite_id_foreign` FOREIGN KEY (`invite_id`) REFERENCES `canela_invites` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_invite_redemptions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_invite_redemptions: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_invitee_statuses
CREATE TABLE IF NOT EXISTS `canela_invitee_statuses` (
  `code` varchar(16) NOT NULL,
  `name` varchar(100) NOT NULL,
  `position` smallint(5) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_invitee_statuses: ~3 rows (approximately)
INSERT INTO `canela_invitee_statuses` (`code`, `name`, `position`) VALUES
	('going', 'Vou', 0),
	('interested', 'Interessado', 1),
	('not_going', 'Não vou', 2);

-- Dumping structure for table flarum.canela_invites
CREATE TABLE IF NOT EXISTS `canela_invites` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(40) NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `max_redemptions` smallint(5) unsigned NOT NULL DEFAULT 1,
  `redemption_count` smallint(5) unsigned NOT NULL DEFAULT 0,
  `expires_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_invites_code_unique` (`code`),
  KEY `canela_invites_user_id_index` (`user_id`),
  CONSTRAINT `canela_invites_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_invites: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_link_clicks
CREATE TABLE IF NOT EXISTS `canela_link_clicks` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `url_hash` char(40) NOT NULL,
  `url` varchar(2000) NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `canela_link_clicks_post_id_url_hash_index` (`post_id`,`url_hash`),
  KEY `canela_link_clicks_created_at_index` (`created_at`),
  KEY `canela_link_clicks_user_id_foreign` (`user_id`),
  CONSTRAINT `canela_link_clicks_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_link_clicks_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_link_clicks: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_links
CREATE TABLE IF NOT EXISTS `canela_links` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `url_hash` char(40) NOT NULL,
  `url` varchar(2000) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_links_url_hash_unique` (`url_hash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_links: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_locales
CREATE TABLE IF NOT EXISTS `canela_locales` (
  `code` varchar(16) NOT NULL,
  `name` varchar(100) NOT NULL,
  `position` smallint(5) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_locales: ~12 rows (approximately)
INSERT INTO `canela_locales` (`code`, `name`, `position`) VALUES
	('ar', 'العربية', 11),
	('de', 'Deutsch', 5),
	('en', 'English', 1),
	('es', 'Español', 3),
	('fr', 'Français', 4),
	('it', 'Italiano', 6),
	('ja', '日本語', 2),
	('ko', '한국어', 10),
	('pt', 'Português', 7),
	('pt-BR', 'Português (Brasil)', 0),
	('ru', 'Русский', 8),
	('zh', '中文', 9);

-- Dumping structure for table flarum.canela_me_too
CREATE TABLE IF NOT EXISTS `canela_me_too` (
  `discussion_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`discussion_id`,`user_id`),
  KEY `canela_me_too_user_id_discussion_id_index` (`user_id`,`discussion_id`),
  CONSTRAINT `canela_me_too_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_me_too_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_me_too: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_post_revisions
CREATE TABLE IF NOT EXISTS `canela_post_revisions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `revision` int(10) unsigned NOT NULL,
  `content` mediumtext NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_post_revisions_post_id_revision_unique` (`post_id`,`revision`),
  KEY `canela_post_revisions_user_id_foreign` (`user_id`),
  CONSTRAINT `canela_post_revisions_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_post_revisions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_post_revisions: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_push_subscriptions
CREATE TABLE IF NOT EXISTS `canela_push_subscriptions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `endpoint_hash` char(64) NOT NULL,
  `endpoint` text NOT NULL,
  `public_key` varchar(255) NOT NULL,
  `auth_token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_push_subscriptions_endpoint_hash_unique` (`endpoint_hash`),
  KEY `canela_push_subscriptions_user_id_foreign` (`user_id`),
  CONSTRAINT `canela_push_subscriptions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_push_subscriptions: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_system_messages
CREATE TABLE IF NOT EXISTS `canela_system_messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `type` varchar(64) NOT NULL,
  `dialog_message_id` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `canela_system_messages_user_id_type_index` (`user_id`,`type`),
  CONSTRAINT `canela_system_messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_system_messages: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_template_tag
CREATE TABLE IF NOT EXISTS `canela_template_tag` (
  `template_id` int(10) unsigned NOT NULL,
  `tag_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`template_id`,`tag_id`),
  KEY `canela_template_tag_tag_id_index` (`tag_id`),
  CONSTRAINT `canela_template_tag_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `canela_templates` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_template_tag: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_templates
CREATE TABLE IF NOT EXISTS `canela_templates` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `kind` varchar(10) NOT NULL DEFAULT 'text',
  `body` mediumtext NOT NULL,
  `fields` text DEFAULT NULL,
  `required` tinyint(1) NOT NULL DEFAULT 0,
  `position` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `canela_templates_position_name_index` (`position`,`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_templates: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_topic_view_stats
CREATE TABLE IF NOT EXISTS `canela_topic_view_stats` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `discussion_id` int(10) unsigned NOT NULL,
  `date` date NOT NULL,
  `anonymous_views` int(10) unsigned NOT NULL DEFAULT 0,
  `logged_in_views` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_topic_view_stats_discussion_id_date_unique` (`discussion_id`,`date`),
  KEY `canela_topic_view_stats_date_discussion_id_index` (`date`,`discussion_id`),
  CONSTRAINT `canela_topic_view_stats_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_topic_view_stats: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_topic_views
CREATE TABLE IF NOT EXISTS `canela_topic_views` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `discussion_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `ip_hash` varchar(64) DEFAULT NULL,
  `viewed_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_topic_views_discussion_id_user_id_unique` (`discussion_id`,`user_id`),
  UNIQUE KEY `canela_topic_views_discussion_id_ip_hash_unique` (`discussion_id`,`ip_hash`),
  KEY `canela_topic_views_user_id_index` (`user_id`),
  KEY `canela_topic_views_viewed_at_index` (`viewed_at`),
  CONSTRAINT `canela_topic_views_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_topic_views_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_topic_views: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_user_badges
CREATE TABLE IF NOT EXISTS `canela_user_badges` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `badge_id` int(10) unsigned NOT NULL,
  `post_id` int(10) unsigned DEFAULT NULL,
  `granted_at` datetime NOT NULL,
  `reason` varchar(500) DEFAULT NULL,
  `granted_by_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_user_badges_badge_id_user_id_post_id_unique` (`badge_id`,`user_id`,`post_id`),
  KEY `canela_user_badges_user_id_granted_at_index` (`user_id`,`granted_at`),
  KEY `canela_user_badges_badge_id_granted_at_index` (`badge_id`,`granted_at`),
  KEY `canela_user_badges_post_id_foreign` (`post_id`),
  KEY `canela_user_badges_granted_by_id_foreign` (`granted_by_id`),
  CONSTRAINT `canela_user_badges_badge_id_foreign` FOREIGN KEY (`badge_id`) REFERENCES `canela_badges` (`id`) ON DELETE CASCADE,
  CONSTRAINT `canela_user_badges_granted_by_id_foreign` FOREIGN KEY (`granted_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `canela_user_badges_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `canela_user_badges_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_user_badges: ~0 rows (approximately)

-- Dumping structure for table flarum.canela_user_visits
CREATE TABLE IF NOT EXISTS `canela_user_visits` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `visited_at` date NOT NULL,
  `posts_read` int(10) unsigned NOT NULL DEFAULT 0,
  `time_read` int(10) unsigned NOT NULL DEFAULT 0,
  `mobile` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `canela_user_visits_user_id_visited_at_unique` (`user_id`,`visited_at`),
  CONSTRAINT `canela_user_visits_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.canela_user_visits: ~0 rows (approximately)
INSERT INTO `canela_user_visits` (`id`, `user_id`, `visited_at`, `posts_read`, `time_read`, `mobile`) VALUES
	(1, 1, '2026-12-15', 0, 0, 0);

-- Dumping structure for table flarum.dialog_message_mentions_group
CREATE TABLE IF NOT EXISTS `dialog_message_mentions_group` (
  `dialog_message_id` int(10) unsigned NOT NULL,
  `mentions_group_id` int(10) unsigned NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`dialog_message_id`,`mentions_group_id`),
  KEY `dialog_message_mentions_group_mentions_group_id_foreign` (`mentions_group_id`),
  CONSTRAINT `dialog_message_mentions_group_dialog_message_id_foreign` FOREIGN KEY (`dialog_message_id`) REFERENCES `dialog_messages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `dialog_message_mentions_group_mentions_group_id_foreign` FOREIGN KEY (`mentions_group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.dialog_message_mentions_group: ~0 rows (approximately)

-- Dumping structure for table flarum.dialog_message_mentions_post
CREATE TABLE IF NOT EXISTS `dialog_message_mentions_post` (
  `dialog_message_id` int(10) unsigned NOT NULL,
  `mentions_post_id` int(10) unsigned NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`dialog_message_id`,`mentions_post_id`),
  KEY `dialog_message_mentions_post_mentions_post_id_foreign` (`mentions_post_id`),
  CONSTRAINT `dialog_message_mentions_post_dialog_message_id_foreign` FOREIGN KEY (`dialog_message_id`) REFERENCES `dialog_messages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `dialog_message_mentions_post_mentions_post_id_foreign` FOREIGN KEY (`mentions_post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.dialog_message_mentions_post: ~0 rows (approximately)

-- Dumping structure for table flarum.dialog_message_mentions_tag
CREATE TABLE IF NOT EXISTS `dialog_message_mentions_tag` (
  `dialog_message_id` int(10) unsigned NOT NULL,
  `mentions_tag_id` int(10) unsigned NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`dialog_message_id`,`mentions_tag_id`),
  KEY `dialog_message_mentions_tag_mentions_tag_id_foreign` (`mentions_tag_id`),
  CONSTRAINT `dialog_message_mentions_tag_dialog_message_id_foreign` FOREIGN KEY (`dialog_message_id`) REFERENCES `dialog_messages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `dialog_message_mentions_tag_mentions_tag_id_foreign` FOREIGN KEY (`mentions_tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.dialog_message_mentions_tag: ~0 rows (approximately)

-- Dumping structure for table flarum.dialog_message_mentions_user
CREATE TABLE IF NOT EXISTS `dialog_message_mentions_user` (
  `dialog_message_id` int(10) unsigned NOT NULL,
  `mentions_user_id` int(10) unsigned NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`dialog_message_id`,`mentions_user_id`),
  KEY `dialog_message_mentions_user_mentions_user_id_foreign` (`mentions_user_id`),
  CONSTRAINT `dialog_message_mentions_user_dialog_message_id_foreign` FOREIGN KEY (`dialog_message_id`) REFERENCES `dialog_messages` (`id`) ON DELETE CASCADE,
  CONSTRAINT `dialog_message_mentions_user_mentions_user_id_foreign` FOREIGN KEY (`mentions_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.dialog_message_mentions_user: ~0 rows (approximately)

-- Dumping structure for table flarum.dialog_messages
CREATE TABLE IF NOT EXISTS `dialog_messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `dialog_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `content` text NOT NULL,
  `number` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `dialog_messages_dialog_id_number_unique` (`dialog_id`,`number`),
  KEY `dialog_messages_user_id_foreign` (`user_id`),
  KEY `dialog_messages_created_at_number_index` (`created_at`,`number`),
  FULLTEXT KEY `dialog_messages_content_fulltext` (`content`),
  CONSTRAINT `dialog_messages_dialog_id_foreign` FOREIGN KEY (`dialog_id`) REFERENCES `dialogs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `dialog_messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.dialog_messages: ~5 rows (approximately)
INSERT INTO `dialog_messages` (`id`, `dialog_id`, `user_id`, `content`, `number`, `created_at`, `updated_at`, `ip_address`) VALUES
	(1, 1, NULL, '<t><p>سلامممممممم</p></t>', 1, '2026-12-14 09:05:16', '2026-12-14 10:18:29', '2.147.234.47'),
	(3, 2, 3, '<t><p>ای کاش رفاقت ژاپنی بود</p></t>', 2, '2026-12-14 12:42:32', '2026-12-14 12:42:32', '2.147.33.16'),
	(4, 2, 3, '<t><p>t</p></t>', 3, '2026-12-14 12:44:40', '2026-12-14 12:44:40', '2.147.33.16'),
	(5, 2, 3, '<t><p>tttt</p></t>', 4, '2026-12-14 12:45:52', '2026-12-14 12:45:52', '2.147.33.16');

-- Dumping structure for table flarum.dialog_user
CREATE TABLE IF NOT EXISTS `dialog_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `dialog_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `joined_at` datetime NOT NULL,
  `last_read_message_id` int(10) unsigned NOT NULL DEFAULT 0,
  `last_read_at` datetime DEFAULT NULL,
  `canela_archived_at` datetime DEFAULT NULL,
  `canela_via_group` tinyint(1) NOT NULL DEFAULT 0,
  `canela_notification_level` tinyint(3) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `dialog_user_dialog_id_user_id_unique` (`dialog_id`,`user_id`),
  KEY `dialog_user_user_id_last_read_message_id_index` (`user_id`,`last_read_message_id`),
  KEY `dialog_user_canela_archived_index` (`user_id`,`canela_archived_at`),
  CONSTRAINT `dialog_user_dialog_id_foreign` FOREIGN KEY (`dialog_id`) REFERENCES `dialogs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `dialog_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.dialog_user: ~3 rows (approximately)
INSERT INTO `dialog_user` (`id`, `dialog_id`, `user_id`, `joined_at`, `last_read_message_id`, `last_read_at`, `canela_archived_at`, `canela_via_group`, `canela_notification_level`) VALUES
	(1, 1, 1, '2026-12-14 12:35:16', 1, '2026-12-14 13:41:31', NULL, 0, NULL),
	(3, 2, 3, '2026-12-14 16:11:41', 5, '2026-12-14 16:15:52', NULL, 0, NULL),
	(4, 2, 1, '2026-12-14 16:11:41', 6, '2026-12-15 09:23:16', NULL, 0, NULL);

-- Dumping structure for table flarum.dialogs
CREATE TABLE IF NOT EXISTS `dialogs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `first_message_id` int(10) unsigned DEFAULT NULL,
  `last_message_id` int(10) unsigned DEFAULT NULL,
  `last_message_at` datetime DEFAULT NULL,
  `last_message_user_id` int(10) unsigned DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `anyone_can_reply` tinyint(1) NOT NULL DEFAULT 0,
  `canela_title` varchar(255) DEFAULT NULL,
  `canela_view_count` int(10) unsigned NOT NULL DEFAULT 0,
  `canela_group_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dialogs_last_message_user_id_foreign` (`last_message_user_id`),
  KEY `dialogs_first_message_id_foreign` (`first_message_id`),
  KEY `dialogs_last_message_id_foreign` (`last_message_id`),
  KEY `dialogs_created_at_index` (`created_at`),
  KEY `dialogs_canela_group_id_index` (`canela_group_id`),
  CONSTRAINT `dialogs_first_message_id_foreign` FOREIGN KEY (`first_message_id`) REFERENCES `dialog_messages` (`id`) ON DELETE SET NULL,
  CONSTRAINT `dialogs_last_message_id_foreign` FOREIGN KEY (`last_message_id`) REFERENCES `dialog_messages` (`id`) ON DELETE SET NULL,
  CONSTRAINT `dialogs_last_message_user_id_foreign` FOREIGN KEY (`last_message_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.dialogs: ~2 rows (approximately)
INSERT INTO `dialogs` (`id`, `first_message_id`, `last_message_id`, `last_message_at`, `last_message_user_id`, `type`, `created_at`, `updated_at`, `anyone_can_reply`, `canela_title`, `canela_view_count`, `canela_group_id`) VALUES
	(1, 1, 1, '2026-12-14 12:35:16', NULL, 'direct', '2026-12-14 09:05:16', '2026-12-14 09:05:16', 0, NULL, 0, NULL),
	(2, 3, 5, '2026-12-14 16:15:52', 3, 'direct', '2026-12-14 12:42:32', '2026-12-15 05:53:33', 1, NULL, 0, NULL);

-- Dumping structure for table flarum.discussion_tag
CREATE TABLE IF NOT EXISTS `discussion_tag` (
  `discussion_id` int(10) unsigned NOT NULL,
  `tag_id` int(10) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`discussion_id`,`tag_id`),
  KEY `discussion_tag_tag_id_foreign` (`tag_id`),
  CONSTRAINT `discussion_tag_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `discussion_tag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.discussion_tag: ~0 rows (approximately)

-- Dumping structure for table flarum.discussion_user
CREATE TABLE IF NOT EXISTS `discussion_user` (
  `user_id` int(10) unsigned NOT NULL,
  `discussion_id` int(10) unsigned NOT NULL,
  `last_read_at` datetime DEFAULT NULL,
  `last_read_post_number` int(10) unsigned DEFAULT NULL,
  `subscription` enum('follow','ignore') DEFAULT NULL,
  `canela_marked_unread_at` datetime DEFAULT NULL,
  PRIMARY KEY (`user_id`,`discussion_id`),
  KEY `discussion_user_discussion_id_foreign` (`discussion_id`),
  CONSTRAINT `discussion_user_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `discussion_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.discussion_user: ~0 rows (approximately)
INSERT INTO `discussion_user` (`user_id`, `discussion_id`, `last_read_at`, `last_read_post_number`, `subscription`, `canela_marked_unread_at`) VALUES
	(1, 13, '2026-12-15 15:40:09', 1, NULL, NULL);

-- Dumping structure for table flarum.discussions
CREATE TABLE IF NOT EXISTS `discussions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `comment_count` int(11) NOT NULL DEFAULT 1,
  `participant_count` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `first_post_id` int(10) unsigned DEFAULT NULL,
  `last_posted_at` datetime DEFAULT NULL,
  `last_posted_user_id` int(10) unsigned DEFAULT NULL,
  `last_post_id` int(10) unsigned DEFAULT NULL,
  `last_post_number` int(10) unsigned DEFAULT NULL,
  `hidden_at` datetime DEFAULT NULL,
  `hidden_user_id` int(10) unsigned DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `is_private` tinyint(1) NOT NULL DEFAULT 0,
  `is_approved` tinyint(1) NOT NULL DEFAULT 1,
  `is_sticky` tinyint(1) NOT NULL DEFAULT 0,
  `is_locked` tinyint(1) NOT NULL DEFAULT 0,
  `canela_view_count` int(10) unsigned NOT NULL DEFAULT 0,
  `canela_assignee_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `discussions_hidden_user_id_foreign` (`hidden_user_id`),
  KEY `discussions_first_post_id_foreign` (`first_post_id`),
  KEY `discussions_last_post_id_foreign` (`last_post_id`),
  KEY `discussions_last_posted_at_index` (`last_posted_at`),
  KEY `discussions_last_posted_user_id_index` (`last_posted_user_id`),
  KEY `discussions_created_at_index` (`created_at`),
  KEY `discussions_user_id_index` (`user_id`),
  KEY `discussions_comment_count_index` (`comment_count`),
  KEY `discussions_participant_count_index` (`participant_count`),
  KEY `discussions_hidden_at_index` (`hidden_at`),
  KEY `discussions_title_index` (`title`),
  KEY `discussions_is_sticky_created_at_index` (`is_sticky`,`created_at`),
  KEY `discussions_is_sticky_last_posted_at_index` (`is_sticky`,`last_posted_at`),
  KEY `discussions_is_locked_index` (`is_locked`),
  KEY `discussions_canela_view_count_index` (`canela_view_count`),
  KEY `discussions_canela_assignee_id_foreign` (`canela_assignee_id`),
  FULLTEXT KEY `title` (`title`),
  CONSTRAINT `discussions_canela_assignee_id_foreign` FOREIGN KEY (`canela_assignee_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `discussions_first_post_id_foreign` FOREIGN KEY (`first_post_id`) REFERENCES `posts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `discussions_hidden_user_id_foreign` FOREIGN KEY (`hidden_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `discussions_last_post_id_foreign` FOREIGN KEY (`last_post_id`) REFERENCES `posts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `discussions_last_posted_user_id_foreign` FOREIGN KEY (`last_posted_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `discussions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.discussions: ~1 rows (approximately)
INSERT INTO `discussions` (`id`, `title`, `comment_count`, `participant_count`, `created_at`, `user_id`, `first_post_id`, `last_posted_at`, `last_posted_user_id`, `last_post_id`, `last_post_number`, `hidden_at`, `hidden_user_id`, `slug`, `is_private`, `is_approved`, `is_sticky`, `is_locked`, `canela_view_count`, `canela_assignee_id`) VALUES
	(13, 'Test', 1, 1, '2026-12-15 15:40:09', 1, 23, '2026-12-15 15:40:09', 1, 23, 1, NULL, NULL, 'test', 0, 1, 0, 0, 0, NULL);

-- Dumping structure for table flarum.email_tokens
CREATE TABLE IF NOT EXISTS `email_tokens` (
  `token` varchar(100) NOT NULL,
  `email` varchar(254) NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`token`),
  KEY `email_tokens_user_id_foreign` (`user_id`),
  CONSTRAINT `email_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.email_tokens: ~0 rows (approximately)

-- Dumping structure for table flarum.flags
CREATE TABLE IF NOT EXISTS `flags` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` int(10) unsigned NOT NULL,
  `type` varchar(255) NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `reason_detail` text DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `flags_post_id_foreign` (`post_id`),
  KEY `flags_user_id_foreign` (`user_id`),
  KEY `flags_created_at_index` (`created_at`),
  CONSTRAINT `flags_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `flags_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.flags: ~0 rows (approximately)

-- Dumping structure for table flarum.group_permission
CREATE TABLE IF NOT EXISTS `group_permission` (
  `group_id` int(10) unsigned NOT NULL,
  `permission` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`group_id`,`permission`),
  CONSTRAINT `group_permission_group_id_foreign` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.group_permission: ~19 rows (approximately)
INSERT INTO `group_permission` (`group_id`, `permission`, `created_at`) VALUES
	(2, 'ernestdefoe-lobby.viewOnline', '2026-12-15 07:54:11'),
	(2, 'user.viewCustomPage', '2026-12-15 14:07:24'),
	(2, 'viewForum', NULL),
	(3, 'canela.chat.directMessage', '2026-12-15 07:42:07'),
	(3, 'canela.chat.use', '2026-12-15 07:42:07'),
	(3, 'canela.createInvite', '2026-12-15 07:42:06'),
	(3, 'canela.generateAiSummaries', '2026-12-15 07:42:07'),
	(3, 'canela.reportBugs', '2026-12-15 07:42:07'),
	(3, 'canela.useAi', '2026-12-15 07:42:07'),
	(3, 'dialog.sendMessage', '2026-12-14 12:34:08'),
	(3, 'discussion.flagPosts', '2026-12-14 08:35:56'),
	(3, 'discussion.likePosts', '2026-12-14 08:36:00'),
	(3, 'discussion.reply', NULL),
	(3, 'discussion.replyWithoutApproval', '2026-12-14 08:35:57'),
	(3, 'discussion.startWithoutApproval', '2026-12-14 08:35:57'),
	(3, 'pointSystem.trade', '2026-12-15 15:24:08'),
	(3, 'searchUsers', NULL),
	(3, 'startDiscussion', NULL),
	(3, 'user.editAvatar', '2026-12-14 08:35:55'),
	(3, 'user.viewCustomPage', '2026-12-15 14:07:24');

-- Dumping structure for table flarum.group_user
CREATE TABLE IF NOT EXISTS `group_user` (
  `user_id` int(10) unsigned NOT NULL,
  `group_id` int(10) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`,`group_id`),
  KEY `group_user_group_id_foreign` (`group_id`),
  KEY `canela_group_user_group_id_index` (`group_id`),
  CONSTRAINT `group_user_group_id_foreign` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `group_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.group_user: ~2 rows (approximately)
INSERT INTO `group_user` (`user_id`, `group_id`, `created_at`) VALUES
	(1, 1, '2026-12-14 08:35:56'),
	(1, 8, '2026-12-15 13:38:54');

-- Dumping structure for table flarum.groups
CREATE TABLE IF NOT EXISTS `groups` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name_singular` varchar(100) NOT NULL,
  `name_plural` varchar(100) NOT NULL,
  `color` varchar(20) DEFAULT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `is_hidden` tinyint(1) NOT NULL DEFAULT 0,
  `position` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.groups: ~4 rows (approximately)
INSERT INTO `groups` (`id`, `name_singular`, `name_plural`, `color`, `icon`, `is_hidden`, `position`, `created_at`, `updated_at`) VALUES
	(1, 'مؤسس', 'مؤسس', '#B72A2A', 'fas fa-shield-halved', 0, 0, NULL, '2026-12-14 13:40:31'),
	(2, 'Guest', 'Guests', NULL, NULL, 0, 1, NULL, '2026-12-14 08:35:55'),
	(3, 'Member', 'Members', NULL, NULL, 0, 2, NULL, '2026-12-14 08:35:55'),
	(8, 'توسعه‌دهنده', 'توسعه‌دهندگان', '#bf00e6', 'fas fa-laptop-code', 0, NULL, '2026-12-14 14:00:44', '2026-12-14 14:08:55');

-- Dumping structure for table flarum.login_providers
CREATE TABLE IF NOT EXISTS `login_providers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `provider` varchar(100) NOT NULL,
  `identifier` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `login_providers_provider_identifier_unique` (`provider`,`identifier`),
  KEY `login_providers_user_id_foreign` (`user_id`),
  CONSTRAINT `login_providers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.login_providers: ~0 rows (approximately)

-- Dumping structure for table flarum.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `extension` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=286 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.migrations: ~242 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `extension`) VALUES
	(1, '2015_02_24_000000_create_access_tokens_table', NULL),
	(2, '2015_02_24_000000_create_api_keys_table', NULL),
	(3, '2015_02_24_000000_create_config_table', NULL),
	(4, '2015_02_24_000000_create_discussions_table', NULL),
	(5, '2015_02_24_000000_create_email_tokens_table', NULL),
	(6, '2015_02_24_000000_create_groups_table', NULL),
	(7, '2015_02_24_000000_create_notifications_table', NULL),
	(8, '2015_02_24_000000_create_password_tokens_table', NULL),
	(9, '2015_02_24_000000_create_permissions_table', NULL),
	(10, '2015_02_24_000000_create_posts_table', NULL),
	(11, '2015_02_24_000000_create_users_discussions_table', NULL),
	(12, '2015_02_24_000000_create_users_groups_table', NULL),
	(13, '2015_02_24_000000_create_users_table', NULL),
	(14, '2015_09_15_000000_create_auth_tokens_table', NULL),
	(15, '2015_09_20_224327_add_hide_to_discussions', NULL),
	(16, '2015_09_22_030432_rename_notification_read_time', NULL),
	(17, '2015_10_07_130531_rename_config_to_settings', NULL),
	(18, '2015_10_24_194000_add_ip_address_to_posts', NULL),
	(19, '2015_12_05_042721_change_access_tokens_columns', NULL),
	(20, '2015_12_17_194247_change_settings_value_column_to_text', NULL),
	(21, '2016_02_04_095452_add_slug_to_discussions', NULL),
	(22, '2017_04_07_114138_add_is_private_to_discussions', NULL),
	(23, '2017_04_07_114138_add_is_private_to_posts', NULL),
	(24, '2018_01_11_093900_change_access_tokens_columns', NULL),
	(25, '2018_01_11_094000_change_access_tokens_add_foreign_keys', NULL),
	(26, '2018_01_11_095000_change_api_keys_columns', NULL),
	(27, '2018_01_11_101800_rename_auth_tokens_to_registration_tokens', NULL),
	(28, '2018_01_11_102000_change_registration_tokens_rename_id_to_token', NULL),
	(29, '2018_01_11_102100_change_registration_tokens_created_at_to_datetime', NULL),
	(30, '2018_01_11_120604_change_posts_table_to_innodb', NULL),
	(31, '2018_01_11_155200_change_discussions_rename_columns', NULL),
	(32, '2018_01_11_155300_change_discussions_add_foreign_keys', NULL),
	(33, '2018_01_15_071700_rename_users_discussions_to_discussion_user', NULL),
	(34, '2018_01_15_071800_change_discussion_user_rename_columns', NULL),
	(35, '2018_01_15_071900_change_discussion_user_add_foreign_keys', NULL),
	(36, '2018_01_15_072600_change_email_tokens_rename_id_to_token', NULL),
	(37, '2018_01_15_072700_change_email_tokens_add_foreign_keys', NULL),
	(38, '2018_01_15_072800_change_email_tokens_created_at_to_datetime', NULL),
	(39, '2018_01_18_130400_rename_permissions_to_group_permission', NULL),
	(40, '2018_01_18_130500_change_group_permission_add_foreign_keys', NULL),
	(41, '2018_01_18_130600_rename_users_groups_to_group_user', NULL),
	(42, '2018_01_18_130700_change_group_user_add_foreign_keys', NULL),
	(43, '2018_01_18_133000_change_notifications_columns', NULL),
	(44, '2018_01_18_133100_change_notifications_add_foreign_keys', NULL),
	(45, '2018_01_18_134400_change_password_tokens_rename_id_to_token', NULL),
	(46, '2018_01_18_134500_change_password_tokens_add_foreign_keys', NULL),
	(47, '2018_01_18_134600_change_password_tokens_created_at_to_datetime', NULL),
	(48, '2018_01_18_135000_change_posts_rename_columns', NULL),
	(49, '2018_01_18_135100_change_posts_add_foreign_keys', NULL),
	(50, '2018_01_30_112238_add_fulltext_index_to_discussions_title', NULL),
	(51, '2018_01_30_220100_create_post_user_table', NULL),
	(52, '2018_01_30_222900_change_users_rename_columns', NULL),
	(55, '2018_09_15_041340_add_users_indicies', NULL),
	(56, '2018_09_15_041828_add_discussions_indicies', NULL),
	(57, '2018_09_15_043337_add_notifications_indices', NULL),
	(58, '2018_09_15_043621_add_posts_indices', NULL),
	(59, '2018_09_22_004100_change_registration_tokens_columns', NULL),
	(60, '2018_09_22_004200_create_login_providers_table', NULL),
	(61, '2018_10_08_144700_add_shim_prefix_to_group_icons', NULL),
	(62, '2019_10_12_195349_change_posts_add_discussion_foreign_key', NULL),
	(63, '2020_03_19_134512_change_discussions_default_comment_count', NULL),
	(64, '2020_04_21_130500_change_permission_groups_add_is_hidden', NULL),
	(65, '2021_03_02_040000_change_access_tokens_add_type', NULL),
	(66, '2021_03_02_040500_change_access_tokens_add_id', NULL),
	(67, '2021_03_02_041000_change_access_tokens_add_title_ip_agent', NULL),
	(68, '2021_04_18_040500_change_migrations_add_id_primary_key', NULL),
	(69, '2021_04_18_145100_change_posts_content_column_to_mediumtext', NULL),
	(70, '2018_07_21_000000_seed_default_groups', NULL),
	(71, '2018_07_21_000100_seed_default_group_permissions', NULL),
	(72, '2021_05_10_000000_rename_permissions', NULL),
	(73, '2022_05_20_000000_add_timestamps_to_groups_table', NULL),
	(74, '2022_05_20_000001_add_created_at_to_group_user_table', NULL),
	(75, '2022_05_20_000002_add_created_at_to_group_permission_table', NULL),
	(76, '2022_07_14_000000_add_type_index_to_posts', NULL),
	(77, '2022_07_14_000001_add_type_created_at_composite_index_to_posts', NULL),
	(78, '2022_08_06_000000_change_access_tokens_last_activity_at_to_nullable', NULL),
	(79, '2023_08_19_000000_create_unsubscribe_tokens_table', NULL),
	(80, '2023_10_23_000000_drop_post_number_index_column_from_discussions_table', NULL),
	(81, '2024_05_05_000000_add_sqlite_keys', NULL),
	(82, '2024_05_05_000001_convert_preferences_to_json_in_users', NULL),
	(83, '2024_05_07_000001_convert_data_to_json_in_notifications', NULL),
	(84, '2024_06_07_000000_change_to_theme_mode_setting_and_preference', NULL),
	(85, '2024_11_18_000000_increase_email_field_length_of_users', NULL),
	(86, '2024_11_22_000000_increase_email_field_length_in_email_tokens', NULL),
	(87, '2025_10_11_000000_create_queue_jobs', NULL),
	(88, '2025_10_11_000001_create_queue_failed_jobs', NULL),
	(89, '2026_01_24_000000_add_position_to_groups_table', NULL),
	(90, '2026_03_25_000000_add_notifications_composite_index', NULL),
	(91, '2026_05_07_000000_add_avatar_variant_flags_to_users', NULL),
	(92, '2026_08_12_000000_add_title_index_to_discussions', NULL),
	(93, '2026_08_30_000000_add_edit_avatar_permission', NULL),
	(94, '2026_09_09_000000_create_asset_revisions_table', NULL),
	(95, '2015_09_02_000000_add_flags_read_time_to_users_table', 'flarum-flags'),
	(96, '2015_09_02_000000_create_flags_table', 'flarum-flags'),
	(97, '2017_07_22_000000_add_default_permissions', 'flarum-flags'),
	(98, '2018_06_27_101500_change_flags_rename_time_to_created_at', 'flarum-flags'),
	(99, '2018_06_27_101600_change_flags_add_foreign_keys', 'flarum-flags'),
	(100, '2018_06_27_105100_change_users_rename_flags_read_time_to_read_flags_at', 'flarum-flags'),
	(101, '2018_09_15_043621_add_flags_indices', 'flarum-flags'),
	(102, '2019_10_22_000000_change_reason_text_col_type', 'flarum-flags'),
	(103, '2015_09_21_011527_add_is_approved_to_discussions', 'flarum-approval'),
	(104, '2015_09_21_011706_add_is_approved_to_posts', 'flarum-approval'),
	(105, '2017_07_22_000000_add_default_permissions', 'flarum-approval'),
	(106, '2015_02_24_000000_create_discussions_tags_table', 'flarum-tags'),
	(107, '2015_02_24_000000_create_tags_table', 'flarum-tags'),
	(108, '2015_02_24_000000_create_users_tags_table', 'flarum-tags'),
	(109, '2015_02_24_000000_set_default_settings', 'flarum-tags'),
	(110, '2015_10_19_061223_make_slug_unique', 'flarum-tags'),
	(111, '2017_07_22_000000_add_default_permissions', 'flarum-tags'),
	(112, '2018_06_27_085200_change_tags_columns', 'flarum-tags'),
	(113, '2018_06_27_085300_change_tags_add_foreign_keys', 'flarum-tags'),
	(114, '2018_06_27_090400_rename_users_tags_to_tag_user', 'flarum-tags'),
	(115, '2018_06_27_100100_change_tag_user_rename_read_time_to_marked_as_read_at', 'flarum-tags'),
	(116, '2018_06_27_100200_change_tag_user_add_foreign_keys', 'flarum-tags'),
	(117, '2018_06_27_103000_rename_discussions_tags_to_discussion_tag', 'flarum-tags'),
	(118, '2018_06_27_103100_add_discussion_tag_foreign_keys', 'flarum-tags'),
	(119, '2019_04_21_000000_add_icon_to_tags_table', 'flarum-tags'),
	(120, '2022_05_20_000003_add_timestamps_to_tags_table', 'flarum-tags'),
	(121, '2022_05_20_000004_add_created_at_to_discussion_tag_table', 'flarum-tags'),
	(122, '2023_03_01_000000_create_post_mentions_tag_table', 'flarum-tags'),
	(123, '2024_02_23_000000_add_is_primary_column_to_tags', 'flarum-tags'),
	(124, '2026_04_07_000000_drop_legacy_background_columns_from_tags', 'flarum-tags'),
	(125, '2015_05_11_000000_add_suspended_until_to_users_table', 'flarum-suspend'),
	(126, '2015_09_14_000000_rename_suspended_until_column', 'flarum-suspend'),
	(127, '2017_07_22_000000_add_default_permissions', 'flarum-suspend'),
	(128, '2018_06_27_111400_change_users_rename_suspend_until_to_suspended_until', 'flarum-suspend'),
	(129, '2021_10_27_000000_add_suspend_reason_and_message', 'flarum-suspend'),
	(130, '2015_05_11_000000_add_subscription_to_users_discussions_table', 'flarum-subscriptions'),
	(131, '2015_02_24_000000_add_sticky_to_discussions', 'flarum-sticky'),
	(132, '2017_07_22_000000_add_default_permissions', 'flarum-sticky'),
	(133, '2018_09_15_043621_add_discussions_indices', 'flarum-sticky'),
	(134, '2021_01_13_000000_add_discussion_last_posted_at_indices', 'flarum-sticky'),
	(135, '2015_05_11_000000_create_mentions_posts_table', 'flarum-mentions'),
	(136, '2015_05_11_000000_create_mentions_users_table', 'flarum-mentions'),
	(137, '2018_06_27_102000_rename_mentions_posts_to_post_mentions_post', 'flarum-mentions'),
	(138, '2018_06_27_102100_rename_mentions_users_to_post_mentions_user', 'flarum-mentions'),
	(139, '2018_06_27_102200_change_post_mentions_post_rename_mentions_id_to_mentions_post_id', 'flarum-mentions'),
	(140, '2018_06_27_102300_change_post_mentions_post_add_foreign_keys', 'flarum-mentions'),
	(141, '2018_06_27_102400_change_post_mentions_user_rename_mentions_id_to_mentions_user_id', 'flarum-mentions'),
	(142, '2018_06_27_102500_change_post_mentions_user_add_foreign_keys', 'flarum-mentions'),
	(143, '2021_04_19_000000_set_default_settings', 'flarum-mentions'),
	(144, '2022_05_20_000005_add_created_at_to_post_mentions_post_table', 'flarum-mentions'),
	(145, '2022_05_20_000006_add_created_at_to_post_mentions_user_table', 'flarum-mentions'),
	(146, '2022_10_21_000000_create_post_mentions_group_table', 'flarum-mentions'),
	(147, '2021_03_25_000000_default_settings', 'flarum-markdown'),
	(148, '2015_02_24_000000_add_locked_to_discussions', 'flarum-lock'),
	(149, '2017_07_22_000000_add_default_permissions', 'flarum-lock'),
	(150, '2018_09_15_043621_add_discussions_indices', 'flarum-lock'),
	(151, '2015_05_11_000000_create_posts_likes_table', 'flarum-likes'),
	(152, '2015_09_04_000000_add_default_like_permissions', 'flarum-likes'),
	(153, '2018_06_27_100600_rename_posts_likes_to_post_likes', 'flarum-likes'),
	(154, '2018_06_27_100700_change_post_likes_add_foreign_keys', 'flarum-likes'),
	(155, '2021_05_10_094200_add_created_at_to_post_likes_table', 'flarum-likes'),
	(156, '2018_09_29_060444_replace_emoji_shorcuts_with_unicode', 'flarum-emoji'),
	(157, '2026_03_22_000000_remove_old_emoji_cdn_setting', 'flarum-emoji'),
	(158, '2024_09_01_000000_create_dialogs_table', 'flarum-messages'),
	(159, '2024_09_01_000001_create_dialog_messages_table', 'flarum-messages'),
	(160, '2024_09_01_000002_create_dialog_user_table', 'flarum-messages'),
	(161, '2024_09_01_000003_add_dialog_message_foreign_keys_to_dialogs', 'flarum-messages'),
	(162, '2024_09_03_000000_seed_permissions', 'flarum-messages'),
	(163, '2024_10_19_000000_create_dialog_message_mentions_user_table', 'flarum-messages'),
	(164, '2024_10_19_000001_create_dialog_message_mentions_post_table', 'flarum-messages'),
	(165, '2024_10_19_000002_create_dialog_message_mentions_group_table', 'flarum-messages'),
	(166, '2024_10_19_000002_create_dialog_message_mentions_tag_table', 'flarum-messages'),
	(167, '2025_01_31_000000_add_number_to_dialog_messages', 'flarum-messages'),
	(168, '2026_10_05_000000_add_ip_address_to_dialog_messages', 'flarum-messages'),
	(169, '2026_10_05_000001_add_integrity_constraints', 'flarum-messages'),
	(170, '2026_10_07_000000_add_fulltext_index_to_dialog_messages', 'flarum-messages'),
	(171, '2026_10_07_000001_add_created_at_indexes', 'flarum-messages'),
	(172, '2026_10_07_000002_add_anyone_can_reply_to_dialogs', 'flarum-messages'),
	(173, '2026_10_07_000003_open_existing_staff_conversations', 'flarum-messages'),
	(181, '2026_10_17_000000_set_canela_horizon_colors', 'ramon-canela'),
	(182, '2026_10_17_130000_composer_create_drafts_table', 'ramon-canela'),
	(183, '2026_10_17_130000_extras_create_post_revisions_table', 'ramon-canela'),
	(184, '2026_10_17_130000_profile_add_user_columns', 'ramon-canela'),
	(185, '2026_10_17_130000_stats_add_view_count_to_discussions', 'ramon-canela'),
	(186, '2026_10_17_130100_stats_create_topic_views_table', 'ramon-canela'),
	(187, '2026_10_17_130200_stats_create_user_visits_table', 'ramon-canela'),
	(188, '2026_10_17_130300_stats_add_visitor_salt', 'ramon-canela'),
	(189, '2026_10_17_140000_badges_create_badges_table', 'ramon-canela'),
	(190, '2026_10_17_140000_bookmarks_create_table', 'ramon-canela'),
	(191, '2026_10_17_140100_badges_create_user_badges_table', 'ramon-canela'),
	(192, '2026_10_17_140200_badges_add_trust_level_to_users', 'ramon-canela'),
	(193, '2026_10_17_140300_badges_seed_system_badges', 'ramon-canela'),
	(194, '2026_10_17_140400_badges_add_admin_columns', 'ramon-canela'),
	(195, '2026_10_17_200000_chat_create_channels_table', 'ramon-canela'),
	(196, '2026_10_17_200100_chat_create_memberships_table', 'ramon-canela'),
	(197, '2026_10_17_200200_chat_create_messages_table', 'ramon-canela'),
	(198, '2026_10_17_200300_chat_create_threads_table', 'ramon-canela'),
	(199, '2026_10_17_200400_chat_create_thread_memberships_table', 'ramon-canela'),
	(200, '2026_10_17_200500_chat_create_reactions_table', 'ramon-canela'),
	(201, '2026_10_17_200600_chat_create_mentions_table', 'ramon-canela'),
	(202, '2026_10_17_200700_chat_create_pins_table', 'ramon-canela'),
	(203, '2026_10_17_200800_chat_create_uploads_table', 'ramon-canela'),
	(204, '2026_10_17_300000_ai_create_conversations_table', 'ramon-canela'),
	(205, '2026_10_17_300100_ai_create_messages_table', 'ramon-canela'),
	(206, '2026_10_17_300200_ai_create_summaries_table', 'ramon-canela'),
	(207, '2026_10_17_300300_ai_create_usage_table', 'ramon-canela'),
	(208, '2026_10_17_300400_ai_create_embeddings_table', 'ramon-canela'),
	(209, '2026_10_17_300500_ai_mark_schema_installed', 'ramon-canela'),
	(210, '2026_10_17_400000_messages_add_archived_at_to_dialog_user', 'ramon-canela'),
	(211, '2026_10_17_400100_messages_add_title_to_dialogs', 'ramon-canela'),
	(212, '2026_10_17_400200_messages_add_view_count_to_dialogs', 'ramon-canela'),
	(213, '2026_10_17_400300_messages_add_groups_and_levels', 'ramon-canela'),
	(214, '2026_10_17_400400_messages_create_dialog_events_table', 'ramon-canela'),
	(215, '2026_10_17_400500_messages_create_reactions_table', 'ramon-canela'),
	(216, '2026_10_17_500000_gaps_create_invites_table', 'ramon-canela'),
	(217, '2026_10_17_500100_gaps_create_invite_redemptions_table', 'ramon-canela'),
	(218, '2026_10_17_500200_gaps_add_invite_permission', 'ramon-canela'),
	(219, '2026_10_17_600000_stats_create_topic_view_stats', 'ramon-canela'),
	(220, '2026_10_18_000000_links_create_link_clicks_table', 'ramon-canela'),
	(221, '2026_10_18_100000_metoo_create_me_too_table', 'ramon-canela'),
	(222, '2026_10_18_700000_translation_create_tables', 'ramon-canela'),
	(223, '2026_10_19_100000_topic_add_marked_unread_at', 'ramon-canela'),
	(224, '2026_10_19_200000_system_create_system_messages_table', 'ramon-canela'),
	(225, '2026_10_20_000000_perf_add_hot_query_indexes', 'ramon-canela'),
	(226, '2026_10_24_100000_events_create_events_table', 'ramon-canela'),
	(227, '2026_10_24_100100_events_create_invitees_table', 'ramon-canela'),
	(228, '2026_10_26_100000_bug_reports_create_table', 'ramon-canela'),
	(229, '2026_10_26_100100_bug_reports_add_permission', 'ramon-canela'),
	(230, '2026_10_26_200000_ai_add_permissions', 'ramon-canela'),
	(231, '2026_10_26_200000_templates_create_table', 'ramon-canela'),
	(232, '2026_10_26_200100_templates_create_tag_table', 'ramon-canela'),
	(233, '2026_10_27_100000_chat_permissions_from_settings', 'ramon-canela'),
	(234, '2026_10_31_100000_translation_redetect_heuristic_locales', 'ramon-canela'),
	(235, '2026_11_04_100000_translation_create_page_translations_table', 'ramon-canela'),
	(236, '2026_11_08_100000_topic_add_post_notice_columns', 'ramon-canela'),
	(237, '2026_11_08_200000_assign_add_assignee_to_discussions', 'ramon-canela'),
	(238, '2026_11_08_200100_assign_add_permission', 'ramon-canela'),
	(239, '2026_11_08_300000_push_create_subscriptions_table', 'ramon-canela'),
	(240, '2026_11_09_100000_assign_create_assistant_pending_table', 'ramon-canela'),
	(241, '2026_11_10_100000_domain_create_domain_tables', 'ramon-canela'),
	(242, '2026_11_10_100100_links_create_links_table', 'ramon-canela'),
	(243, '2026_11_30_100000_chat_add_missing_foreign_keys', 'ramon-canela'),
	(244, '2026_10_18_000000_add_view_online_permission', 'ernestdefoe-lobby'),
	(245, '2026_08_29_000000_create_tag_covers_table', 'ernestdefoe-tag-covers'),
	(246, '2026_09_08_000000_add_logo_to_tag_covers', 'ernestdefoe-tag-covers'),
	(247, '2026_10_20_000000_masthead_pictures_from_lead_image', 'ernestdefoe-masthead'),
	(270, '2026_05_12_000001_create_point_system_user_points_table', 'ramon-point-system'),
	(271, '2026_05_12_000002_create_point_system_transactions_table', 'ramon-point-system'),
	(272, '2026_05_12_000003_create_point_system_avatar_decorations_table', 'ramon-point-system'),
	(273, '2026_05_12_000004_create_point_system_name_decorations_table', 'ramon-point-system'),
	(274, '2026_05_12_000005_create_point_system_claims_table', 'ramon-point-system'),
	(275, '2026_05_13_000001_create_point_system_cover_decorations_table', 'ramon-point-system'),
	(276, '2026_05_13_000002_add_current_cover_decoration_id_to_point_system_user_points', 'ramon-point-system'),
	(277, '2026_05_13_000003_create_point_system_title_decorations_table', 'ramon-point-system'),
	(278, '2026_05_13_000004_create_point_system_post_highlight_decorations_table', 'ramon-point-system'),
	(279, '2026_05_13_000005_add_current_title_and_post_hl_to_user_points', 'ramon-point-system'),
	(280, '2026_05_15_000001_create_point_system_group_offers_table', 'ramon-point-system'),
	(281, '2026_05_16_000001_add_availability_columns_to_shop_items', 'ramon-point-system'),
	(282, '2026_05_16_000002_create_point_system_trades_tables', 'ramon-point-system'),
	(283, '2026_05_16_000003_add_trade_permission', 'ramon-point-system'),
	(284, '2026_05_16_000004_add_creator_and_status_to_decorations', 'ramon-point-system'),
	(285, '2026_05_16_000005_add_quantity_to_claims', 'ramon-point-system');

-- Dumping structure for table flarum.notifications
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `from_user_id` int(10) unsigned DEFAULT NULL,
  `type` varchar(100) NOT NULL,
  `subject_id` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` datetime DEFAULT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`)),
  PRIMARY KEY (`id`),
  KEY `notifications_from_user_id_foreign` (`from_user_id`),
  KEY `notifications_user_id_index` (`user_id`),
  KEY `notifications_user_unread_type_index` (`user_id`,`is_deleted`,`read_at`,`type`),
  CONSTRAINT `notifications_from_user_id_foreign` FOREIGN KEY (`from_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.notifications: ~2 rows (approximately)
INSERT INTO `notifications` (`id`, `user_id`, `from_user_id`, `type`, `subject_id`, `created_at`, `is_deleted`, `read_at`, `data`) VALUES
	(4, 3, NULL, 'userSuspended', 3, '2026-12-14 16:14:56', 0, '2026-12-14 16:17:20', '"2026-12-14T16:14:56.026271Z"'),
	(5, 3, NULL, 'userSuspended', 3, '2026-12-14 16:16:44', 0, '2026-12-14 16:17:20', '"2026-12-14T16:16:44.905220Z"');

-- Dumping structure for table flarum.password_tokens
CREATE TABLE IF NOT EXISTS `password_tokens` (
  `token` varchar(100) NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`token`),
  KEY `password_tokens_user_id_foreign` (`user_id`),
  CONSTRAINT `password_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.password_tokens: ~0 rows (approximately)

-- Dumping structure for table flarum.point_system_avatar_decorations
CREATE TABLE IF NOT EXISTS `point_system_avatar_decorations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `is_animated` tinyint(1) NOT NULL DEFAULT 0,
  `price` int(11) NOT NULL DEFAULT 0,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `sort` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `max_claims` int(10) unsigned DEFAULT NULL,
  `claim_count` int(10) unsigned NOT NULL DEFAULT 0,
  `available_from` datetime DEFAULT NULL,
  `available_until` datetime DEFAULT NULL,
  `is_listed` tinyint(1) NOT NULL DEFAULT 1,
  `allowed_group_ids` text DEFAULT NULL,
  `image_url` varchar(1024) DEFAULT NULL,
  `creator_id` int(10) unsigned DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'approved',
  PRIMARY KEY (`id`),
  KEY `point_system_avatar_decorations_status_idx` (`status`),
  KEY `point_system_avatar_decorations_creator_status_idx` (`creator_id`,`status`),
  CONSTRAINT `point_system_avatar_decorations_creator_id_foreign` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.point_system_avatar_decorations: ~0 rows (approximately)

-- Dumping structure for table flarum.point_system_claims
CREATE TABLE IF NOT EXISTS `point_system_claims` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `item_type` varchar(32) NOT NULL,
  `item_id` int(10) unsigned NOT NULL,
  `quantity` int(10) unsigned NOT NULL DEFAULT 1,
  `price_paid` int(11) NOT NULL,
  `claimed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `point_system_claims_user_id_item_type_item_id_unique` (`user_id`,`item_type`,`item_id`),
  KEY `point_system_claims_user_id_index` (`user_id`),
  CONSTRAINT `point_system_claims_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.point_system_claims: ~0 rows (approximately)

-- Dumping structure for table flarum.point_system_cover_decorations
CREATE TABLE IF NOT EXISTS `point_system_cover_decorations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `is_animated` tinyint(1) NOT NULL DEFAULT 0,
  `price` int(11) NOT NULL DEFAULT 0,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `sort` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `max_claims` int(10) unsigned DEFAULT NULL,
  `claim_count` int(10) unsigned NOT NULL DEFAULT 0,
  `available_from` datetime DEFAULT NULL,
  `available_until` datetime DEFAULT NULL,
  `is_listed` tinyint(1) NOT NULL DEFAULT 1,
  `allowed_group_ids` text DEFAULT NULL,
  `image_url` varchar(1024) DEFAULT NULL,
  `creator_id` int(10) unsigned DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'approved',
  PRIMARY KEY (`id`),
  KEY `point_system_cover_decorations_status_idx` (`status`),
  KEY `point_system_cover_decorations_creator_status_idx` (`creator_id`,`status`),
  CONSTRAINT `point_system_cover_decorations_creator_id_foreign` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.point_system_cover_decorations: ~0 rows (approximately)

-- Dumping structure for table flarum.point_system_group_offers
CREATE TABLE IF NOT EXISTS `point_system_group_offers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `group_id` int(10) unsigned NOT NULL,
  `points_required` int(11) NOT NULL DEFAULT 0,
  `price` int(11) NOT NULL DEFAULT 0,
  `is_auto` tinyint(1) NOT NULL DEFAULT 1,
  `is_purchasable` tinyint(1) NOT NULL DEFAULT 0,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `max_claims` int(10) unsigned DEFAULT NULL,
  `claim_count` int(10) unsigned NOT NULL DEFAULT 0,
  `available_from` datetime DEFAULT NULL,
  `available_until` datetime DEFAULT NULL,
  `is_listed` tinyint(1) NOT NULL DEFAULT 1,
  `allowed_group_ids` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `point_system_group_offers_group_id_unique` (`group_id`),
  CONSTRAINT `point_system_group_offers_group_id_foreign` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.point_system_group_offers: ~0 rows (approximately)

-- Dumping structure for table flarum.point_system_name_decorations
CREATE TABLE IF NOT EXISTS `point_system_name_decorations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `preset` varchar(50) DEFAULT NULL,
  `custom_css` text DEFAULT NULL,
  `price` int(11) NOT NULL DEFAULT 0,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `sort` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `max_claims` int(10) unsigned DEFAULT NULL,
  `claim_count` int(10) unsigned NOT NULL DEFAULT 0,
  `available_from` datetime DEFAULT NULL,
  `available_until` datetime DEFAULT NULL,
  `is_listed` tinyint(1) NOT NULL DEFAULT 1,
  `allowed_group_ids` text DEFAULT NULL,
  `creator_id` int(10) unsigned DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'approved',
  PRIMARY KEY (`id`),
  UNIQUE KEY `point_system_name_decorations_slug_unique` (`slug`),
  KEY `point_system_name_decorations_status_idx` (`status`),
  KEY `point_system_name_decorations_creator_status_idx` (`creator_id`,`status`),
  CONSTRAINT `point_system_name_decorations_creator_id_foreign` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.point_system_name_decorations: ~0 rows (approximately)

-- Dumping structure for table flarum.point_system_post_highlight_decorations
CREATE TABLE IF NOT EXISTS `point_system_post_highlight_decorations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `preset` varchar(50) DEFAULT NULL,
  `custom_css` text DEFAULT NULL,
  `price` int(11) NOT NULL DEFAULT 0,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `sort` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `max_claims` int(10) unsigned DEFAULT NULL,
  `claim_count` int(10) unsigned NOT NULL DEFAULT 0,
  `available_from` datetime DEFAULT NULL,
  `available_until` datetime DEFAULT NULL,
  `is_listed` tinyint(1) NOT NULL DEFAULT 1,
  `allowed_group_ids` text DEFAULT NULL,
  `creator_id` int(10) unsigned DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'approved',
  PRIMARY KEY (`id`),
  UNIQUE KEY `point_system_post_highlight_decorations_slug_unique` (`slug`),
  KEY `point_system_post_highlight_decorations_status_idx` (`status`),
  KEY `point_system_post_highlight_decorations_creator_status_idx` (`creator_id`,`status`),
  CONSTRAINT `point_system_post_highlight_decorations_creator_id_foreign` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.point_system_post_highlight_decorations: ~0 rows (approximately)

-- Dumping structure for table flarum.point_system_title_decorations
CREATE TABLE IF NOT EXISTS `point_system_title_decorations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `title_text` varchar(60) NOT NULL,
  `color` varchar(24) DEFAULT NULL,
  `custom_css` text DEFAULT NULL,
  `price` int(11) NOT NULL DEFAULT 0,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `sort` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `max_claims` int(10) unsigned DEFAULT NULL,
  `claim_count` int(10) unsigned NOT NULL DEFAULT 0,
  `available_from` datetime DEFAULT NULL,
  `available_until` datetime DEFAULT NULL,
  `is_listed` tinyint(1) NOT NULL DEFAULT 1,
  `allowed_group_ids` text DEFAULT NULL,
  `creator_id` int(10) unsigned DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'approved',
  PRIMARY KEY (`id`),
  UNIQUE KEY `point_system_title_decorations_slug_unique` (`slug`),
  KEY `point_system_title_decorations_status_idx` (`status`),
  KEY `point_system_title_decorations_creator_status_idx` (`creator_id`,`status`),
  CONSTRAINT `point_system_title_decorations_creator_id_foreign` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.point_system_title_decorations: ~0 rows (approximately)

-- Dumping structure for table flarum.point_system_trade_items
CREATE TABLE IF NOT EXISTS `point_system_trade_items` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `trade_id` int(10) unsigned NOT NULL,
  `owner_id` int(10) unsigned NOT NULL,
  `item_type` varchar(40) NOT NULL,
  `item_id` int(10) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trade_items_unique_idx` (`trade_id`,`item_type`,`item_id`),
  KEY `point_system_trade_items_owner_id_foreign` (`owner_id`),
  KEY `trade_items_side_idx` (`trade_id`,`owner_id`),
  CONSTRAINT `point_system_trade_items_owner_id_foreign` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `point_system_trade_items_trade_id_foreign` FOREIGN KEY (`trade_id`) REFERENCES `point_system_trades` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.point_system_trade_items: ~0 rows (approximately)

-- Dumping structure for table flarum.point_system_trades
CREATE TABLE IF NOT EXISTS `point_system_trades` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `initiator_id` int(10) unsigned NOT NULL,
  `recipient_id` int(10) unsigned NOT NULL,
  `initiator_points` int(10) unsigned NOT NULL DEFAULT 0,
  `recipient_points` int(10) unsigned NOT NULL DEFAULT 0,
  `initiator_accepted` tinyint(1) NOT NULL DEFAULT 0,
  `recipient_accepted` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `cancelled_by_id` int(10) unsigned DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `point_system_trades_cancelled_by_id_foreign` (`cancelled_by_id`),
  KEY `trades_initiator_status_idx` (`initiator_id`,`status`),
  KEY `trades_recipient_status_idx` (`recipient_id`,`status`),
  CONSTRAINT `point_system_trades_cancelled_by_id_foreign` FOREIGN KEY (`cancelled_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `point_system_trades_initiator_id_foreign` FOREIGN KEY (`initiator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `point_system_trades_recipient_id_foreign` FOREIGN KEY (`recipient_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.point_system_trades: ~0 rows (approximately)

-- Dumping structure for table flarum.point_system_transactions
CREATE TABLE IF NOT EXISTS `point_system_transactions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `amount` int(11) NOT NULL,
  `reason` varchar(64) NOT NULL,
  `reference_type` varchar(64) DEFAULT NULL,
  `reference_id` int(10) unsigned DEFAULT NULL,
  `meta` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `point_system_transactions_user_id_created_at_index` (`user_id`,`created_at`),
  KEY `point_system_transactions_reason_index` (`reason`),
  CONSTRAINT `point_system_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.point_system_transactions: ~2 rows (approximately)
INSERT INTO `point_system_transactions` (`id`, `user_id`, `amount`, `reason`, `reference_type`, `reference_id`, `meta`, `created_at`) VALUES
	(1, 1, 1000, 'admin.adjustment', NULL, NULL, NULL, '2026-12-15 15:39:14'),
	(2, 1, 1000, 'admin.adjustment', NULL, NULL, NULL, '2026-12-15 15:39:17');

-- Dumping structure for table flarum.point_system_user_points
CREATE TABLE IF NOT EXISTS `point_system_user_points` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `balance` int(11) NOT NULL DEFAULT 0,
  `lifetime` int(11) NOT NULL DEFAULT 0,
  `current_avatar_decoration_id` int(10) unsigned DEFAULT NULL,
  `current_name_decoration_id` int(10) unsigned DEFAULT NULL,
  `current_cover_decoration_id` int(10) unsigned DEFAULT NULL,
  `current_title_decoration_id` int(10) unsigned DEFAULT NULL,
  `current_post_hl_decoration_id` int(10) unsigned DEFAULT NULL,
  `last_daily_bonus_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `point_system_user_points_user_id_unique` (`user_id`),
  CONSTRAINT `point_system_user_points_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.point_system_user_points: ~0 rows (approximately)
INSERT INTO `point_system_user_points` (`id`, `user_id`, `balance`, `lifetime`, `current_avatar_decoration_id`, `current_name_decoration_id`, `current_cover_decoration_id`, `current_title_decoration_id`, `current_post_hl_decoration_id`, `last_daily_bonus_at`, `created_at`, `updated_at`) VALUES
	(1, 1, 2000, 2000, NULL, NULL, NULL, NULL, NULL, '2026-12-15 12:01:16', NULL, NULL);

-- Dumping structure for table flarum.post_likes
CREATE TABLE IF NOT EXISTS `post_likes` (
  `post_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`post_id`,`user_id`),
  KEY `canela_post_likes_user_id_index` (`user_id`),
  CONSTRAINT `post_likes_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `post_likes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.post_likes: ~0 rows (approximately)

-- Dumping structure for table flarum.post_mentions_group
CREATE TABLE IF NOT EXISTS `post_mentions_group` (
  `post_id` int(10) unsigned NOT NULL,
  `mentions_group_id` int(10) unsigned NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`post_id`,`mentions_group_id`),
  KEY `post_mentions_group_mentions_group_id_foreign` (`mentions_group_id`),
  CONSTRAINT `post_mentions_group_mentions_group_id_foreign` FOREIGN KEY (`mentions_group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `post_mentions_group_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.post_mentions_group: ~0 rows (approximately)

-- Dumping structure for table flarum.post_mentions_post
CREATE TABLE IF NOT EXISTS `post_mentions_post` (
  `post_id` int(10) unsigned NOT NULL,
  `mentions_post_id` int(10) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`post_id`,`mentions_post_id`),
  KEY `post_mentions_post_mentions_post_id_foreign` (`mentions_post_id`),
  CONSTRAINT `post_mentions_post_mentions_post_id_foreign` FOREIGN KEY (`mentions_post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `post_mentions_post_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.post_mentions_post: ~0 rows (approximately)

-- Dumping structure for table flarum.post_mentions_tag
CREATE TABLE IF NOT EXISTS `post_mentions_tag` (
  `post_id` int(10) unsigned NOT NULL,
  `mentions_tag_id` int(10) unsigned NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`post_id`,`mentions_tag_id`),
  KEY `post_mentions_tag_mentions_tag_id_foreign` (`mentions_tag_id`),
  CONSTRAINT `post_mentions_tag_mentions_tag_id_foreign` FOREIGN KEY (`mentions_tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE,
  CONSTRAINT `post_mentions_tag_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.post_mentions_tag: ~0 rows (approximately)

-- Dumping structure for table flarum.post_mentions_user
CREATE TABLE IF NOT EXISTS `post_mentions_user` (
  `post_id` int(10) unsigned NOT NULL,
  `mentions_user_id` int(10) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`post_id`,`mentions_user_id`),
  KEY `post_mentions_user_mentions_user_id_foreign` (`mentions_user_id`),
  CONSTRAINT `post_mentions_user_mentions_user_id_foreign` FOREIGN KEY (`mentions_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `post_mentions_user_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.post_mentions_user: ~0 rows (approximately)

-- Dumping structure for table flarum.post_user
CREATE TABLE IF NOT EXISTS `post_user` (
  `post_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`post_id`,`user_id`),
  KEY `post_user_user_id_foreign` (`user_id`),
  CONSTRAINT `post_user_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `post_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.post_user: ~0 rows (approximately)

-- Dumping structure for table flarum.posts
CREATE TABLE IF NOT EXISTS `posts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `discussion_id` int(10) unsigned NOT NULL,
  `number` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `type` varchar(100) DEFAULT NULL,
  `content` mediumtext DEFAULT NULL COMMENT ' ',
  `edited_at` datetime DEFAULT NULL,
  `edited_user_id` int(10) unsigned DEFAULT NULL,
  `hidden_at` datetime DEFAULT NULL,
  `hidden_user_id` int(10) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `is_private` tinyint(1) NOT NULL DEFAULT 0,
  `is_approved` tinyint(1) NOT NULL DEFAULT 1,
  `canela_notice` varchar(16) DEFAULT NULL,
  `canela_notice_since` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `posts_discussion_id_number_unique` (`discussion_id`,`number`),
  KEY `posts_edited_user_id_foreign` (`edited_user_id`),
  KEY `posts_hidden_user_id_foreign` (`hidden_user_id`),
  KEY `posts_discussion_id_number_index` (`discussion_id`,`number`),
  KEY `posts_discussion_id_created_at_index` (`discussion_id`,`created_at`),
  KEY `posts_user_id_created_at_index` (`user_id`,`created_at`),
  KEY `posts_type_index` (`type`),
  KEY `posts_type_created_at_index` (`type`,`created_at`),
  FULLTEXT KEY `content` (`content`),
  CONSTRAINT `posts_discussion_id_foreign` FOREIGN KEY (`discussion_id`) REFERENCES `discussions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `posts_edited_user_id_foreign` FOREIGN KEY (`edited_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `posts_hidden_user_id_foreign` FOREIGN KEY (`hidden_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.posts: ~1 rows (approximately)
INSERT INTO `posts` (`id`, `discussion_id`, `number`, `created_at`, `user_id`, `type`, `content`, `edited_at`, `edited_user_id`, `hidden_at`, `hidden_user_id`, `ip_address`, `is_private`, `is_approved`, `canela_notice`, `canela_notice_since`) VALUES
	(23, 13, 1, '2026-12-15 15:40:09', 1, 'comment', '<t><p>Test</p></t>', NULL, NULL, NULL, NULL, '2.147.56.246', 0, 1, NULL, NULL);

-- Dumping structure for table flarum.queue_failed_jobs
CREATE TABLE IF NOT EXISTS `queue_failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text DEFAULT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `queue_failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.queue_failed_jobs: ~0 rows (approximately)

-- Dumping structure for table flarum.queue_jobs
CREATE TABLE IF NOT EXISTS `queue_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `queue_jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.queue_jobs: ~0 rows (approximately)

-- Dumping structure for table flarum.registration_tokens
CREATE TABLE IF NOT EXISTS `registration_tokens` (
  `token` varchar(100) NOT NULL,
  `payload` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `provider` varchar(255) NOT NULL,
  `identifier` varchar(255) NOT NULL,
  `user_attributes` text DEFAULT NULL,
  PRIMARY KEY (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.registration_tokens: ~0 rows (approximately)

-- Dumping structure for table flarum.settings
CREATE TABLE IF NOT EXISTS `settings` (
  `key` varchar(100) NOT NULL,
  `value` text DEFAULT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.settings: ~93 rows (approximately)
INSERT INTO `settings` (`key`, `value`) VALUES
	('allow_hide_own_posts', 'reply'),
	('allow_post_editing', 'reply'),
	('allow_renaming', '10'),
	('allow_sign_up', '1'),
	('allow_user_color_scheme', '0'),
	('avatar_driver', 'default'),
	('canela.ai_schema', '1'),
	('canela.ai_translation_schema', '1'),
	('canela.badges_schema', '1'),
	('canela.marked_unread_schema', '1'),
	('canela.messages_schema', '1'),
	('canela.stats_visitor_salt', 'd2c24cbfcc2fc125e10799784fc39e4e'),
	('canela.system_messages_schema', '1'),
	('color_scheme', 'dark'),
	('custom_header', ''),
	('custom_less', '/*Founder*/\n.fa-shield-halved,\n.fa-shield {\n  position: relative;\n  display: inline-block;\n  vertical-align: middle;\n  background: linear-gradient(\n    135deg,\n    #3b2a14 0%,\n    #a87620 25%,\n    #ffe9a8 48%,\n    #c98b1e 68%,\n    #4a3315 100%\n  );\n  background-size: 250% auto;\n  -webkit-background-clip: text;\n  background-clip: text;\n  color: transparent;\n  -webkit-text-fill-color: transparent;\n  animation: founderShieldMetal 5s ease-in-out infinite;\n  filter:\n    drop-shadow(0 0 2px rgba(255, 140, 20, 0.35))\n    drop-shadow(0 0 7px rgba(90, 30, 0, 0.6));\n}\n.fa-shield-halved::after,\n.fa-shield::after {\n  content: "";\n  position: absolute;\n  inset: -9px -8px;\n  pointer-events: none;\n  background-image:\n    radial-gradient(circle 1.2px at 22% 86%, rgba(255, 205, 90, 0.95) 0%, transparent 100%),\n    radial-gradient(circle 1px at 78% 90%, rgba(255, 90, 15, 0.9) 0%, transparent 100%),\n    radial-gradient(circle 1px at 54% 78%, rgba(255, 232, 150, 0.85) 0%, transparent 100%),\n    radial-gradient(circle 0.8px at 36% 68%, rgba(255, 55, 0, 0.75) 0%, transparent 100%),\n    radial-gradient(circle 0.8px at 70% 64%, rgba(255, 175, 50, 0.7) 0%, transparent 100%);\n  background-repeat: no-repeat;\n  opacity: 0;\n  animation: founderShieldEmbers 3.4s ease-out infinite;\n}\n@keyframes founderShieldMetal {\n  0%, 100% {\n    background-position: 0% center;\n    filter:\n      drop-shadow(0 0 2px rgba(255, 140, 20, 0.3))\n      drop-shadow(0 0 6px rgba(90, 25, 0, 0.55));\n  }\n  50% {\n    background-position: 100% center;\n    filter:\n      drop-shadow(0 0 4px rgba(255, 190, 70, 0.55))\n      drop-shadow(0 0 10px rgba(170, 55, 0, 0.55));\n  }\n}\n@keyframes founderShieldEmbers {\n  0% {\n    opacity: 0;\n    transform: translateY(5px) scale(0.85);\n  }\n  25% {\n    opacity: 0.9;\n  }\n  75% {\n    opacity: 0.45;\n  }\n  100% {\n    opacity: 0;\n    transform: translateY(-9px) scale(1.05);\n  }\n}\n/*Senior Developer*/\n.fa-laptop-code {\n  position: relative;\n  display: inline-block;\n  vertical-align: middle;\n  background: linear-gradient(\n    125deg,\n    #08324a 0%,\n    #1e88e5 25%,\n    #b8f2ff 48%,\n    #00b4d8 70%,\n    #06263a 100%\n  );\n  background-size: 250% auto;\n  -webkit-background-clip: text;\n  background-clip: text;\n  color: transparent;\n  -webkit-text-fill-color: transparent;\n  animation: seniorDevPulse 4.8s ease-in-out infinite;\n  filter:\n    drop-shadow(0 0 2px rgba(0, 190, 255, 0.35))\n    drop-shadow(0 0 6px rgba(0, 90, 160, 0.45));\n}\n.fa-laptop-code::after {\n  content: "";\n  position: absolute;\n  left: 10%;\n  right: 10%;\n  bottom: -3px;\n  height: 1.5px;\n  border-radius: 50%;\n  background: linear-gradient(90deg, transparent, #4de8ff, transparent);\n  opacity: 0.55;\n  animation: seniorDevScan 3.2s ease-in-out infinite;\n  pointer-events: none;\n}\n@keyframes seniorDevPulse {\n  0%, 100% {\n    background-position: 0% center;\n    filter:\n      drop-shadow(0 0 2px rgba(0, 190, 255, 0.3))\n      drop-shadow(0 0 5px rgba(0, 80, 140, 0.4));\n  }\n  50% {\n    background-position: 100% center;\n    filter:\n      drop-shadow(0 0 4px rgba(100, 220, 255, 0.65))\n      drop-shadow(0 0 10px rgba(0, 160, 255, 0.5));\n  }\n}\n@keyframes seniorDevScan {\n  0%, 100% {\n    transform: scaleX(0.6);\n    opacity: 0.25;\n  }\n  50% {\n    transform: scaleX(1);\n    opacity: 0.85;\n  }\n}\n\n/*Fix show profile for android*/\n@media (max-width: 767px) {\n  .App-drawer .SessionDropdown {\n    position: relative !important;\n  }\n  .App-drawer .SessionDropdown .Dropdown-menu {\n    position: absolute !important;\n    top: 100% !important;\n    bottom: auto !important;\n    margin-top: 6px !important;\n    transform: none !important;\n    max-height: none !important;\n  }\n}\n'),
	('custom_less_error', ''),
	('default_locale', 'fa'),
	('default_route', '/tags'),
	('display_name_driver', 'username'),
	('ernestdefoe-duskline.accent', 'coral'),
	('ernestdefoe-duskline.hero_image', ''),
	('ernestdefoe-duskline.hero_mode', 'fixed'),
	('ernestdefoe-duskline.hero_scene', 'golden'),
	('ernestdefoe-duskline.hero_video', 'https://uploadkon.ir/uploads/dd7515_26IMG-۲۰۲۶۱۲۱۵-۱۲۰۲۵۵.jpg'),
	('ernestdefoe-duskline.paint_shop', ''),
	('ernestdefoe-duskline.profile_sky', ''),
	('ernestdefoe-lobby.accent', 'blue'),
	('ernestdefoe-lobby.show_online', ''),
	('ernestdefoe-masthead.accent', 'primary'),
	('ernestdefoe-masthead.bar', ''),
	('ernestdefoe-masthead.footer_links', '[]'),
	('ernestdefoe-masthead.ground', ''),
	('ernestdefoe-masthead.ground_dark', ''),
	('ernestdefoe-masthead.hero_style', ''),
	('ernestdefoe-masthead.monogram', ''),
	('ernestdefoe-masthead.preset', 'sunday'),
	('ernestdefoe-masthead.show_name', ''),
	('ernestdefoe-masthead.strip', ''),
	('ernestdefoe-masthead.tagline', ''),
	('ernestdefoe-skylight.bg_img1', 'skylight-bg-vkmmythe.webp'),
	('ernestdefoe-skylight.bg_img2', 'skylight-bg-cn37tdra.webp'),
	('ernestdefoe-skylight.defaults', '{"bg":"img2"}'),
	('extensions_enabled', '["flarum-flags","flarum-tags","flarum-approval","flarum-statistics","flarum-mentions","ramon-point-system","linkrobins-badge-labels","flarum-suspend","flarum-subscriptions","flarum-sticky","flarum-messages","flarum-markdown","flarum-lock","flarum-likes","flarum-lang-persian","flarum-emoji","flarum-bbcode","ernestdefoe-tag-covers","ernestdefoe-duskline"]'),
	('flarum-core.notify_admins_on_abandoned', ''),
	('flarum-markdown.mdarea', '1'),
	('flarum-mentions.allow_username_format', '1'),
	('flarum-messages.allow_delete_own_messages', '-1'),
	('flarum-tags.max_primary_tags', '1'),
	('flarum-tags.max_secondary_tags', '3'),
	('flarum-tags.min_primary_tags', '4'),
	('flarum-tags.min_secondary_tags', '0'),
	('fontawesome_cdn_url', ''),
	('fontawesome_kit_url', ''),
	('fontawesome_source', 'local'),
	('forum_description', 'آریانا گیم بهترین و اختصاصی ترین سرور ایران'),
	('forum_title', 'انجمن آریانا گیم'),
	('huseyinfiliz-custom-profile-page.default_template', '👑 FOUNDER OF ARIANA\n\n✦ بنیان‌گذار و مدیر ارشد انجمن آریانا ✦\n\n---\n\n««هر مجموعه بزرگی با یک ایده آغاز می‌شود؛ اما ساختن آن به تلاش، تعهد و پشتکار نیاز دارد.»»\n\n🏆 مشخصات مدیریتی\n\n- نام: Mohamad\n- سمت: Founder\n- مسئولیت: بنیان‌گذار آریانا\n- حوزه فعالیت: مدیریت و توسعه مجموعه\n- وضعیت: فعال\n\n---\n\n⚜️ مسئولیت‌ها\n\n- مدیریت کل مجموعه آریانا\n- نظارت بر عملکرد تیم مدیریت\n- تصمیم‌گیری درباره سیاست‌های مجموعه\n- نظارت بر توسعه و پیشرفت پروژه\n- حفظ کیفیت و استانداردهای انجمن\n\n---\n\n💎 درباره من\n\nمن بنیان‌گذار مجموعه آریانا هستم. هدف من ساخت محیطی حرفه‌ای، پویا و قابل اعتماد برای بازیکنان و اعضای جامعه آریانا است.\n\n---\n\nARIANA COMMUNITY\n\nBUILT WITH VISION. POWERED BY COMMUNITY.\n\n© Ariana Network'),
	('huseyinfiliz-custom-profile-page.tab_icon', 'fas fa-crown'),
	('huseyinfiliz-custom-profile-page.tab_title', 'تالار افتخارات'),
	('huseyinfiliz-custom-profile-page.url_slug', 'honors'),
	('linkrobins-badge-labels.layout', 'below'),
	('linkrobins-badge-labels.phone', '1'),
	('linkrobins-badge-labels.post_count', ''),
	('locale_revision', '1797348248.937'),
	('logo_email_copy_path', NULL),
	('logo_email_copy_size', NULL),
	('logo_path', NULL),
	('mail_driver', 'smtp'),
	('mail_encryption', 'ssl'),
	('mail_format', 'multipart'),
	('mail_from', 'noreply@127.0.0.1'),
	('mail_host', 'smtp.gmail.com'),
	('mail_password', 'larvzqylwrwmvdyx'),
	('mail_port', '465'),
	('mail_smtp_verify_peer', '1'),
	('mail_username', 'arianagamerpg@gmail.com'),
	('point-system.auto_group_enabled', '0'),
	('point-system.currency_name', 'امتیاز'),
	('point-system.daily_login_bonus', '3'),
	('point-system.enabled', '1'),
	('point-system.lifetime_enabled', '1'),
	('point-system.points_per_discussion', '0'),
	('point-system.points_per_like_received', '1'),
	('point-system.points_per_post', '0'),
	('point-system.points_per_registration', '10'),
	('point-system.show_in_post_header', '0'),
	('point-system.show_in_user_profile', '1'),
	('point-system.trade_enabled', '0'),
	('slug_driver_Flarum\\User\\User', 'default'),
	('theme_colored_header', '1'),
	('theme_primary_color', '#ffffff'),
	('theme_secondary_color', '#ffffff'),
	('version', '2.0.2'),
	('welcome_message', 'ورود شما به انجمن را خوشامد میگوییم!'),
	('welcome_title', 'انجمن آریانا گیم');

-- Dumping structure for table flarum.tag_covers
CREATE TABLE IF NOT EXISTS `tag_covers` (
  `tag_id` int(10) unsigned NOT NULL,
  `path` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `logo_path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`tag_id`),
  CONSTRAINT `tag_covers_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.tag_covers: ~0 rows (approximately)

-- Dumping structure for table flarum.tag_user
CREATE TABLE IF NOT EXISTS `tag_user` (
  `user_id` int(10) unsigned NOT NULL,
  `tag_id` int(10) unsigned NOT NULL,
  `marked_as_read_at` datetime DEFAULT NULL,
  `is_hidden` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_id`,`tag_id`),
  KEY `tag_user_tag_id_foreign` (`tag_id`),
  CONSTRAINT `tag_user_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tag_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.tag_user: ~0 rows (approximately)

-- Dumping structure for table flarum.tags
CREATE TABLE IF NOT EXISTS `tags` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `position` int(11) DEFAULT NULL,
  `parent_id` int(10) unsigned DEFAULT NULL,
  `default_sort` varchar(50) DEFAULT NULL,
  `is_restricted` tinyint(1) NOT NULL DEFAULT 0,
  `is_hidden` tinyint(1) NOT NULL DEFAULT 0,
  `discussion_count` int(10) unsigned NOT NULL DEFAULT 0,
  `last_posted_at` datetime DEFAULT NULL,
  `last_posted_discussion_id` int(10) unsigned DEFAULT NULL,
  `last_posted_user_id` int(10) unsigned DEFAULT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `tags_slug_unique` (`slug`),
  KEY `tags_parent_id_foreign` (`parent_id`),
  KEY `tags_last_posted_user_id_foreign` (`last_posted_user_id`),
  KEY `tags_last_posted_discussion_id_foreign` (`last_posted_discussion_id`),
  CONSTRAINT `tags_last_posted_discussion_id_foreign` FOREIGN KEY (`last_posted_discussion_id`) REFERENCES `discussions` (`id`) ON DELETE SET NULL,
  CONSTRAINT `tags_last_posted_user_id_foreign` FOREIGN KEY (`last_posted_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `tags_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `tags` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.tags: ~0 rows (approximately)

-- Dumping structure for table flarum.unsubscribe_tokens
CREATE TABLE IF NOT EXISTS `unsubscribe_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `email_type` varchar(255) NOT NULL,
  `token` varchar(100) NOT NULL,
  `unsubscribed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unsubscribe_tokens_token_unique` (`token`),
  KEY `unsubscribe_tokens_user_id_index` (`user_id`),
  KEY `unsubscribe_tokens_email_type_index` (`email_type`),
  KEY `unsubscribe_tokens_token_index` (`token`),
  KEY `unsubscribe_tokens_user_id_email_type_index` (`user_id`,`email_type`),
  CONSTRAINT `unsubscribe_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.unsubscribe_tokens: ~6 rows (approximately)
INSERT INTO `unsubscribe_tokens` (`id`, `user_id`, `email_type`, `token`, `unsubscribed_at`, `created_at`, `updated_at`) VALUES
	(1, 1, 'messageReceived', 'ekDNVxIEIeqDMODTRn09yX5hhjLOswWiwSR10SYO1KMycuOIgGJDZRejMlyE', NULL, '2026-12-14 09:05:16', NULL),
	(2, 3, 'messageReceived', 'YX92Qy2kY5VVEjbzVerUYgrn6B387HnHdeHrwRzpCBLWVzdD2RxcmzBx5FPi', NULL, '2026-12-14 12:41:41', NULL),
	(3, 1, 'messageReceived', 'hva8wFVV7SwhVbe8yhLslgPelonWRnyS7oVQGG2gsxuK6dkxvwJMgm4EX47W', NULL, '2026-12-14 12:42:32', NULL),
	(4, 3, 'userSuspended', 'J0ZrdYVEaLO2rNomSnrK4IU9jWXKalO47dBhr2x1Sqea15xS1w92qLMjmzvX', NULL, '2026-12-14 12:43:58', NULL),
	(5, 1, 'messageReceived', 'RZd0BaOGF8gvhEvUEkX0vr4n1mZfFjh3eXnL8Z5Wz6JBHg5VWaA84i8f4YYj', NULL, '2026-12-14 12:44:40', NULL),
	(6, 3, 'userSuspended', 'jEmHUsOr7RyVnEFco7sMHmJO2c9LR4obIuW9XcqusuI5rImXcV0hkFFFG9Po', NULL, '2026-12-14 12:44:56', NULL),
	(7, 3, 'userSuspended', 'i3rhlu2dfRhnvozHfNbJZgH9c3NUWjY5fTTaUuMvLicOA4jjPCMc4gG2qxxk', NULL, '2026-12-14 12:46:44', NULL),
	(8, 3, 'messageReceived', 'H04SMpdgwxqHs8znuQZF2tt6h94GotkV1hJreTYnoY8waiKAIXCLTEjfoIH0', NULL, '2026-12-15 05:53:16', NULL);

-- Dumping structure for table flarum.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_email_confirmed` tinyint(1) NOT NULL DEFAULT 0,
  `password` varchar(100) NOT NULL,
  `avatar_url` varchar(100) DEFAULT NULL,
  `has_avatar_2x` tinyint(1) NOT NULL DEFAULT 0,
  `has_avatar_3x` tinyint(1) NOT NULL DEFAULT 0,
  `joined_at` datetime DEFAULT NULL,
  `last_seen_at` datetime DEFAULT NULL,
  `marked_all_as_read_at` datetime DEFAULT NULL,
  `read_notifications_at` datetime DEFAULT NULL,
  `discussion_count` int(10) unsigned NOT NULL DEFAULT 0,
  `comment_count` int(10) unsigned NOT NULL DEFAULT 0,
  `preferences` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`preferences`)),
  `read_flags_at` datetime DEFAULT NULL,
  `suspended_until` datetime DEFAULT NULL,
  `suspend_reason` text DEFAULT NULL,
  `suspend_message` text DEFAULT NULL,
  `canela_bio` text DEFAULT NULL,
  `canela_location` varchar(100) DEFAULT NULL,
  `canela_website` varchar(255) DEFAULT NULL,
  `canela_title` varchar(60) DEFAULT NULL,
  `canela_status_emoji` varchar(32) DEFAULT NULL,
  `canela_status_text` varchar(100) DEFAULT NULL,
  `canela_status_until` datetime DEFAULT NULL,
  `canela_cover_url` varchar(255) DEFAULT NULL,
  `canela_card_bg_url` varchar(255) DEFAULT NULL,
  `canela_birthday` date DEFAULT NULL,
  `canela_trust_level` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `canela_trust_level_locked` tinyint(1) NOT NULL DEFAULT 0,
  `canela_trust_level_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_joined_at_index` (`joined_at`),
  KEY `users_last_seen_at_index` (`last_seen_at`),
  KEY `users_discussion_count_index` (`discussion_count`),
  KEY `users_comment_count_index` (`comment_count`),
  KEY `users_canela_trust_level_index` (`canela_trust_level`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table flarum.users: ~3 rows (approximately)
INSERT INTO `users` (`id`, `username`, `email`, `is_email_confirmed`, `password`, `avatar_url`, `has_avatar_2x`, `has_avatar_3x`, `joined_at`, `last_seen_at`, `marked_all_as_read_at`, `read_notifications_at`, `discussion_count`, `comment_count`, `preferences`, `read_flags_at`, `suspended_until`, `suspend_reason`, `suspend_message`, `canela_bio`, `canela_location`, `canela_website`, `canela_title`, `canela_status_emoji`, `canela_status_text`, `canela_status_until`, `canela_cover_url`, `canela_card_bg_url`, `canela_birthday`, `canela_trust_level`, `canela_trust_level_locked`, `canela_trust_level_at`) VALUES
	(1, 'Mohamad', 'arianagameserver@gmail.com', 1, '$2y$12$8pg/5A0CPZWhLZ7/uVUyA.qFbXaN76SP3d6wvGZbFV9nNfbw//30C', 'dF4cPWFYDBoX1oTI.webp', 1, 1, '2026-12-14 08:35:56', '2026-12-15 17:03:54', '2026-12-15 07:48:13', '2026-12-15 13:17:05', 1, 1, '{"followAfterReply":false,"followAfterCreate":false,"flarum-subscriptions.notify_for_all_posts":false,"duskSky":"night","notify_discussionRenamed_alert":true,"notify_postMentioned_alert":true,"notify_postMentioned_email":false,"notify_userMentioned_alert":true,"notify_userMentioned_email":false,"notify_groupMentioned_alert":true,"notify_groupMentioned_email":false,"notify_userSuspended_alert":true,"notify_userSuspended_email":true,"notify_userUnsuspended_alert":true,"notify_userUnsuspended_email":true,"notify_newPost_alert":true,"notify_newPost_email":true,"notify_messageReceived_email":true,"notify_discussionLocked_alert":true,"notify_postLiked_alert":false,"discloseOnline":true,"indexProfile":true,"locale":null,"colorScheme":"auto","hapticFeedback":true}', '2026-12-15 14:56:17', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL),
	(3, 'Hossein', 'mahdi98276@gmail.com', 1, '$2y$12$L1sGSb8MVsQA0T7Uxjujzeax1awt5xPF8RQSn7.2ETesOy7ttOAEm', NULL, 0, 0, '2026-12-14 16:09:31', '2026-12-14 16:15:35', NULL, '2026-12-14 16:17:17', 0, 0, NULL, NULL, '2038-01-01 00:00:00', 'الکی', 'توف تو روت', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL),
	(4, 'Hasan', 'mohamadhasanabolgazi@gmail.com', 1, '$2y$12$S8pVhtavpQ.KZUMamFp8U.IwpfEktS3HzQtwAJQ2NZ3x0i6a7Pa5W', NULL, 0, 0, '2026-12-15 14:52:46', '2026-12-15 15:30:41', NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
