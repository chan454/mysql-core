-- LeetCode 1193: Monthly Transactions I
-- Core Pattern: DATE_FORMAT 按月截断分组 + 条件聚合（SUM CASE WHEN）
-- Key Pitfall: 条件求和必须显式写 ELSE 0，否则该月无 approved 记录时 SUM 返回 NULL；MySQL GROUP BY 会自动将 country 为 NULL 的记录归为同一组

SELECT
    DATE_FORMAT(t.trans_date, '%Y-%m') AS month,
    t.country,
    COUNT(*) AS trans_count,
    SUM(CASE WHEN t.state = 'approved' THEN 1 ELSE 0 END) AS approved_count,
    SUM(t.amount) AS trans_total_amount,
    SUM(CASE WHEN t.state = 'approved' THEN t.amount ELSE 0 END) AS approved_total_amount
FROM Transactions t
GROUP BY
    DATE_FORMAT(t.trans_date, '%Y-%m'),
    t.country;
