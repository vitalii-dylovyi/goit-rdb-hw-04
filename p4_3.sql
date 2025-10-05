SELECT
  od.order_id,
  o.date           AS order_date,
  c.id             AS customer_id,
  c.name           AS customer_name,
  e.employee_id,
  e.first_name,
  e.last_name,
  s.name           AS shipper_name,
  p.id             AS product_id,
  p.name           AS product_name,
  cat.name         AS category_name,
  sup.name         AS supplier_name,
  od.quantity,
  p.price          AS product_price
FROM order_details AS od
INNER JOIN orders     AS o   ON o.id = od.order_id
INNER JOIN customers  AS c   ON c.id = o.customer_id
INNER JOIN employees  AS e   ON e.employee_id = o.employee_id
INNER JOIN shippers   AS s   ON s.id = o.shipper_id
INNER JOIN products   AS p   ON p.id = od.product_id
INNER JOIN categories AS cat ON cat.id = p.category_id
INNER JOIN suppliers  AS sup ON sup.id = p.supplier_id
WHERE e.employee_id > 3 AND e.employee_id <= 10;