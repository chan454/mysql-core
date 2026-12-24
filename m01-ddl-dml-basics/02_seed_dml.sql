-- =========================================
-- 02_seed_dml.sql
-- 任务：初始化测试数据并演练条件更新、逻辑删除与物理删除
-- =========================================

USE ecommerce_lab;

-- 1. 初始化用户数据
INSERT INTO users (id, username, phone, email, balance, is_deleted)
VALUES (1, 'Liam Carter', '+1-415-555-0191', 'liam.carter@example.com', 1000.00, 0),
       (2, 'Emily Brooks', '+1-212-555-0148', 'emily.brooks@example.com', 500.00, 0),
       (3, 'Noah Mitchell', '+1-512-555-0173', 'noah.mitchell@example.com', 800.00, 0);

-- 2. 初始化商品数据
INSERT INTO products (id, sku_code, title, price, stock, status)
VALUES (101, 'KB001', 'Mechanical Keyboard', 200.00, 10, 1),
       (102, 'USB001', 'USB-C Docking Station', 100.00, 20, 1),
       (103, 'MON001', '4K IPS Monitor', 800.00, 5, 1);

-- 3. 初始化订单主表数据
INSERT INTO orders (id, order_no, user_id, total_amount, order_status)
VALUES (1001, 'ORD2026001', 1, 500.00, 1),
       (1002, 'ORD2026002', 2, 800.00, 1),
       (1003, 'ORD2026003', 3, 200.00, 0);

-- 4. 初始化订单明细数据
INSERT INTO order_items (id, order_id, product_id, quantity, unit_price)
VALUES
    -- 订单 1001（用户1）：2个 Mechanical Keyboard(200.00) + 1个 USB-C Docking Station(100.00) = 500.00
    (1, 1001, 101, 2, 200.00),
    (2, 1001, 102, 1, 100.00),
    -- 订单 1002（用户2）：1台 4K IPS Monitor(800.00) = 800.00
    (3, 1002, 103, 1, 800.00),
    -- 订单 1003（用户3）：1个 USB-C Docking Station(100.00) + 1个活动价 Mechanical Keyboard(100.00) = 200.00
    (4, 1003, 102, 1, 100.00),
    (5, 1003, 101, 1, 100.00);

-- 5. 防超卖条件更新：仅当库存 >= 2 时扣减商品 101 库存
UPDATE products
SET stock = stock - 2
WHERE id = 101
  AND stock >= 2;

-- 6. 逻辑删除：将用户 3 标记为已删除
UPDATE users
SET is_deleted = 1
WHERE id = 3;

-- 7. 物理删除未支付订单 1003（先删明细，再按未支付状态兜底删主表）
DELETE
FROM order_items
WHERE order_id = 1003;

DELETE
FROM orders
WHERE id = 1003
  AND order_status = 0;

-- 8. 查询验收操作结果
SELECT * FROM users;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;

-- =========================================
-- 9. 约束反向测试用例（以下两条预期报错，请分别单独选中执行）
-- =========================================

-- 用例1：插入已存在的手机号 -> 预期触发 UNIQUE 约束报错（Duplicate entry）
-- INSERT INTO users (username, phone)
-- VALUES ('Test User', '+1-415-555-0191');

-- 用例2：将库存改为负数 -> 预期触发 INT UNSIGNED 越界报错（Out of range）
-- UPDATE products
-- SET stock = -5
-- WHERE id = 101;
