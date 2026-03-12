# Lesson Summary: Database Design & Film Shop eCommerce

Today's lesson focused on transitioning from basic database exercises to designing a robust, real-world tracking and sales system for a specialized **Film and Vintage Camera Shop**.

## 1. Requirement Analysis & Problem Solving
We analyzed the business pain points for a film shop, such as:
*   **Manual tracking:** Customers don't know the status of their film processing.
*   **Inventory management:** Difficulty in locating finished film rolls or cameras under repair.
*   **Customer Records:** The need for digital appointment cards and spending history.

## 2. Database Schema Design
We moved beyond simple tables to a specialized schema that handles services (developing) and products (cameras/film) simultaneously.

### Key Table Relationships:
*   **One-to-Many:** One `Customer` can have many `Orders`.
*   **Many-to-Many:** `Orders` and `Products` are linked via `OrderItems`.
*   **Tracking Tables:** Specialized tables (`FilmProcessing`, `CameraRepairs`) link to `OrderItems` to provide granular status updates.

```sql
-- Example: Linking Order Items to specialized tracking
CREATE TABLE FilmProcessing (
    processing_id SERIAL PRIMARY KEY,
    order_item_id INTEGER REFERENCES OrderItems(order_item_id),
    status VARCHAR(50) DEFAULT 'Received',
    storage_location_id INTEGER REFERENCES StorageLocations(location_id)
);
```

## 3. Data Seeding & Validation
We implemented seed data to simulate a live environment, ensuring that relationships between customers, staff, and inventory locations were correctly mapped.

## 4. Business Intelligence Queries
We developed complex SQL queries to solve specific business problems:
*   **Tracking Status:** Joining multiple tables to show a customer where their film is in the process.
*   **Locating Items:** Using `COALESCE` and `JOINs` to find exactly which shelf an item is stored on.
*   **Spending History:** Aggregating data with `SUM()` and `GROUP BY` to identify VIP customers.

```sql
-- Query to find item location for a customer
SELECT 
    c.name, 
    sl.shelf_name, 
    sl.box_name
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN FilmProcessing fp ON oi.order_item_id = fp.order_item_id
JOIN StorageLocations sl ON fp.storage_location_id = sl.location_id
WHERE c.name = 'John Doe';
```

## 5. Project Documentation
We established `GEMINI.md` as the "Source of Truth" for the project, documenting the architecture, technology stack, and development conventions to ensure consistency in future interactions.
