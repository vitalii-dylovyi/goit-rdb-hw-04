SELECT
	COUNT(*) AS total_rows_left
FROM
	order_details AS od
	RIGHT JOIN orders AS o ON o.id = od.order_id
	RIGHT JOIN customers AS c ON c.id = o.customer_id
	RIGHT JOIN employees AS e ON e.employee_id = o.employee_id
	LEFT JOIN shippers AS s ON s.id = o.shipper_id
	LEFT JOIN products AS p ON p.id = od.product_id
	LEFT JOIN categories AS cat ON cat.id = p.category_id
	LEFT JOIN suppliers AS sup ON sup.id = p.supplier_id;