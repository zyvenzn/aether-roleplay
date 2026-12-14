-- Phase 0 local development schema only. Never run in production without approval and backup.
CREATE TABLE IF NOT EXISTS accounts (
 account_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 username VARCHAR(24) NOT NULL,
 password_hash VARCHAR(255) NOT NULL,
 email VARCHAR(120) NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 last_login_at TIMESTAMP NULL DEFAULT NULL,
 account_status ENUM('active','suspended','banned') NOT NULL DEFAULT 'active',
 PRIMARY KEY (account_id), UNIQUE KEY uq_accounts_username (username), UNIQUE KEY uq_accounts_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS characters (
 character_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 account_id BIGINT UNSIGNED NOT NULL,
 first_name VARCHAR(24) NOT NULL,
 last_name VARCHAR(24) NOT NULL,
 birth_date DATE NULL,
 gender ENUM('male','female','other') NOT NULL DEFAULT 'other',
 skin_id SMALLINT UNSIGNED NOT NULL DEFAULT 0,
 cash BIGINT UNSIGNED NOT NULL DEFAULT 500,
 bank_balance BIGINT UNSIGNED NOT NULL DEFAULT 0,
 pos_x FLOAT NOT NULL DEFAULT 1481.0,
 pos_y FLOAT NOT NULL DEFAULT -1771.0,
 pos_z FLOAT NOT NULL DEFAULT 18.8,
 pos_angle FLOAT NOT NULL DEFAULT 0.0,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 PRIMARY KEY (character_id), KEY idx_characters_account (account_id),
 CONSTRAINT fk_characters_account FOREIGN KEY (account_id) REFERENCES accounts(account_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE IF NOT EXISTS audit_logs (
 log_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
 account_id BIGINT UNSIGNED NULL,
 character_id BIGINT UNSIGNED NULL,
 event_type VARCHAR(48) NOT NULL,
 details JSON NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY (log_id), KEY idx_audit_account_time (account_id,created_at), KEY idx_audit_character_time (character_id,created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
