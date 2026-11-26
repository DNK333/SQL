
SELECT
    c.name AS customer_name,
    p.name AS product_name,
    o.quantity
FROM Orders AS o
JOIN Customers AS c
    ON c.id = o.customer_id
JOIN Product AS p
    ON p.id = o.product_id
WHERE o.status = 'paid'
  AND c.city = 'Алматы';



SELECT
    c.city,
    c.name,
    SUM(p.price * o.quantity) AS spent
FROM Customers AS c
JOIN Orders AS o
    ON o.customer_id = c.id
JOIN Product AS p
    ON p.id = o.product_id
WHERE o.status = 'paid'
GROUP BY c.id, c.city, c.name;




SELECT
    p.name,
    SUM(p.price * o.quantity) AS revenue
FROM Product AS p
JOIN Orders AS o
    ON o.product_id = p.id
WHERE o.status = 'paid'
GROUP BY p.id, p.name
HAVING SUM(p.price * o.quantity) > 10000
ORDER BY revenue DESC;
