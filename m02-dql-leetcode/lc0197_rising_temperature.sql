-- LeetCode 0197: Rising Temperature
-- Core Pattern: Self Join + DATE_ADD 日期偏移精确匹配前一天
-- Key Pitfall: 日期可能不连续不能按 id 差 1 比较，且对列做函数计算（如 DATEDIFF）易导致索引失效，用 DATE_ADD 偏移更友好

SELECT w1.id
FROM Weather w1
INNER JOIN Weather w2
    ON w1.recordDate = DATE_ADD(w2.recordDate, INTERVAL 1 DAY)
WHERE w1.temperature > w2.temperature;
