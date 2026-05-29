-- Servysol Database Schema
CREATE DATABASE IF NOT EXISTS servysol;
USE servysol;

-- Users table
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin', 'user') DEFAULT 'user',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Files table (Excel/Word downloads)
CREATE TABLE IF NOT EXISTS files (
  id VARCHAR(36) PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  url VARCHAR(500) NOT NULL,
  folder VARCHAR(100) DEFAULT 'general',
  fileType VARCHAR(20),
  size INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Windows shortcuts table
CREATE TABLE IF NOT EXISTS windows_shortcuts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  category_id VARCHAR(50) NOT NULL,
  category_title VARCHAR(255) NOT NULL,
  category_description TEXT,
  category_icon VARCHAR(50),
  category_color VARCHAR(50),
  shortcut_keys VARCHAR(100) NOT NULL,
  shortcut_desc TEXT,
  sort_order INT DEFAULT 0
);

-- Indexes
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_files_folder ON files(folder);
CREATE INDEX idx_shortcuts_category ON windows_shortcuts(category_id);