CREATE DATABASE IF NOT EXISTS easy_redirect
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

CREATE TABLE `easy_redirect`.`short_links` (
                               `id` bigint unsigned NOT NULL AUTO_INCREMENT,
                               `created_at` datetime(3) DEFAULT NULL,
                               `updated_at` datetime(3) DEFAULT NULL,
                               `short_code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
                               `target_url` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL,
                               `redirect_code` bigint DEFAULT '302',
                               `disabled` tinyint(1) DEFAULT NULL,
                               `total_pv` bigint unsigned DEFAULT '0',
                               `total_uv` bigint unsigned DEFAULT '0',
                               `uv_hll_backup` blob,
                               PRIMARY KEY (`id`),
                               UNIQUE KEY `idx_short_links_short_code` (`short_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `easy_redirect`.`whitelist_domains` (
                                     `id` bigint unsigned NOT NULL AUTO_INCREMENT,
                                     `created_at` datetime(3) DEFAULT NULL,
                                     `updated_at` datetime(3) DEFAULT NULL,
                                     `deleted_at` datetime(3) DEFAULT NULL,
                                     `domain` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
                                     PRIMARY KEY (`id`),
                                     UNIQUE KEY `idx_whitelist_domains_domain` (`domain`),
                                     KEY `idx_whitelist_domains_deleted_at` (`deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `easy_redirect`.`daily_stats` (
                               `id` bigint unsigned NOT NULL AUTO_INCREMENT,
                               `created_at` datetime(3) DEFAULT NULL,
                               `updated_at` datetime(3) DEFAULT NULL,
                               `short_link_id` bigint unsigned DEFAULT NULL,
                               `date` date DEFAULT NULL,
                               `pv` bigint unsigned DEFAULT '0',
                               `uv` bigint unsigned DEFAULT '0',
                               PRIMARY KEY (`id`),
                               UNIQUE KEY `uniq_shortlinkid_date` (`short_link_id`,`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
