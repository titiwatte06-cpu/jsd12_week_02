CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    age INTEGER,
    phone_number VARCHAR(20),
    line_id VARCHAR(100)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,     
    product_name VARCHAR(255) NOT NULL, 
    price DECIMAL(10, 2) NOT NULL,    
    description TEXT,                  
    stock_level INTEGER DEFAULT 0     
);

CREATE TABLE Flim_orders (
    orderID SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id), 
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, 
    product_type VARCHAR(100) NOT NULL,
    customerID INTEGER NOT NULL REFERENCES Customers(customer_id) 
);