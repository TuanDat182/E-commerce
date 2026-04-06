
CREATE DATABASE IF NOT EXISTS `e-commerce`;
USE `e-commerce`;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `feedback`, `cart_items`, `orderitems`, `orders`, `user_addresses`, `customerprofile`, `products`, `users`, `categories`, `brands`;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE `brands` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL,
    `logo` VARCHAR(255) DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE `categories` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL,
    `icon_url` VARCHAR(255) DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE `users` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `email` VARCHAR(255) UNIQUE NOT NULL,
    `password` VARCHAR(255) NOT NULL,
    `role` ENUM('admin', 'user') DEFAULT 'user',
    `createAt` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `reset_token` VARCHAR(255) DEFAULT NULL,
    `token_expiry` DATETIME DEFAULT NULL,
    `is_active` TINYINT(1) DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE `products` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL,
    `category_id` INT,
    `brand_id` INT,
    `image` VARCHAR(255),
    `price` DECIMAL(15,2),
    `discount` DECIMAL(15,2) DEFAULT 0,
    `description` TEXT,
    `stock` INT DEFAULT 0,
    `sold_count` INT DEFAULT 0,
    `createAt` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`category_id`) REFERENCES `categories`(`id`) ON DELETE SET NULL,
    FOREIGN KEY (`brand_id`) REFERENCES `brands`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE `customerprofile` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `userId` INT NOT NULL,
    `fullName` VARCHAR(255),
    `birthday` DATETIME,
    `phone` VARCHAR(20),
    `address` TEXT,
    FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `user_addresses` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT NOT NULL,
    `full_name` VARCHAR(255),
    `phone` VARCHAR(20),
    `address` TEXT,
    `is_default` TINYINT(1) DEFAULT 0,
    FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 5. Tạo các bảng giao dịch
