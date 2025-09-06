SELECT * FROM SALES

--best selling products
SELECT TOP 10
	Product, 
	SUM(quantity) AS TOTALQUANTITY 
FROM SALES 
GROUP BY 
	Product 
ORDER BY 
	TOTALQUANTITY desc;

--products generating the highest revenue
SELECT 
	Product, 
	SUM(LineTotal) AS TOTALREVENUE 
FROM SALES 
GROUP BY 
	Product 
ORDER BY 
	TOTALREVENUE desc;

--monthly sales
SELECT 
	YEAR(transaction_date) AS _YEAR, 
	MONTH(transaction_date) AS _MONTH, 
	SUM(LineTotal) AS TOTALREVENUE,
	SUM(quantity) AS TOTALQUANTITY
FROM SALES
GROUP BY 
	YEAR(transaction_date),
	MONTH(transaction_date)
ORDER BY 
	TOTALREVENUE desc;

-- daily sales average
SELECT 
	DATENAME(WEEKDAY, transaction_date) AS _DAYS,
	AVG(LineTotal) AS AVGDAILYREVENUE
FROM SALES
GROUP BY 
	DATENAME(WEEKDAY, transaction_date)
ORDER BY
	AVGDAILYREVENUE DESC;