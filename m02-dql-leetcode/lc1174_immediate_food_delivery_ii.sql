-- LeetCode 1174: Immediate Food Delivery II
-- Core Pattern: 聚合子查询定位首单 + 多列元组 IN 过滤 + 条件占比计算
-- Key Pitfall: 元组 IN 依赖题目“每位用户仅有唯一首单”的前提，若业务中同一最早日期存在多单则需改用窗口函数 ROW_NUMBER() 去重

SELECT
    ROUND(
        SUM(CASE WHEN d.order_date = d.customer_pref_delivery_date THEN 1 ELSE 0 END)
        / COUNT(*) * 100,
        2
    ) AS immediate_percentage
FROM Delivery d
WHERE (d.customer_id, d.order_date) IN (
    SELECT
        customer_id,
        MIN(order_date)
    FROM Delivery
    GROUP BY customer_id
);
