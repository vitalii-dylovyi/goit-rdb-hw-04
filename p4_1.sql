SELECT COUNT(*) AS total_rows
FROM order_details AS od
INNER JOIN orders     AS o   ON o.id = od.order_id
INNER JOIN customers  AS c   ON c.id = o.customer_id
INNER JOIN employees  AS e   ON e.employee_id = o.employee_id
INNER JOIN shippers   AS s   ON s.id = o.shipper_id
INNER JOIN products   AS p   ON p.id = od.product_id
INNER JOIN categories AS cat ON cat.id = p.category_id
INNER JOIN suppliers  AS sup ON sup.id = p.supplier_id;