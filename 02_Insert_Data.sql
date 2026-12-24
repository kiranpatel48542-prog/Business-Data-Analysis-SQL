
USE business_analysis;

INSERT INTO customers VALUES
(1,'Kiran','Mumbai','kiran@gmail.com'),
(2,'Rahul','Pune','rahul@gmail.com'),
(3,'Priya','Delhi','priya@gmail.com'),
(4,'Amit','Mumbai','amit@gmail.com'),
(5,'Sneha','Bangalore','sneha@gmail.com'),
(6,'Rohit','Pune','rohit@gmail.com'),
(7,'Neha','Delhi','neha@gmail.com'),
(8,'Arjun','Mumbai','arjun@gmail.com'),
(9,'Pooja','Chennai','pooja@gmail.com'),
(10,'Vikas','Bangalore','vikas@gmail.com');

INSERT INTO products VALUES
(101,'Laptop','Electronics',55000),
(102,'Mobile','Electronics',20000),
(103,'Headphones','Accessories',2500),
(104,'Keyboard','Accessories',1500),
(105,'Mouse','Accessories',800),
(106,'Monitor','Electronics',12000),
(107,'Tablet','Electronics',18000),
(108,'Smart Watch','Wearables',5000);

INSERT INTO orders VALUES
(201,1,'2026-01-05'),
(202,2,'2026-01-07'),
(203,3,'2026-01-10'),
(204,4,'2026-01-12'),
(205,5,'2026-01-15'),
(206,6,'2026-01-18'),
(207,7,'2026-01-20'),
(208,8,'2026-01-22'),
(209,9,'2026-01-25'),
(210,10,'2026-01-28');

INSERT INTO order_items VALUES
(1,201,101,1),
(2,201,103,2),
(3,202,102,1),
(4,202,105,2),
(5,203,106,1),
(6,203,104,2),
(7,204,101,1),
(8,205,107,1),
(9,205,108,2),
(10,206,103,3),
(11,207,102,2),
(12,208,106,2),
(13,209,105,5),
(14,210,108,1),
(15,210,104,3);
