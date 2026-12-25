# mysql-core

![MySQL](https://img.shields.io/badge/MySQL-8.4%20(LTS)-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Conventional Commits](https://img.shields.io/badge/Commits-Conventional-FE5196?style=flat-square&logo=conventionalcommits&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue?style=flat-square)

面向 Java 后端工程实践的 **MySQL 关系型数据库核心与底层实验代码库**，聚焦标准 SQL 建模与复杂查询、事务隔离与锁竞争复现、InnoDB 存储引擎 B+ 树索引及 `EXPLAIN` 慢 SQL 调优验证。

> 本仓库按专题模块持续迭代构建，所有脚本均基于 MySQL 8.4 (LTS) 验证，仅收录可执行 `.sql` 代码与轻量种子测试数据。

## Module Architecture

| Module                      | Core Topics                         | Engineering Focus                        |
|:----------------------------|:------------------------------------|:-----------------------------------------|
| `m01-ddl-dml-basics`        | DDL 建库建表、数据类型、约束与逻辑外键、DML 增删改       | 规范字段选型（`BIGINT`/`DECIMAL`）、多表建模与防误删规范    |
| `m02-dql-leetcode`          | DQL 执行顺序、多表 `JOIN`、聚合分组、子查询与窗口函数    | 基于 LeetCode SQL 50 高频精选锤炼复杂查询与 `NULL` 处理  |
| `m03-transaction-lock-mvcc` | 事务 ACID、隔离级别实验、InnoDB 行锁/间隙锁与 MVCC | 双会话并发模拟脏读/幻读/死锁复现，打通声明式事务底层              |
| `m04-index-explain-tuning`  | InnoDB 存储引擎、B+ 树索引、回表与覆盖索引、SQL 优化  | 构造测试数据复现索引失效场景，通过 `EXPLAIN` 量化分析执行计划      |

## Project Structure

```text
mysql-core
├── m01-ddl-dml-basics/          # DDL 建表建模与 DML 增删改实战
├── m02-dql-leetcode/            # LeetCode SQL 50 高频 DQL 精选与边界复盘
├── m03-transaction-lock-mvcc/   # 事务隔离级别、锁机制与 MVCC 并发实验
└── m04-index-explain-tuning/    # B+ 树索引设计与 EXPLAIN SQL 调优实验
```

## Environment

- **Database**: MySQL 8.4 (LTS) / InnoDB
- **Charset & Collation**: `utf8mb4` / `utf8mb4_0900_ai_ci`
- **Client**: JetBrains DataGrip