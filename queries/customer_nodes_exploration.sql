-- How many unique nodes are there on the Data Bank system?
SELECT DISTINCT COUNT(*) AS total_nodes FROM customer_nodes;

-- What is the number of nodes per region?
SELECT DISTINCT COUNT(customer_id), region_id
FROM customer_nodes
GROUP BY region_id

-- How many customers are allocated to each region?
SELECT r.region_name, COUNT(*) AS total_nodes
FROM customer_nodes AS cn
LEFT JOIN regions AS r
ON cn.region_id = r.region_id
GROUP BY r.region_name;
