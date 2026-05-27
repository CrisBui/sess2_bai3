-- 1
CREATE SCHEMA sales;

-- 2
CREATE TABLE sales.Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    stock_quantity INTEGER NOT NULL CHECK (stock_quantity >= 0)
);

-- 3
CREATE TABLE sales.Orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    member_id INTEGER,
    
    CONSTRAINT fk_orders_members
        FOREIGN KEY (member_id) REFERENCES library.Members(member_id)
        ON DELETE SET NULL
);

-- 4
CREATE TABLE sales.OrderDetails (
    order_detail_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    
    CONSTRAINT fk_orderdetails_orders
        FOREIGN KEY (order_id) REFERENCES sales.Orders(order_id)
        ON DELETE CASCADE,
        
    CONSTRAINT fk_orderdetails_products
        FOREIGN KEY (product_id) REFERENCES sales.Products(product_id)
        ON DELETE RESTRICT
);
