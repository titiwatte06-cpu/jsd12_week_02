TRUNCATE TABLE Orders RESTART IDENTITY CASCADE;

-- Seed data for Film Shop Database

-- 1. Insert Customers
INSERT INTO Customers (name, phone_number, line_id) VALUES
('John Doe', '0917318306', 'john_doe_line'),
('Jane Smith', '0821234567', 'jane_s'),
('Somsak Rakfilm', '0956781234', 'somsak_f');

-- 2. Insert Staff
INSERT INTO Employees (first_name, last_name, role) VALUES
('Somchai', 'Jaidee', 'Manager'),
('Wichai', 'Kengmak', 'Technician'),
('Mali', 'Suwann', 'Sales');

-- 3. Insert Storage Locations
INSERT INTO StorageLocations (shelf_name, box_name, description) VALUES
('Shelf A', 'Box 1', 'Top shelf for film rolls'),
('Shelf A', 'Box 2', 'Bottom shelf for cameras'),
('Shelf B', 'Repair Bin 1', 'Ongoing repairs'),
('Shelf B', 'Pickup Bin', 'Ready for pickup items');

-- 4. Insert Products/Services
INSERT INTO Products (name, description, price, product_type, stock_level) VALUES
('Kodak Gold 200', '35mm Color Film', 350.00, 'Film', 50),
('Fujifilm C200', '35mm Color Film', 400.00, 'Film', 20),
('Olympus OM-10', 'Classic 35mm SLR Camera', 4500.00, 'Camera', 2),
('Film Developing (Color)', 'C-41 process developing and scanning', 150.00, 'Film Developing Service', 999),
('Camera Cleaning', 'Internal and external cleaning', 500.00, 'Repair Service', 999),
('Shutter Repair', 'Mechanical shutter fix', 1200.00, 'Repair Service', 999);

-- 5. Insert Orders
-- Order 1: John Doe buys film and developing
INSERT INTO Orders (customer_id, staff_id, total_amount, status) VALUES
(1, 3, 500.00, 'Processing'); -- Order for Kodak Gold (350) + Developing (150)

-- Order 2: Somsak brings camera for repair
INSERT INTO Orders (customer_id, staff_id, total_amount, status) VALUES
(3, 3, 1200.00, 'Processing'); -- Order for Shutter Repair

-- 6. Insert Order Items
-- Order 1 Items
INSERT INTO OrderItems (order_id, product_id, quantity, unit_price, subtotal) VALUES
(1, 1, 1, 350.00, 350.00),
(1, 4, 1, 150.00, 150.00);

-- Order 2 Items
INSERT INTO OrderItems (order_id, product_id, quantity, unit_price, subtotal) VALUES
(2, 6, 1, 1200.00, 1200.00);

-- 7. Insert Film Processing Status
INSERT INTO FilmProcessing (order_item_id, status, storage_location_id, estimated_completion_date) VALUES
(2, 'Developing', 1, NOW() + INTERVAL '2 days'); -- Linked to "Film Developing (Color)" in Order 1

-- 8. Insert Camera Repair Status
INSERT INTO CameraRepairs (order_item_id, camera_model, serial_number, problem_description, status, storage_location_id, estimated_completion_date) VALUES
(3, 'Nikon F3', '1234567', 'Shutter stuck at high speeds', 'Diagnostic', 3, NOW() + INTERVAL '7 days');
