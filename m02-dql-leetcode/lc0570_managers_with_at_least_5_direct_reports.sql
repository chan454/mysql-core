-- LeetCode 0570: Managers with at Least 5 Direct Reports
-- Core Pattern: Self Join + GROUP BY 聚合 + HAVING 过滤
-- Key Pitfall: 必须按 m.id（配合 m.name）分组而非仅按 m.name，防止不同经理重名时被误合并统计

SELECT m.name
FROM Employee e
INNER JOIN Employee m
    ON e.managerId = m.id
GROUP BY m.id, m.name
HAVING COUNT(*) >= 5;
