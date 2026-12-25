-- LeetCode 1934: Confirmation Rate
-- Core Pattern: LEFT JOIN + 条件聚合（SUM CASE WHEN / COUNT）+ IFNULL 兜底
-- Key Pitfall: 从未发起确认的用户在左连接后 COUNT(c.action) 为 0，MySQL 除零返回 NULL，需用 IFNULL 转为 0 并保留两位小数

SELECT
    s.user_id,
    ROUND(
        IFNULL(
            SUM(CASE WHEN c.action = 'confirmed' THEN 1 ELSE 0 END) / COUNT(c.action),
            0
        ),
        2
    ) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
    ON s.user_id = c.user_id
GROUP BY s.user_id;
