-- ===========================================================
-- Project: Credit Card Customer & Transaction Analytics
-- Author : Sanjay Deva
-- Tool   : MySQL
-- ===========================================================

-- ===========================================================
-- 1. Total Number of Customers
-- ===========================================================

SELECT COUNT(*) AS Total_Customers
FROM credit_card_customer;

-- ===========================================================
-- 2. Average Customer Age
-- ===========================================================

SELECT ROUND(AVG(Customer_Age),2) AS Average_Customer_Age
FROM credit_card_customer;

-- ===========================================================
-- 3. Total Transaction Amount
-- ===========================================================

SELECT SUM(Total_Trans_Amt) AS Total_Transaction_Amount
FROM credit_card_customer;

-- ===========================================================
-- 4. Total Interest Earned
-- ===========================================================

SELECT SUM(Interest_Earned) AS Total_Interest_Earned
FROM credit_card_customer;

-- ===========================================================
-- 5. Average Credit Limit
-- ===========================================================

SELECT ROUND(AVG(Credit_Limit),2) AS Average_Credit_Limit
FROM credit_card_customer;

-- ===========================================================
-- 6. Transaction Amount by Gender
-- ===========================================================

SELECT
    Gender,
    SUM(Total_Trans_Amt) AS Total_Transaction
FROM credit_card_customer
GROUP BY Gender
ORDER BY Total_Transaction DESC;

-- ===========================================================
-- 7. Transaction Amount by Card Category
-- ===========================================================

SELECT
    Card_Category,
    SUM(Total_Trans_Amt) AS Total_Transaction
FROM credit_card_customer
GROUP BY Card_Category
ORDER BY Total_Transaction DESC;

-- ===========================================================
-- 8. Transaction Amount by Education Level
-- ===========================================================

SELECT
    Education_Level,
    SUM(Total_Trans_Amt) AS Total_Transaction
FROM credit_card_customer
GROUP BY Education_Level
ORDER BY Total_Transaction DESC;

-- ===========================================================
-- 9. Transaction Amount by Customer Job
-- ===========================================================

SELECT
    Customer_Job,
    SUM(Total_Trans_Amt) AS Total_Transaction
FROM credit_card_customer
GROUP BY Customer_Job
ORDER BY Total_Transaction DESC;

-- ===========================================================
-- 10. Transaction Amount by State
-- ===========================================================

SELECT
    state_cd,
    SUM(Total_Trans_Amt) AS Total_Transaction
FROM credit_card_customer
GROUP BY state_cd
ORDER BY Total_Transaction DESC;

-- ===========================================================
-- 11. Top 10 States by Transaction Amount
-- ===========================================================

SELECT
    state_cd,
    SUM(Total_Trans_Amt) AS Total_Transaction
FROM credit_card_customer
GROUP BY state_cd
ORDER BY Total_Transaction DESC
LIMIT 10;

-- ===========================================================
-- 12. Interest Earned by Card Category
-- ===========================================================

SELECT
    Card_Category,
    SUM(Interest_Earned) AS Total_Interest
FROM credit_card_customer
GROUP BY Card_Category
ORDER BY Total_Interest DESC;

-- ===========================================================
-- 13. Average Credit Limit by Card Category
-- ===========================================================

SELECT
    Card_Category,
    ROUND(AVG(Credit_Limit),2) AS Average_Credit_Limit
FROM credit_card_customer
GROUP BY Card_Category
ORDER BY Average_Credit_Limit DESC;

-- ===========================================================
-- 14. Annual Fees by Card Category
-- ===========================================================

SELECT
    Card_Category,
    SUM(Annual_Fees) AS Total_Annual_Fees
FROM credit_card_customer
GROUP BY Card_Category
ORDER BY Total_Annual_Fees DESC;

-- ===========================================================
-- 15. Transaction Amount by Payment Method
-- ===========================================================

SELECT
    `Use Chip`,
    SUM(Total_Trans_Amt) AS Total_Transaction
FROM credit_card_customer
GROUP BY `Use Chip`
ORDER BY Total_Transaction DESC;

-- ===========================================================
-- 16. Transaction Amount by Expenditure Type
-- ===========================================================

SELECT
    `Exp Type`,
    SUM(Total_Trans_Amt) AS Total_Transaction
FROM credit_card_customer
GROUP BY `Exp Type`
ORDER BY Total_Transaction DESC;

-- ===========================================================
-- 17. Average Transaction Amount by Gender
-- ===========================================================

SELECT
    Gender,
    ROUND(AVG(Total_Trans_Amt),2) AS Average_Transaction
FROM credit_card_customer
GROUP BY Gender;

-- ===========================================================
-- 18. Top 10 Customers by Transaction Amount
-- ===========================================================

SELECT
    Client_Num,
    SUM(Total_Trans_Amt) AS Total_Transaction
FROM credit_card_customer
GROUP BY Client_Num
ORDER BY Total_Transaction DESC
LIMIT 10;

-- ===========================================================
-- 19. Delinquent Accounts Summary
-- ===========================================================

SELECT
    Delinquent_Acc,
    COUNT(*) AS Total_Customers
FROM credit_card_customer
GROUP BY Delinquent_Acc;

-- ===========================================================
-- 20. Customer Distribution by Marital Status
-- ===========================================================

SELECT
    Marital_Status,
    COUNT(*) AS Total_Customers
FROM credit_card_customer
GROUP BY Marital_Status
ORDER BY Total_Customers DESC;

-- ===========================================================
-- End of SQL Analysis
-- ===========================================================