Create database Inventory;

use Inventory;

create table inventory(sku
int primary key not null,
product_name varchar(200) not null,
category varchar(100) not null,
supplier_name varchar(200) not null,
supplier_phone varchar(20) not null,
warehouse varchar(200) not null,
quantity int check(quantity >0) not null,
reorder_level int not null);


INSERT INTO inventory
(
    sku,
    product_name,
    category,
    supplier_name,
    supplier_phone,
    warehouse,
    quantity,
    reorder_level
)
VALUES
(1001, 'Dell Laptop', 'Electronics', 'Dell Suppliers', '9876543210', 'Chennai Warehouse', 50, 10),
(1002, 'HP Keyboard', 'Accessories', 'HP Distributors', '9876543211', 'Coimbatore Warehouse', 25, 15),
(1003, 'Logitech Mouse', 'Accessories', 'Logitech India', '9876543212', 'Chennai Warehouse', 8, 10),
(1004, 'Samsung Monitor', 'Electronics', 'Samsung Traders', '9876543213', 'Bangalore Warehouse', 30, 10),
(1005, 'USB Cable', 'Accessories', 'Tech World', '9876543214', 'Coimbatore Warehouse', 5, 20),
(1006, 'SSD 512GB', 'Storage', 'Western Digital', '9876543215', 'Chennai Warehouse', 40, 15),
(1007, 'RAM 16GB', 'Components', 'Kingston Suppliers', '9876543216', 'Bangalore Warehouse', 12, 10),
(1008, 'Motherboard', 'Components', 'ASUS Distributors', '9876543217', 'Chennai Warehouse', 6, 10),
(1009, 'Wireless Headphones', 'Accessories', 'Sony Distributors', '9876543218', 'Coimbatore Warehouse', 45, 15),
(1010, 'Power Supply', 'Components', 'Corsair Traders', '9876543219', 'Bangalore Warehouse', 9, 12);

