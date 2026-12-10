USE northwind;

/*
Question 1: List the product id, unit price, and catergory name 
of all products. Order by category name an within that, by product name.

Retrieve each products ID, name, and unit price,
with category name. Join producrs and categories tables using
categoryID and sort by category name, then product name
*/

SELECT
    products.ProductID,
    products.ProductName,
    products.UnitPrice,
    categories.CategoryName
FROM products
INNER JOIN categories
    ON products.CategoryID = categories.CategoryID
ORDER BY
    categories.CategoryName,
    products.ProductName;  

/*Question 2: List the product id, product name, unit price and supplier name
of all products that cost more than $75. Order by product name

We need each products ID, name, and unit price, along with the 
name of the supplier who provides it. join products and suppliers tables using supplierid,
filter for products costing more than $75, and sort the results by product name.
*/
SELECT
    products.ProductID,
    products.ProductName,
    products.UnitPrice,
    suppliers.CompanyName
FROM products
INNER JOIN suppliers
    ON products.SupplierID = suppliers.SupplierID
WHERE products.UnitPrice > 75
ORDER BY products.ProductName;

/* Question 3: List the product id, product name, unit price, category name,
and supplier name of every product. order by product name.

We need information about every product, including its id, name,
price, category, and supplier. 
Connect product table to the categories and suppliers tables then sort by product name.
*/
SELECT
    products.ProductID,
    products.ProductName,
    products.UnitPrice,
    categories.CategoryName,
    suppliers.CompanyName
FROM products
INNER JOIN categories
    ON products.CategoryID = categories.CategoryID
INNER JOIN suppliers
    ON products.SupplierID = suppliers.SupplierID
ORDER BY products.ProductName;

/*
Question 4: What is the product name(s) and categories of the most
expensive products?

We need to find the highest-priced product or products and display
their names and category names. We'll use a subquery to find
the maximum price in the Products table. Then we'll join Products
with Categories to retrieve the category names.
*/
SELECT
    products.ProductName,
    categories.CategoryName
FROM products
INNER JOIN categories
    ON products.CategoryID = categories.CategoryID
WHERE products.UnitPrice = (
    SELECT MAX(UnitPrice)
    FROM products
);

/*
Question 5: List the order id, ship name, ship address, and shipping
company name of every order that shipped to Germany.

We need the order ID, the recipient's name and address, and the
shipping company's name for orders delivered to Germany.
We'll join the Orders table with the Shippers table using ShipVia
and ShipperID, then filter for Germany.
*/
SELECT
    orders.OrderID,
    orders.ShipName,
    orders.ShipAddress,
    shippers.CompanyName
FROM orders
INNER JOIN shippers
    ON orders.ShipVia = shippers.ShipperID
WHERE orders.ShipCountry = 'Germany';

/*
Question 6: List the order id, order date, ship name, ship address
of all orders that ordered "Sasquatch Ale".

We need to find every order that included Sasquatch Ale and display
its order ID, date, shipping name, and shipping address.
We'll connect the Orders, Order Details, and Products tables
to find which orders included this specific product.
*/
SELECT DISTINCT
    orders.OrderID,
    orders.OrderDate,
    orders.ShipName,
    orders.ShipAddress
FROM orders
INNER JOIN `order details`
    ON orders.OrderID = `order details`.OrderID
INNER JOIN products
    ON `order details`.ProductID = products.ProductID
WHERE products.ProductName = 'Sasquatch Ale'