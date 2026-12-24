Microsoft Windows [Version 10.0.26200.9711]
(c) Microsoft Corporation. All rights reserved.

C:\Users\DELL>mongosh
Current Mongosh Log ID: 6b2d02dbb42af54a694cafd0
Connecting to:          mongodb://127.0.0.1:27017/?directConnection=true&serverSelectionTimeoutMS=2000&appName=mongosh+2.14.4
Using MongoDB:          9.0.9
Using Mongosh:          2.14.4

For mongosh info see: https://www.mongodb.com/docs/mongodb-shell/

------
   The server generated these startup warnings when booting
   2026-12-24T08:17:27.831+05:30: Access control is not enabled for the database. Read and write access to data and configuration is unrestricted
------

test> use Inventory
switched to db Inventory
Inventory> db.createCollection("inventory")
{ ok: 1 }
Inventory> db.inventory.insertMany([{sku:1001,product_name:"Dell Laptop",category:"Electronics",supplier_name:"Dell Suppliers",supplier_phone:"9876543210",warehouse:"Chennai Warehouse",quantity:50,reorder_level:10},{sku:1002,proproduct_name:"HP Keyboard",category:"Accessories",supplier_name:"HP Distributors",supplier_phone:"9876543211",warehouse:"Coimbatore Warehouse",quantity:25,reorder_level:15},{sku:1003,product_name:"Logitech Mouse",category:"Accessories",supplier_name:"Logitech India",supplier_phone:"9876543212",warehouse:"Chennai Warehouse",quantity:8,reorder_level:10},{sku:1004,product_name:"Samsung Monitor",category:"Electronics",supplier_name:"Samsung Traders",supplier_phone:"9876543213",warehouse:"Bangalore Warehouse",quantity:30,reorder_lereorder_level:10},{sku:1005,product_name:"USB Cable",category:"Accessories",supplier_name:"Tech World",supplier_phone:"9876543214",warehouse:"Coimbatore Warehouse",quantity:5,reorder_level:20},{sku:1006,product_name:"SSD 512GB",category:"Storage",supplier_name:"Western Digital",supplier_phone:"9876543215",warehouse:"Chennai Warehouse",quantity:40,reorder_level:15},{sku:1007,proproduct_name:"RAM 16GB",category:"Components",supplier_name:"Kingston Suppliers",supplier_phone:"9876543216",warehouse:"Bangalore Warehouse",quantity:12,reorder_level:10},{sku:1008,product_name:"Motherboard",category:"Components",supplier_name:"ASUS Distributors",supplier_phone:"9876543217",warehouse:"Chennai Warehouse",quantity:6,reorder_level:10},{sku:1009,product_name:"Wireless Headphones",category:"Accessories",supplier_name:"Sony Distributors",supplier_phone:"9876543218",warehouse:"Coimbatore Warehouse",quantity:45,reordereorder_level:15},{sku:1010,product_name:"Power Supply",category:"Components",supplier_name:"Corsair Traders",supplier_phone:"9876543219",warehouse:"Bangalore Warehouse",quantity:9,reorder_level:12}])
{
  acknowledged: true,
  insertedIds: {
    '0': ObjectId('6b2d035eb42af54a694cafd1'),
    '1': ObjectId('6b2d035eb42af54a694cafd2'),
    '2': ObjectId('6b2d035eb42af54a694cafd3'),
    '3': ObjectId('6b2d035eb42af54a694cafd4'),
    '4': ObjectId('6b2d035eb42af54a694cafd5'),
    '5': ObjectId('6b2d035eb42af54a694cafd6'),
    '6': ObjectId('6b2d035eb42af54a694cafd7'),
    '7': ObjectId('6b2d035eb42af54a694cafd8'),
    '8': ObjectId('6b2d035eb42af54a694cafd9'),
    '9': ObjectId('6b2d035eb42af54a694cafda')
  }
}
Inventory> db.inventory.insertMany([{sku:1001,product_name:"Dell Laptop",category:"Electronics",supplier_name:"Dell Suppliers",supplier_phone:"9876543210",warehouse:"Chennai Warehouse",quantity:50,reorder_level:10},{sku:1002,proproduct_name:"HP Keyboard",category:"Accessories",supplier_name:"HP Distributors",supplier_phone:"9876543211",warehouse:"Coimbatore Warehouse",quantity:25,reorder_level:15},{sku:1003,product_name:"Logitech Mouse",category:"Accessories",supplier_name:"Logitech India",supplier_phone:"9876543212",warehouse:"Chennai Warehouse",quantity:8,reorder_level:10},{sku:1004,product_name:"Samsung Monitor",category:"Electronics",supplier_name:"Samsung Traders",supplier_phone:"9876543213",warehouse:"Bangalore Warehouse",quantity:30,reorder_lereorder_level:10},{sku:1005,product_name:"USB Cable",category:"Accessories",supplier_name:"Tech World",supplier_phone:"9876543214",warehouse:"Coimbatore Warehouse",quantity:5,reorder_level:20},{sku:1006,product_name:"SSD 512GB",category:"Storage",supplier_name:"Western Digital",supplier_phone:"9876543215",warehouse:"Chennai Warehouse",quantity:40,reorder_level:15},{sku:1007,proproduct_name:"RAM 16GB",category:"Components",supplier_name:"Kingston Suppliers",supplier_phone:"9876543216",warehouse:"Bangalore Warehouse",quantity:12,reorder_level:10},{sku:1008,product_name:"Motherboard",category:"Components",supplier_name:"ASUS Distributors",supplier_phone:"9876543217",warehouse:"Chennai Warehouse",quantity:6,reorder_level:10},{sku:1009,product_name:"Wireless Headphones",category:"Accessories",supplier_name:"Sony Distributors",supplier_phone:"9876543218",warehouse:"Coimbatore Warehouse",quantity:45,reordereorder_level:15},{sku:1010,product_name:"Power Supply",category:"Components",supplier_name:"Corsair Traders",supplier_phone:"9876543219",warehouse:"Bangalore Warehouse",quantity:9,reorder_level:12}])
Inventory> db.inventory.find().pretty()
[
  {
    _id: ObjectId('6b2d035eb42af54a694cafd1'),
    sku: 1001,
    product_name: 'Dell Laptop',
    category: 'Electronics',
    supplier_name: 'Dell Suppliers',
    supplier_phone: '9876543210',
    warehouse: 'Chennai Warehouse',
    quantity: 50,
    reorder_level: 10
  },
  {
    _id: ObjectId('6b2d035eb42af54a694cafd2'),
    sku: 1002,
    product_name: 'HP Keyboard',
    category: 'Accessories',
    supplier_name: 'HP Distributors',
    supplier_phone: '9876543211',
    warehouse: 'Coimbatore Warehouse',
    quantity: 25,
    reorder_level: 15
  },
  {
    _id: ObjectId('6b2d035eb42af54a694cafd3'),
    sku: 1003,
    product_name: 'Logitech Mouse',
    category: 'Accessories',
    supplier_name: 'Logitech India',
    supplier_phone: '9876543212',
    warehouse: 'Chennai Warehouse',
    quantity: 8,
    reorder_level: 10
  },
  {
    _id: ObjectId('6b2d035eb42af54a694cafd4'),
    sku: 1004,
    product_name: 'Samsung Monitor',
    category: 'Electronics',
    supplier_name: 'Samsung Traders',
    supplier_phone: '9876543213',
    warehouse: 'Bangalore Warehouse',
    quantity: 30,
    reorder_level: 10
  },
  {
    _id: ObjectId('6b2d035eb42af54a694cafd5'),
    sku: 1005,
    product_name: 'USB Cable',
    category: 'Accessories',
    supplier_name: 'Tech World',
    supplier_phone: '9876543214',
    warehouse: 'Coimbatore Warehouse',
    quantity: 5,
    reorder_level: 20
  },
  {
    _id: ObjectId('6b2d035eb42af54a694cafd6'),
    sku: 1006,
    product_name: 'SSD 512GB',
    category: 'Storage',
    supplier_name: 'Western Digital',
    supplier_phone: '9876543215',
    warehouse: 'Chennai Warehouse',
    quantity: 40,
    reorder_level: 15
  },
  {
    _id: ObjectId('6b2d035eb42af54a694cafd7'),
    sku: 1007,
    product_name: 'RAM 16GB',
    category: 'Components',
    supplier_name: 'Kingston Suppliers',
    supplier_phone: '9876543216',
    warehouse: 'Bangalore Warehouse',
    quantity: 12,
    reorder_level: 10
  },
  {
    _id: ObjectId('6b2d035eb42af54a694cafd8'),
    sku: 1008,
    product_name: 'Motherboard',
    category: 'Components',
    supplier_name: 'ASUS Distributors',
    supplier_phone: '9876543217',
    warehouse: 'Chennai Warehouse',
    quantity: 6,
    reorder_level: 10
  },
  {
    _id: ObjectId('6b2d035eb42af54a694cafd9'),
    sku: 1009,
    product_name: 'Wireless Headphones',
    category: 'Accessories',
    supplier_name: 'Sony Distributors',
    supplier_phone: '9876543218',
    warehouse: 'Coimbatore Warehouse',
    quantity: 45,
    reorder_level: 15
  },
  {
    _id: ObjectId('6b2d035eb42af54a694cafda'),
    sku: 1010,
    product_name: 'Power Supply',
    category: 'Components',
    supplier_name: 'Corsair Traders',
    supplier_phone: '9876543219',
    warehouse: 'Bangalore Warehouse',
    quantity: 9,
    reorder_level: 12
  }
]
Inventory> db.inventory.aggregate([{        $group: {           _id: "$category", count: { $sum: 1 }     }    }])
[
  { _id: 'Accessories', count: 4 },
  { _id: 'Electronics', count: 2 },
  { _id: 'Storage', count: 1 },
  { _id: 'Components', count: 3 }
]