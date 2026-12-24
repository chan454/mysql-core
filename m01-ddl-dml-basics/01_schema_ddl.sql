-- =========================================
-- 01_schema_ddl.sql
-- 任务：创建电商实验库 ecommerce_lab 及核心业务表结构
-- =========================================

-- 1. 创建并切换数据库（使用 utf8mb4 支持完整 Unicode / Emoji）
CREATE DATABASE IF NOT EXISTS ecommerce_lab
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_0900_ai_ci;

USE ecommerce_lab;

-- 2. 创建用户表
CREATE TABLE IF NOT EXISTS users
(
    id         BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT COMMENT '用户ID，主键',
    username   VARCHAR(64)      NOT NULL COMMENT '用户名',
    phone      VARCHAR(20)      NOT NULL COMMENT '手机号',
    balance    DECIMAL(10, 2)   NOT NULL DEFAULT 0.00 COMMENT '账户余额',
    is_deleted TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '逻辑删除：0正常，1已删除',
    created_at DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_phone (phone)
) ENGINE = InnoDB COMMENT = '用户表';

-- 3. 创建商品表
CREATE TABLE IF NOT EXISTS products
(
    id         BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT COMMENT '商品ID，主键',
    sku_code   VARCHAR(64)      NOT NULL COMMENT '商品编码',
    title      VARCHAR(128)     NOT NULL COMMENT '商品名称',
    price      DECIMAL(10, 2)   NOT NULL COMMENT '商品价格',
    stock      INT UNSIGNED     NOT NULL DEFAULT 0 COMMENT '库存数量',
    status     TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '商品状态：0下架，1上架',
    created_at DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_sku_code (sku_code),
    CONSTRAINT chk_products_price CHECK (price >= 0)
) ENGINE = InnoDB COMMENT = '商品表';

-- 4. 创建订单主表（使用逻辑外键 user_id 并建立普通索引）
CREATE TABLE IF NOT EXISTS orders
(
    id           BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT COMMENT '订单ID，主键',
    order_no     VARCHAR(64)      NOT NULL COMMENT '订单编号',
    user_id      BIGINT UNSIGNED  NOT NULL COMMENT '用户ID，逻辑外键',
    total_amount DECIMAL(10, 2)   NOT NULL DEFAULT 0.00 COMMENT '订单总金额',
    order_status TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '订单状态：0待支付，1已支付，2已取消',
    created_at   DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at   DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_order_no (order_no),
    KEY idx_user_id (user_id)
) ENGINE = InnoDB COMMENT = '订单主表';

-- 5. 创建订单明细表（记录下单时的商品单价快照）
CREATE TABLE IF NOT EXISTS order_items
(
    id         BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '明细ID，主键',
    order_id   BIGINT UNSIGNED NOT NULL COMMENT '订单ID，逻辑外键',
    product_id BIGINT UNSIGNED NOT NULL COMMENT '商品ID，逻辑外键',
    quantity   INT UNSIGNED    NOT NULL COMMENT '购买数量',
    unit_price DECIMAL(10, 2)  NOT NULL COMMENT '下单时商品单价快照',
    created_at DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_order_id (order_id),
    KEY idx_product_id (product_id)
) ENGINE = InnoDB COMMENT = '订单明细表';

-- 6. 修改用户表：在 phone 字段后新增 email 字段
ALTER TABLE users
    ADD COLUMN email VARCHAR(64) NULL COMMENT '邮箱'
        AFTER phone;

-- 7. 查看用户表建表语句进行结构验收
SHOW CREATE TABLE users;
