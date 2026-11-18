CREATE DATABASE IF NOT EXISTS wedwish CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE wedwish;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS uploaded_photos,rsvp_responses,guests,wedding_events,invitations,invitation_templates,users;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE users(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(120) NOT NULL,email VARCHAR(190) NOT NULL UNIQUE,password VARCHAR(255) NOT NULL,role ENUM('admin','customer') NOT NULL DEFAULT 'customer',status ENUM('active','suspended') NOT NULL DEFAULT 'active',created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;
CREATE TABLE invitation_templates(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(120) NOT NULL,description VARCHAR(255),is_active TINYINT(1) NOT NULL DEFAULT 1,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;
CREATE TABLE invitations(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT NOT NULL,template_id INT NULL,slug VARCHAR(40) NOT NULL UNIQUE,bride_name VARCHAR(120) NOT NULL,groom_name VARCHAR(120) NOT NULL,bride_photo VARCHAR(255),groom_photo VARCHAR(255),couple_photo VARCHAR(255),wedding_date DATE NOT NULL,wedding_time TIME NULL,venue VARCHAR(190),address TEXT,maps_url VARCHAR(500),language ENUM('English','Hindi','Gujarati') NOT NULL DEFAULT 'English',personal_message TEXT,primary_color CHAR(7) NOT NULL DEFAULT '#641E32',secondary_color CHAR(7) NOT NULL DEFAULT '#D4AF77',status ENUM('draft','published','removed') NOT NULL DEFAULT 'draft',created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE,FOREIGN KEY(template_id) REFERENCES invitation_templates(id) ON DELETE SET NULL) ENGINE=InnoDB;
CREATE TABLE wedding_events(id INT AUTO_INCREMENT PRIMARY KEY,invitation_id INT NOT NULL,event_name VARCHAR(120) NOT NULL,event_date DATE NULL,event_time TIME NULL,venue VARCHAR(190),FOREIGN KEY(invitation_id) REFERENCES invitations(id) ON DELETE CASCADE) ENGINE=InnoDB;
CREATE TABLE guests(id INT AUTO_INCREMENT PRIMARY KEY,invitation_id INT NOT NULL,name VARCHAR(120) NOT NULL,phone VARCHAR(40),email VARCHAR(190),invitation_status ENUM('not_sent','sent') DEFAULT 'not_sent',created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(invitation_id) REFERENCES invitations(id) ON DELETE CASCADE) ENGINE=InnoDB;
CREATE TABLE rsvp_responses(id INT AUTO_INCREMENT PRIMARY KEY,invitation_id INT NOT NULL,guest_name VARCHAR(120) NOT NULL,phone VARCHAR(40) NOT NULL,attending TINYINT(1) NOT NULL,guest_count TINYINT UNSIGNED NOT NULL DEFAULT 0,message TEXT,ip_hash CHAR(64),created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,UNIQUE KEY unique_guest_rsvp(invitation_id,phone),FOREIGN KEY(invitation_id) REFERENCES invitations(id) ON DELETE CASCADE) ENGINE=InnoDB;
CREATE TABLE uploaded_photos(id INT AUTO_INCREMENT PRIMARY KEY,invitation_id INT NOT NULL,file_name VARCHAR(255) NOT NULL,caption VARCHAR(255),created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(invitation_id) REFERENCES invitations(id) ON DELETE CASCADE) ENGINE=InnoDB;
INSERT INTO invitation_templates(name,description) VALUES
('Royal Gold Theme','Ornate gold details and timeless elegance'),
('Traditional Indian Theme','Classic motifs inspired by Indian celebrations'),
('Floral Pink Theme','Soft florals and romantic blush tones'),
('Minimalist White Theme','Clean typography and quiet sophistication'),
('Luxury Burgundy Theme','Rich burgundy with champagne accents'),
('Royal Red Theme','A bold traditional celebration palette'),
('Modern Black and Gold Theme','Contemporary dark elegance'),
('Pastel Green Theme','Fresh botanical shades and delicate details'),
('Gujarati Wedding Theme','Gujarati-inspired wedding invitation styling'),
('Animated Romantic Theme','A romantic reveal with graceful motion');
-- Demo admin: admin@wedwish.local / password: password
-- Change this password immediately after first login.
INSERT INTO users(name,email,password,role) VALUES('WedWish Admin','admin@wedwish.local','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','admin');
