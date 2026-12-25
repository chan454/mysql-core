-- LeetCode 1581: Customer Who Visited but Did Not Make Any Transactions
-- Core Pattern: LEFT JOIN + WHERE 右表主键 IS NULL（Anti-Join 反连接）+ GROUP BY
-- Key Pitfall: 过滤右表 IS NULL 必须写在 WHERE 中（而非 ON 中），才能真正筛出无交易的访问记录

SELECT
    v.customer_id,
    COUNT(*) AS count_no_trans
FROM Visits AS v
LEFT JOIN Transactions AS t
    ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;
