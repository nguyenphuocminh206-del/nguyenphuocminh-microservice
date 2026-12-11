-- Menu Service database for a general Vietnamese beverage shop (MySQL).
-- Safe to rerun: schema and sample rows are added only when missing.

CREATE DATABASE IF NOT EXISTS `menu_db`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `menu_db`;

CREATE TABLE IF NOT EXISTS `categories` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `products` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `price` DECIMAL(19,2) NOT NULL,
  `quantity` INT NOT NULL DEFAULT 0,
  `category_id` BIGINT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_products_category_id` (`category_id`),
  CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`)
    REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `product_images` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `product_id` BIGINT NOT NULL,
  `image_url` VARCHAR(500) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_product_images_product_id` (`product_id`),
  CONSTRAINT `fk_image_product` FOREIGN KEY (`product_id`)
    REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO `categories` (`name`, `description`)
SELECT seed.name, seed.description FROM (
  SELECT 'Trà Sữa' AS name, 'Trà sữa, sữa tươi và các loại topping.' AS description UNION ALL
  SELECT 'Cà Phê', 'Cà phê Việt Nam và cà phê pha máy.' UNION ALL
  SELECT 'Trà Trái Cây', 'Trà trái cây tươi mát.' UNION ALL
  SELECT 'Đá Xay & Sinh Tố', 'Đồ uống xay từ trái cây, sữa và đá.' UNION ALL
  SELECT 'Nước Ép', 'Nước ép trái cây tươi.' UNION ALL
  SELECT 'Ăn Vặt', 'Món ăn nhẹ dùng kèm đồ uống.'
) AS seed
WHERE NOT EXISTS (SELECT 1 FROM `categories` c WHERE c.name = seed.name);

INSERT INTO `products` (`name`, `price`, `quantity`, `category_id`)
SELECT seed.name, seed.price, seed.quantity, c.id
FROM (
  SELECT 'Trà Sữa Trân Châu Đường Đen' AS name, 35000.00 AS price, 100 AS quantity, 'Trà Sữa' AS category_name UNION ALL
  SELECT 'Trà Sữa Ô Long Kem Cheese', 42000.00, 80, 'Trà Sữa' UNION ALL
  SELECT 'Trà Sữa Matcha', 39000.00, 80, 'Trà Sữa' UNION ALL
  SELECT 'Trà Sữa Khoai Môn', 39000.00, 80, 'Trà Sữa' UNION ALL
  SELECT 'Cà Phê Sữa Đá', 25000.00, 100, 'Cà Phê' UNION ALL
  SELECT 'Bạc Xỉu Đá', 29000.00, 100, 'Cà Phê' UNION ALL
  SELECT 'Cà Phê Muối', 35000.00, 80, 'Cà Phê' UNION ALL
  SELECT 'Trà Đào Cam Sả', 38000.00, 80, 'Trà Trái Cây' UNION ALL
  SELECT 'Trà Vải Hoa Hồng', 39000.00, 80, 'Trà Trái Cây' UNION ALL
  SELECT 'Trà Chanh Mật Ong', 30000.00, 80, 'Trà Trái Cây' UNION ALL
  SELECT 'Matcha Đá Xay', 45000.00, 50, 'Đá Xay & Sinh Tố' UNION ALL
  SELECT 'Sinh Tố Bơ', 45000.00, 50, 'Đá Xay & Sinh Tố' UNION ALL
  SELECT 'Sinh Tố Xoài', 42000.00, 50, 'Đá Xay & Sinh Tố' UNION ALL
  SELECT 'Nước Ép Cam', 35000.00, 60, 'Nước Ép' UNION ALL
  SELECT 'Nước Ép Dưa Hấu', 32000.00, 60, 'Nước Ép' UNION ALL
  SELECT 'Nước Ép Thơm', 35000.00, 60, 'Nước Ép' UNION ALL
  SELECT 'Khoai Tây Chiên', 30000.00, 40, 'Ăn Vặt' UNION ALL
  SELECT 'Bánh Tiramisu', 45000.00, 25, 'Ăn Vặt'
) AS seed
JOIN `categories` c ON c.name = seed.category_name
WHERE NOT EXISTS (SELECT 1 FROM `products` p WHERE p.name = seed.name);
