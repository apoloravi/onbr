-- ============================================
-- Script para criar tabela user_favorites
-- Execute no phpMyAdmin ou mysql CLI
-- ============================================

-- Cria a tabela user_favorites usada pelo endpoint /api/catalog/favorites
CREATE TABLE IF NOT EXISTS user_favorites (
    id VARCHAR(36) PRIMARY KEY,
    user_id VARCHAR(36) NOT NULL,
    content_type VARCHAR(50) NOT NULL,
    content_id VARCHAR(50) NOT NULL,
    content_name VARCHAR(255) DEFAULT '',
    content_poster TEXT DEFAULT NULL,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    UNIQUE KEY unique_user_content (user_id, content_type, content_id),
    INDEX idx_user_id (user_id),
    INDEX idx_content_type (content_type),
    INDEX idx_added_at (added_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Verifica se criou
SHOW CREATE TABLE user_favorites;
