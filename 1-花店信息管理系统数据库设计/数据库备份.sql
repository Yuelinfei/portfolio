-- MySQL dump 10.13  Distrib 5.6.35, for Win64 (x86_64)
--
-- Host: localhost    Database: flower_shop_website
-- ------------------------------------------------------
-- Server version	5.6.35-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `description` text,
  `image_url` varchar(255) DEFAULT NULL,
  `sort_order` int(11) DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`),
  KEY `parent_id` (`parent_id`),
  CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'玫瑰花',NULL,'经典浪漫的玫瑰花系列',NULL,0,1,'2025-07-03 13:02:41'),(2,'百合花',NULL,'纯洁高雅的百合花系列',NULL,0,1,'2025-07-03 13:02:41'),(3,'康乃馨',NULL,'温馨感恩的康乃馨系列',NULL,0,1,'2025-07-03 13:02:41'),(4,'向日葵',NULL,'阳光活力的向日葵系列',NULL,0,1,'2025-07-03 13:02:41'),(5,'混合花束',NULL,'多种花卉搭配的精美花束',NULL,0,1,'2025-07-03 13:02:41'),(6,'郁金香',NULL,'优雅迷人的郁金香系列',NULL,0,1,'2025-07-03 13:02:41'),(7,'满天星',NULL,'浪漫梦幻的满天星系列',NULL,0,1,'2025-07-03 13:02:41'),(8,'雏菊',NULL,'清新可爱的雏菊系列',NULL,0,1,'2025-07-03 13:02:41'),(9,'风信子',NULL,'芬芳馥郁的风信子系列',NULL,0,1,'2025-07-03 13:02:41'),(10,'紫罗兰',NULL,'神秘优雅的紫罗兰系列',NULL,0,1,'2025-07-03 13:02:41'),(11,'薰衣草',NULL,'清香宜人的薰衣草系列',NULL,0,1,'2025-07-03 13:02:41'),(12,'马蹄莲',NULL,'高贵典雅的马蹄莲系列',NULL,0,1,'2025-07-03 13:02:41'),(13,'蝴蝶兰',NULL,'美丽多姿的蝴蝶兰系列',NULL,0,1,'2025-07-03 13:02:41'),(14,'鹤望兰',NULL,'独特奇异的鹤望兰系列',NULL,0,1,'2025-07-03 13:02:41'),(15,'石斛兰',NULL,'娇艳动人的石斛兰系列',NULL,0,1,'2025-07-03 13:02:41'),(16,'芍药',NULL,'富贵华丽的芍药系列',NULL,0,1,'2025-07-03 13:02:41'),(17,'牡丹',NULL,'国色天香的牡丹系列',NULL,0,1,'2025-07-03 13:02:41'),(18,'绣球花',NULL,'丰满圆润的绣球花系列',NULL,0,1,'2025-07-03 13:02:41'),(19,'铃兰',NULL,'纯洁无暇的铃兰系列',NULL,0,1,'2025-07-03 13:02:41'),(20,'鸢尾花',NULL,'神秘浪漫的鸢尾花系列',NULL,0,1,'2025-07-03 13:02:41'),(21,'桔梗花',NULL,'永恒不变的桔梗花系列',NULL,0,1,'2025-07-03 13:02:41'),(22,'勿忘我',NULL,'深情难忘的勿忘我系列',NULL,0,1,'2025-07-03 13:02:41'),(23,'蔷薇花',NULL,'温柔甜美的蔷薇花系列',NULL,0,1,'2025-07-03 13:02:41'),(24,'茉莉花',NULL,'清香淡雅的茉莉花系列',NULL,0,1,'2025-07-03 13:02:41');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupons`
--

