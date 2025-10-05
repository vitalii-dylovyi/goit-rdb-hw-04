SELECT
	cat.name AS category_name,
	COUNT(*) AS rows_in_group,
	AVG(od.quantity) AS avg_quantity
FROM
	order_details AS od
	INNER JOIN orders AS o ON o.id = od.order_id
	INNER JOIN employees AS e ON e.employee_id = o.employee_id
	INNER JOIN products AS p ON p.id = od.product_id
	INNER JOIN categories AS cat ON cat.id = p.category_id
GROUP BY
	cat.name
HAVING
	AVG(od.quantity) > 21
ORDER BY
	rows_in_group DESC
LIMIT
	4
OFFSET
	1;