CREATE TABLE `orders` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `userId` INT NOT NULL,
    `shippingAddress` TEXT,
    `totalAmount` DECIMAL(15,2),
    `orderStatus` ENUM('pending', 'cancelled', 'completed') DEFAULT 'pending',
    `createAt` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updatedAt` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `orderitems` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `orderId` INT NOT NULL,
    `productId` INT,
    `quantity` INT DEFAULT 1,
    `price` DECIMAL(15,2),
    `salePrice` DECIMAL(15,2),
    FOREIGN KEY (`orderId`) REFERENCES `orders`(`id`) ON DELETE CASCADE,
    FOREIGN KEY (`productId`) REFERENCES `products`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE `cart_items` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT NOT NULL,
    `product_id` INT NOT NULL,
    `product_name` VARCHAR(255),
    `product_image` VARCHAR(255),
    `price` DECIMAL(15,2),
    `quantity` INT DEFAULT 1,
    `color` VARCHAR(50),
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
    FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `feedback` (
    `id` INT(11) NOT NULL AUTO_INCREMENT,
    `userId` INT(11) NOT NULL,
    `productId` INT(11) NOT NULL,
    `orderId` INT(11) NOT NULL,
    `rating` TINYINT NOT NULL COMMENT 'Đánh giá từ 1 đến 5 sao',
    `comment` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `admin_reply` TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
    `createAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updatedAt` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `repliedAt` TIMESTAMP NULL DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uq_user_product_order_feedback` (`userId`, `productId`, `orderId`),
    CONSTRAINT `fk_feedback_user` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_feedback_product` FOREIGN KEY (`productId`) REFERENCES `products` (`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_feedback_order` FOREIGN KEY (`orderId`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
    CONSTRAINT `chk_rating` CHECK (`rating` >= 1 AND `rating` <= 5)
) ENGINE=InnoDB;

-- 6. Chèn dữ liệu mẫu
INSERT INTO `brands` (`id`, `name`) VALUES 
(1, 'Giant'), (2, 'Trek'), (3, 'Twitter'), (4, 'Tsunami');

INSERT INTO `categories` (`id`, `name`) VALUES 
(1, 'Xe đạp đua'), (2, 'Xe đạp đường trường'), (3, 'Xe đạp Fixed Gear'), (4, 'Xe đạp leo núi');

INSERT INTO `users` (`id`, `email`, `password`, `role`) VALUES 
(15, 'tuandat16112006@gmail.com', '$2y$10$bpvSGFmQLAJ1fhtEdOjUUeaMBggPMyr/Asg7FH.WXub...', 'admin'),
(16, 'ttd11.2006@gmail.com', '$2y$10$MQAtrdGiGw4j/dGlwwbKKOZBP2aHNmv6bXcpDbYrvjc...', 'user'),
(18, 'tuandat@gmail.com', '$2y$10$oqq5V7f1CfiJLWynC2qnN.e3gHE9L44AbqjYBbVau4t...', 'user');

INSERT INTO `products` (`id`, `name`, `category_id`, `brand_id`, `image`, `price`, `discount`, `description`, `stock`, `sold_count`) VALUES 
-- Nhóm Xe Đua (Category 1)
(1, 'Giant TCR Advanced V1', 1, 1, 'xedapdua_giant_v1.jpg', 15500000, 0, 'Xe đua chuyên nghiệp khung carbon', 5, 0),
(2, 'Giant TCR Advanced V2', 1, 1, 'xedapdua_giant_v2.jpg', 16200000, 0, 'Phiên bản nâng cấp bộ truyền động', 2, 1),
(3, 'Giant TCR Advanced V3', 1, 1, 'xedapdua_giant_v3.jpg', 17500000, 14000000, 'Dòng xe đua cao cấp cho vận động viên', 2, 0),
(4, 'Trek Madone SLR V1', 1, 2, 'xedapdua_trek_v1.jpg', 25000000, 0, 'Thiết kế khí động học vượt trội', 4, 0),
(5, 'Trek Madone SLR V2', 1, 2, 'xedapdua_trek_v2.jpg', 26500000, 0, 'Trọng lượng siêu nhẹ, tốc độ tối đa', 2, 0),
(6, 'Trek Madone SLR V3', 1, 2, 'xedapdua_trek_v3.jpg', 28000000, 0, 'Phiên bản giới hạn màu sắc đặc biệt', 3, 0),
(7, 'Trek Madone SLR V4', 1, 2, 'xedapdua_trek_v4.jpg', 29000000, 23200000, 'Trang bị bộ group set điện tử', 1, 0),
(8, 'Trek Madone SLR V5', 1, 2, 'xedapdua_trek_v5.jpg', 31000000, 0, 'Đỉnh cao công nghệ xe đạp đua', 2, 0),
(9, 'Twitter R10 V1', 1, 3, 'xedapdua_twitter_v1.jpg', 12000000, 0, 'Xe đua giá rẻ cho người mới bắt đầu', 6, 0),
(10, 'Twitter R10 V2', 1, 3, 'xedapdua_twitter_v2.jpg', 13500000, 0, 'Khung nhôm siêu nhẹ bền bỉ', 4, 0),
(11, 'Twitter R10 V3', 1, 3, 'xedapdua_twitter_v3.jpg', 14000000, 11200000, 'Thiết kế trẻ trung năng động', 5, 1),

-- Nhóm Xe Đường Trường (Category 2)
(12, 'Giant AnyRoad V1', 2, 1, 'xedapduongtruong_giant_v1.jpg', 14500000, 0, 'Thích hợp cho những chuyến đi dài', 7, 0),
(13, 'Giant AnyRoad V2', 2, 1, 'xedapduongtruong_giant_v2.jpg', 15000000, 0, 'Êm ái trên mọi cung đường trường', 4, 0),
(26, 'Giant ATX 100', 2, 1, '6971705144977_itc.jpg', 15000000, 0, 'Xe đạp dáng đẹp, chạy nhanh', 6, 0),

-- Nhóm Fixed Gear (Category 3)
(14, 'Tsunami SNM100 V1', 3, 4, 'xedapfixedgear_tsunami_v1.jpg', 7500000, 0, 'Fixed gear quốc dân cho giới trẻ', 8, 3),
(15, 'Tsunami SNM100 V2', 3, 4, 'xedapfixedgear_tsunami_v2.jpg', 8200000, 0, 'Màu sắc tối giản cá tính', 3, 5),
(16, 'Tsunami SNM100 V3', 3, 4, 'xedapfixedgear_tsunami_v3.jpg', 8500000, 0, 'Trọng lượng nhẹ dễ biểu diễn', 3, 3),

-- Nhóm Xe Leo Núi (Category 4)
(17, 'Giant ATX V1', 4, 1, 'xedapleonui_giant_v1.jpg', 9500000, 0, 'Xe leo núi bền bỉ đa dụng', 11, 0),
(18, 'Giant ATX V2', 4, 1, 'xedapleonui_giant_v2.jpg', 10200000, 0, 'Phuộc nhún êm ái cho đường gồ ghề', 9, 0),
(19, 'Giant ATX V3', 4, 1, 'xedapleonui_giant_v3.jpg', 11000000, 8800000, 'Hệ thống phanh đĩa an toàn', 5, 0),
(20, 'Trek Marlin V1', 4, 2, 'xedapleonui_trek_v1.jpg', 18000000, 0, 'Đẳng cấp xe địa hình Trek', 4, 0),
(21, 'Trek Marlin V2', 4, 2, 'xedapleonui_trek_v2.jpg', 19500000, 0, 'Chinh phục mọi đỉnh cao', 3, 0),
(22, 'Trek Marlin V3', 4, 2, 'xedapleonui_trek_v3.jpg', 21000000, 0, 'Khung sườn bảo hành trọn đời', 2, 0),
(23, 'Trek Marlin V4', 4, 2, 'xedapleonui_trek_v4.jpg', 22500000, 0, 'Trang bị phụ kiện cao cấp', 0, 3);

INSERT INTO `customerprofile` (`userId`, `fullName`, `phone`, `address`) VALUES 
(15, 'Tran Tuan Dat', '386122554', '61-LyThaiTo-TanTien-Lagi-BinhThuan'),
(16, 'Dat DepZai', '901234567', '1, Truong Trinh, Tay Thanh');