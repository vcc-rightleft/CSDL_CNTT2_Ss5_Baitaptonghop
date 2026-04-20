create database baitaptonghopSs5;
use baitaptonghopSs5;

CREATE TABLE `Orders` (
  `order_id` INT AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT NULL, -- Cho phép NULL để test đơn hệ thống tự sinh
  `total_amount` DECIMAL(15,2) NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  `note` VARCHAR(255),
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO `Orders` (`user_id`, `total_amount`, `status`, `note`) VALUES
(1, 4500000, 'COMPLETED', 'Giao gấp trong ngày'),       
(NULL, 3000000, 'PENDING', 'Đơn tự động'),              
(2, 6000000, 'COMPLETED', 'Đơn to gấp'),                 
(3, 3500000, 'CANCELLED', 'Khách hủy, cần hoàn gấp'),    
(4, 2500000, 'COMPLETED', 'Giao bình thường');           

SELECT 
    `order_id`, 
    `user_id`, 
    `total_amount`, 
    `status`, 
    `note`,
    `created_at`,
    CASE 
        WHEN `total_amount` > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS `Alert_Level`
FROM 
    `Orders`
WHERE 
    `total_amount` BETWEEN 2000000 AND 5000000 
    AND `status` != 'CANCELLED' 
    AND (`note` LIKE '%gấp%' OR `user_id` IS NULL)
ORDER BY 
    `total_amount` DESC;