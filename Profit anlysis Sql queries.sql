USE supply_chain;

TRUNCATE TABLE inventory;

INSERT INTO inventory (product_id, snapshot_date, stock_on_hand)
SELECT product_id,
       snapshot_date,
       GREATEST(0, ROUND(demand * (RAND(7) * 2.4 - 0.15)))
FROM (
  SELECT product_id,
         LAST_DAY(order_date) AS snapshot_date,
         SUM(qty_ordered)     AS demand
  FROM sales_orders
  GROUP BY product_id, LAST_DAY(order_date)
) d;

SELECT COUNT(*) AS inventory_rows,
       ROUND(100 * SUM(i.stock_on_hand = 0) / COUNT(*), 1) AS stockout_rate_pct,
       ROUND(100 * SUM(i.stock_on_hand < p.reorder_level) / COUNT(*), 1) AS below_reorder_pct
FROM inventory i
JOIN products p ON p.product_id = i.product_id;