DROP TABLE IF EXISTS `coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `coupons` (
  `coupon_id` int(11) NOT NULL AUTO_INCREMENT,
  `coupon_name` varchar(100) NOT NULL,
  `coupon_code` varchar(50) NOT NULL,
  `coupon_type` enum('满减','折扣','免邮') NOT NULL,
  `discount_value` decimal(8,2) NOT NULL,
  `min_order_amount` decimal(10,2) DEFAULT '0.00',
  `max_discount_amount` decimal(8,2) DEFAULT NULL,
  `total_quantity` int(11) NOT NULL,
  `used_quantity` int(11) DEFAULT '0',
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `applicable_categories` text,
  `status` enum('未开始','进行中','已结束','已停用') DEFAULT '未开始',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`coupon_id`),
  UNIQUE KEY `coupon_code` (`coupon_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupons`
--

LOCK TABLES `coupons` WRITE;
/*!40000 ALTER TABLE `coupons` DISABLE KEYS */;
/*!40000 ALTER TABLE `coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deliveries`
--

DROP TABLE IF EXISTS `deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `deliveries` (
  `delivery_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `delivery_company` varchar(100) DEFAULT NULL,
  `tracking_number` varchar(100) DEFAULT NULL,
  `delivery_person` varchar(50) DEFAULT NULL,
  `delivery_phone` varchar(20) DEFAULT NULL,
  `pickup_time` timestamp NULL DEFAULT NULL,
  `delivery_time` timestamp NULL DEFAULT NULL,
  `delivery_status` enum('待取件','运输中','派送中','已送达','配送失败') DEFAULT '待取件',
  `delivery_notes` text,
  `signature_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`delivery_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `deliveries_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deliveries`
--

LOCK TABLES `deliveries` WRITE;
/*!40000 ALTER TABLE `deliveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `deliveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `order_items` (
  `item_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `product_image` varchar(255) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`item_id`),
  KEY `product_id` (`product_id`),
  KEY `idx_order_items_order` (`order_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_number` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `recipient_name` varchar(50) NOT NULL,
  `recipient_phone` varchar(20) NOT NULL,
  `delivery_address` text NOT NULL,
  `order_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delivery_date` date DEFAULT NULL,
  `delivery_time_slot` varchar(50) DEFAULT NULL,
  `total_amount` decimal(12,2) NOT NULL,
  `discount_amount` decimal(10,2) DEFAULT '0.00',
  `shipping_fee` decimal(8,2) DEFAULT '0.00',
  `final_amount` decimal(12,2) NOT NULL,
  `payment_method` enum('支付宝','微信支付','银行卡','货到付款') NOT NULL,
  `payment_status` enum('待支付','已支付','支付失败','已退款') DEFAULT '待支付',
  `order_status` enum('待支付','待发货','配送中','已送达','已取消','已退货') DEFAULT '待支付',
  `delivery_type` enum('普通配送','同城速递','定时配送') DEFAULT '普通配送',
  `message` text,
  `special_instructions` text,
  `points_used` int(11) DEFAULT '0',
  `points_earned` int(11) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id`),
  UNIQUE KEY `order_number` (`order_number`),
  KEY `idx_orders_user` (`user_id`),
  KEY `idx_orders_date` (`order_date`),
  KEY `idx_orders_status` (`order_status`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `payment_number` varchar(50) NOT NULL,
  `payment_method` enum('支付宝','微信支付','银行卡','货到付款') NOT NULL,
  `payment_amount` decimal(12,2) NOT NULL,
  `payment_status` enum('待支付','支付中','支付成功','支付失败','已退款') DEFAULT '待支付',
  `transaction_id` varchar(100) DEFAULT NULL,
  `payment_time` timestamp NULL DEFAULT NULL,
  `refund_amount` decimal(12,2) DEFAULT '0.00',
  `refund_time` timestamp NULL DEFAULT NULL,
  `notes` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `payment_number` (`payment_number`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product_images` (
  `image_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `image_url` varchar(255) NOT NULL,
  `image_type` enum('主图','详情图','包装图') DEFAULT '详情图',
  `sort_order` int(11) DEFAULT '0',
  `alt_text` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`image_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_reviews`
--

DROP TABLE IF EXISTS `product_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product_reviews` (
  `review_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `review_content` text,
  `review_images` text,
  `is_anonymous` tinyint(1) DEFAULT '0',
  `helpful_count` int(11) DEFAULT '0',
  `reply_content` text,
  `reply_time` timestamp NULL DEFAULT NULL,
  `status` enum('待审核','已发布','已隐藏') DEFAULT '待审核',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  KEY `order_id` (`order_id`),
  KEY `idx_reviews_product` (`product_id`),
  KEY `idx_reviews_user` (`user_id`),
  CONSTRAINT `product_reviews_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `product_reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `product_reviews_ibfk_3` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_reviews`
--

LOCK TABLES `product_reviews` WRITE;
/*!40000 ALTER TABLE `product_reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `products` (
  `product_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) NOT NULL,
  `product_code` varchar(50) DEFAULT NULL,
  `category_id` int(11) NOT NULL,
  `description` text,
  `flower_type` varchar(100) DEFAULT NULL,
  `flower_color` varchar(50) DEFAULT NULL,
  `flower_count` int(11) DEFAULT NULL,
  `packaging` varchar(100) DEFAULT NULL,
  `occasion` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `original_price` decimal(10,2) DEFAULT NULL,
  `cost_price` decimal(10,2) DEFAULT NULL,
  `stock_quantity` int(11) DEFAULT '0',
  `min_stock_level` int(11) DEFAULT '5',
  `weight` decimal(8,2) DEFAULT NULL,
  `size` varchar(50) DEFAULT NULL,
  `shelf_life` int(11) DEFAULT '7',
  `care_instructions` text,
  `is_featured` tinyint(1) DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `sales_count` int(11) DEFAULT '0',
  `view_count` int(11) DEFAULT '0',
  `rating` decimal(3,2) DEFAULT '0.00',
  `review_count` int(11) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `product_code` (`product_code`),
  KEY `idx_products_category` (`category_id`),
  KEY `idx_products_price` (`price`),
  KEY `idx_products_featured` (`is_featured`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'红玫瑰花束','ROSE001',1,'11朵精选红玫瑰，象征一心一意的爱','玫瑰','红色',11,NULL,NULL,168.00,NULL,NULL,50,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(2,'白百合花束','LILY001',2,'6朵纯白百合，寓意百年好合','百合','白色',6,NULL,NULL,128.00,NULL,NULL,30,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(3,'粉康乃馨','CARN001',3,'12朵粉色康乃馨，表达对母亲的爱','康乃馨','粉色',12,NULL,NULL,88.00,NULL,NULL,40,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(4,'向日葵花束','SUNF001',4,'5朵大向日葵，传递阳光与希望','向日葵','黄色',5,NULL,NULL,98.00,NULL,NULL,25,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(5,'混合花束','MIX001',5,'玫瑰+百合+康乃馨精美搭配','混合','多色',15,NULL,NULL,218.00,NULL,NULL,20,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(6,'紫郁金香花束','TULI001',6,'8朵紫色郁金香，优雅迷人','郁金香','紫色',8,NULL,NULL,148.00,NULL,NULL,22,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(7,'满天星花束','BABY001',7,'一大束满天星，浪漫梦幻','满天星','白色',50,NULL,NULL,78.00,NULL,NULL,35,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(8,'小雏菊束','DAIS001',8,'15朵小雏菊，清新可爱','雏菊','黄色',15,NULL,NULL,68.00,NULL,NULL,45,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(9,'蓝风信子','HYAC001',9,'3株蓝色风信子，芬芳馥郁','风信子','蓝色',3,NULL,NULL,95.00,NULL,NULL,18,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(10,'紫罗兰花束','VIO001',10,'10朵紫罗兰，神秘优雅','紫罗兰','紫色',10,NULL,NULL,108.00,NULL,NULL,28,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(11,'薰衣草花束','LAV001',11,'20枝薰衣草，清香宜人','薰衣草','紫色',20,NULL,NULL,85.00,NULL,NULL,32,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(12,'白马蹄莲花束','CALL001',12,'5朵白色马蹄莲，高贵典雅','马蹄莲','白色',5,NULL,NULL,138.00,NULL,NULL,15,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(13,'粉蝴蝶兰花束','PHAL001',13,'4枝粉色蝴蝶兰，美丽多姿','蝴蝶兰','粉色',4,NULL,NULL,188.00,NULL,NULL,12,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(14,'鹤望兰花束','STREL001',14,'3枝鹤望兰，独特奇异','鹤望兰','橙色',3,NULL,NULL,228.00,NULL,NULL,8,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(15,'石斛兰花束','DEND001',15,'6枝石斛兰，娇艳动人','石斛兰','紫色',6,NULL,NULL,168.00,NULL,NULL,16,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(16,'粉芍药花束','PEO001',16,'8朵粉色芍药，富贵华丽','芍药','粉色',8,NULL,NULL,178.00,NULL,NULL,20,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(17,'红牡丹花束','PEA001',17,'5朵红色牡丹，国色天香','牡丹','红色',5,NULL,NULL,258.00,NULL,NULL,10,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(18,'蓝绣球花束','HYDR001',18,'一大束蓝色绣球花，丰满圆润','绣球花','蓝色',1,NULL,NULL,158.00,NULL,NULL,25,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(19,'铃兰花束','CONV001',19,'10朵铃兰，纯洁无暇','铃兰','白色',10,NULL,NULL,148.00,NULL,NULL,18,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(20,'紫鸢尾花束','IRIS001',20,'12朵紫色鸢尾花，神秘浪漫','鸢尾花','紫色',12,NULL,NULL,118.00,NULL,NULL,22,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(21,'蓝桔梗花束','PLAT001',21,'15朵蓝色桔梗花，永恒不变','桔梗花','蓝色',15,NULL,NULL,98.00,NULL,NULL,30,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(22,'勿忘我花束','MYOS001',22,'20枝勿忘我，深情难忘','勿忘我','蓝色',20,NULL,NULL,88.00,NULL,NULL,35,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(23,'粉蔷薇花束','ROSA001',23,'18朵粉色蔷薇花，温柔甜美','蔷薇花','粉色',18,NULL,NULL,138.00,NULL,NULL,20,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41'),(24,'白茉莉花束','JASM001',24,'25枝白色茉莉花，清香淡雅','茉莉花','白色',25,NULL,NULL,78.00,NULL,NULL,40,5,NULL,NULL,7,NULL,0,1,0,0,0.00,0,'2025-07-03 13:02:41','2025-07-03 13:02:41');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shopping_cart`
--

DROP TABLE IF EXISTS `shopping_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shopping_cart` (
  `cart_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT '1',
  `selected` tinyint(1) DEFAULT '1',
  `added_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`cart_id`),
  UNIQUE KEY `unique_cart_item` (`user_id`,`product_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `shopping_cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `shopping_cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shopping_cart`
--

LOCK TABLES `shopping_cart` WRITE;
/*!40000 ALTER TABLE `shopping_cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `shopping_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_addresses`
--

DROP TABLE IF EXISTS `user_addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_addresses` (
  `address_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `recipient_name` varchar(50) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `province` varchar(50) NOT NULL,
  `city` varchar(50) NOT NULL,
  `district` varchar(50) NOT NULL,
  `detailed_address` varchar(200) NOT NULL,
  `postal_code` varchar(10) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT '0',
  `address_type` enum('家庭','公司','学校','其他') DEFAULT '家庭',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`address_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `user_addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_addresses`
--

LOCK TABLES `user_addresses` WRITE;
/*!40000 ALTER TABLE `user_addresses` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_coupons`
--

DROP TABLE IF EXISTS `user_coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_coupons` (
  `user_coupon_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `coupon_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `status` enum('未使用','已使用','已过期') DEFAULT '未使用',
  `received_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `used_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_coupon_id`),
  KEY `user_id` (`user_id`),
  KEY `coupon_id` (`coupon_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `user_coupons_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `user_coupons_ibfk_2` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`coupon_id`),
  CONSTRAINT `user_coupons_ibfk_3` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_coupons`
--

LOCK TABLES `user_coupons` WRITE;
/*!40000 ALTER TABLE `user_coupons` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `real_name` varchar(50) DEFAULT NULL,
  `gender` enum('男','女','保密') DEFAULT '保密',
  `birth_date` date DEFAULT NULL,
  `registration_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_login` timestamp NULL DEFAULT NULL,
  `status` enum('正常','禁用','注销') DEFAULT '正常',
  `avatar_url` varchar(255) DEFAULT NULL,
  `points` int(11) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'user001','user001@example.com','hashed_password_1','13800138001','张三','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(2,'user002','user002@example.com','hashed_password_2','13800138002','李四','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(3,'user003','user003@example.com','hashed_password_3','13800138003','王五','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(4,'user004','user004@example.com','hashed_password_4','13800138004','赵六','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(5,'user005','user005@example.com','hashed_password_5','13800138005','孙七','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(6,'user006','user006@example.com','hashed_password_6','13800138006','周八','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(7,'user007','user007@example.com','hashed_password_7','13800138007','吴九','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(8,'user008','user008@example.com','hashed_password_8','13800138008','郑十','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(9,'user009','user009@example.com','hashed_password_9','13800138009','王十一','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(10,'user010','user010@example.com','hashed_password_10','13800138010','李十二','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(11,'user011','user011@example.com','hashed_password_11','13800138011','张十三','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(12,'user012','user012@example.com','hashed_password_12','13800138012','刘十四','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(13,'user013','user013@example.com','hashed_password_13','13800138013','陈十五','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(14,'user014','user014@example.com','hashed_password_14','13800138014','杨十六','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(15,'user015','user015@example.com','hashed_password_15','13800138015','黄十七','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(16,'user016','user016@example.com','hashed_password_16','13800138016','吴十八','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(17,'user017','user017@example.com','hashed_password_17','13800138017','周十九','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(18,'user018','user018@example.com','hashed_password_18','13800138018','郑二十','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(19,'user019','user019@example.com','hashed_password_19','13800138019','王二一','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(20,'user020','user020@example.com','hashed_password_20','13800138020','李二二','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(21,'user021','user021@example.com','hashed_password_21','13800138021','张二三','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(22,'user022','user022@example.com','hashed_password_22','13800138022','刘二四','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(23,'user023','user023@example.com','hashed_password_23','13800138023','陈二五','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22'),(24,'user024','user024@example.com','hashed_password_24','13800138024','杨二六','保密',NULL,'2025-07-03 13:03:22',NULL,'正常',NULL,0,'2025-07-03 13:03:22','2025-07-03 13:03:22');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-07-03 21:04:19
