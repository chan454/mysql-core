-- LeetCode 0550: Game Play Analysis IV
-- Core Pattern: 派生表求首次登录日 + LEFT JOIN 次日回访匹配 + COUNT 留存率计算
-- Key Pitfall: 避免在被驱动表列上用 DATEDIFF 导致联合主键 (player_id, event_date) 失效，改用 DATE_ADD 偏移；且 COUNT(t.player_id) 不去重依赖主键防 1:N 行膨胀

SELECT
    ROUND(COUNT(a.player_id) / COUNT(t.player_id), 2) AS fraction
FROM (
    SELECT
        player_id,
        MIN(event_date) AS first_date
    FROM Activity
    GROUP BY player_id
) t
LEFT JOIN Activity a
    ON t.player_id = a.player_id
    AND a.event_date = DATE_ADD(t.first_date, INTERVAL 1 DAY);
