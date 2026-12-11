/*
 1) List the product id, product name, unit price and category name of all products.
Order by category name and within that, by product name.
 */

SELECT products.ProductID, products.ProductName, products.UnitPrice, categories.CategoryName
from products
         JOIN categories on products.CategoryID = categories.CategoryID
Order By CategoryName, ProductName;

/*
2) List the product id, product name, unit price and supplier name of all products
that cost more than $75. Order by product name.
 */

SELECT products.ProductID, products.ProductName, products.UnitPrice, suppliers.CompanyName
from products
         JOIN suppliers On products.ProductID = suppliers.SupplierID
WHERE products.UnitPrice > 75
ORDER BY products.ProductName;

/*
3) List the product id, product name, unit price, category name, and supplier name
of every product. Order by product name.
 */
SELECT products.ProductID, products.ProductName, products.UnitPrice, suppliers.CompanyName
FROM products
         JOIN suppliers ON products.SupplierID = suppliers.SupplierID
ORDER BY products.ProductName;


/*
 4) What is the product name(s) and categories of the most expensive products?
HINT: Find the max price in a subquery and then use that in your more complex
query that joins products with categories.
 */

SELECT products.ProductName, categories.CategoryName, products.UnitPrice
from products
         JOIN categories on categories.categoryID = products.CategoryID
WHERE products.UnitPrice = (SELECT MAX(UnitPrice) from products);


/*
 5) List the order id, ship name, ship address, and shipping company name of every
order that shipped to Germany.
 */
SELECT orders.OrderID, orders.ShipName, orders.ShipAddress, shippers.CompanyName
FROM orders
         JOIN shippers on shippers.ShipperID = orders.ShipVia
WHERE orders.ShipCountry = 'Germany';

/*
6)  List the order id, order date, ship name, ship address of all orders that ordered
"Sasquatch Ale"
 */
-- orders (orderID) -> order details (orderID : productID) -> Products (ProductID : ProductName)

-- version 1
SELECT orders.OrderID, orders.OrderDate, orders.ShipName, orders.ShipAddress
from orders
         join `order details` on `order details`.OrderID = orders.OrderID
where `order details`.ProductID = (SELECT ProductID from products where ProductName = 'Sasquatch Ale');


-- version 2 : all joins
SELECT orders.OrderID, orders.OrderDate, orders.ShipName, orders.ShipAddress-- , products.ProductName
from orders
         join `order details` on `order details`.OrderID = orders.OrderID
         join products on products.ProductID = `order details`.ProductID
where products.ProductName = 'Sasquatch Ale';

