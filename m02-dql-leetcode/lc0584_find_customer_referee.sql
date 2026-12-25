-- LeetCode 0584: Find Customer Referee
-- Core Pattern: 三值逻辑（Three-Valued Logic）下的 NULL 过滤
-- Key Pitfall: SQL 中 NULL != 2 的结果是 UNKNOWN 而非 TRUE，必须显式补充 OR referee_id IS NULL

SELECT name
FROM Customer
WHERE referee_id != 2
    OR referee_id IS NULL;
