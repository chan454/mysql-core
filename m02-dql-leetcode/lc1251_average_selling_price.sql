-- LeetCode 1251: Average Selling Price
-- Core Pattern: LEFT JOIN + 区间关联（BETWEEN）+ 加权平均与 IFNULL 兜底
-- Key Pitfall: 销售日期区间条件必须写在 ON 而非 WHERE，否则无销售记录的商品会被过滤；无销量时分母为 NULL 需用 IFNULL 兜底为 0

SELECT
    p.product_id,
    ROUND(
        IFNULL(
            SUM(p.price * u.units) / SUM(u.units),
            0
        ),
        2
    ) AS average_price
FROM Prices AS p
LEFT JOIN UnitsSold AS u
    ON p.product_id = u.product_id
    AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY
    p.product_id;
