-- 1. Customers Table
CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    line_id VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Storage Locations Table (to solve the "lost film" pain point)
CREATE TABLE StorageLocations (
    location_id SERIAL PRIMARY KEY,
    shelf_name VARCHAR(50) NOT NULL,
    box_name VARCHAR(50),
    description TEXT
);

-- 3. Products/Services Table
-- Types: 'Camera', 'Film', 'Accessory', 'Repair Service', 'Film Developing Service'
CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    product_type VARCHAR(50) NOT NULL,
    stock_level INTEGER DEFAULT 0
);

-- 4. Employees Table (reusing concept from previous exercise)
CREATE TABLE Employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    role VARCHAR(50)
);

-- 5. Orders Table
CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES Customers(customer_id),
    staff_id INTEGER REFERENCES Employees(employee_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'Processing' -- 'Processing', 'Completed', 'Cancelled'
);

-- 6. Order Items Table
CREATE TABLE OrderItems (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES Orders(order_id),
    product_id INTEGER REFERENCES Products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL
);

-- 7. Film Processing Tracking (to solve tracking pain point)
CREATE TABLE FilmProcessing (
    processing_id SERIAL PRIMARY KEY,
    order_item_id INTEGER REFERENCES OrderItems(order_item_id),
    status VARCHAR(50) DEFAULT 'Received', -- 'Received', 'Developing', 'Scanning', 'Ready for Pickup', 'Picked Up'
    storage_location_id INTEGER REFERENCES StorageLocations(location_id),
    estimated_completion_date TIMESTAMP,
    actual_completion_date TIMESTAMP,
    digital_link TEXT -- for automated file delivery
);

-- 8. Camera Repairs Tracking (to solve repair status pain point)
CREATE TABLE CameraRepairs (
    repair_id SERIAL PRIMARY KEY,
    order_item_id INTEGER REFERENCES OrderItems(order_item_id),
    camera_model VARCHAR(255),
    serial_number VARCHAR(100),
    problem_description TEXT,
    repair_history TEXT, -- historical data for the camera
    status VARCHAR(50) DEFAULT 'Received', -- 'Received', 'Diagnostic', 'Repairing', 'Ready for Pickup', 'Picked Up'
    storage_location_id INTEGER REFERENCES StorageLocations(location_id),
    estimated_completion_date TIMESTAMP
);
