-- Database for Inventory Service (MySQL)
-- Safe to run more than once; Spring Boot also seeds sample inventory data.

CREATE DATABASE IF NOT EXISTS `inventory_db`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `inventory_db`;

CREATE TABLE IF NOT EXISTS `ingredients` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(200) NOT NULL,
  `unit` VARCHAR(50) NOT NULL,
  `quantity` INT NOT NULL,
  `min_threshold` INT NOT NULL DEFAULT 100,
  `updated_at` DATETIME(6) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `product_ingredients` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `product_id` BIGINT NOT NULL,
  `ingredient_id` BIGINT NOT NULL,
  `amount_required` INT NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_product_ingredients_product_id` (`product_id`),
  KEY `idx_product_ingredients_ingredient_id` (`ingredient_id`),
  CONSTRAINT `fk_product_ingredients_ingredient`
    FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`)
    ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `inventory_transactions` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `order_id` BIGINT NULL,
  `ingredient_id` BIGINT NOT NULL,
  `ingredient_name` VARCHAR(200) NOT NULL,
  `change_amount` INT NOT NULL,
  `remaining_quantity` INT NOT NULL,
  `note` VARCHAR(500) NULL,
  `created_at` DATETIME(6) NULL,
  PRIMARY KEY (`id`),
  KEY `idx_inventory_transactions_order_id` (`order_id`),
  KEY `idx_inventory_transactions_ingredient_id` (`ingredient_id`)
) ENGINE=InnoDB;
