# GEMINI.md - Film Shop Project

## Project Overview
This project is an **eCommerce and Service Tracking System** for a specialized **Film and Vintage Camera Shop**. It aims to solve common pain points in the film community, such as tracking the status of film developing/scanning and camera repairs, and managing inventory for physical items.

### Main Technologies
*   **Database:** PostgreSQL (Schema design, seeding, and complex business queries).
*   **Logic Layer:** JavaScript (Prototype models for customers, orders, and transactions).
*   **Design Tools:** Excalidraw (Used for Business Model Canvas, Use Case Diagrams, and ER Diagrams).

### Key Features
*   **Order Tracking:** Status monitoring for film processing ('Received', 'Developing', 'Scanning', etc.) and camera repairs.
*   **Storage Management:** Detailed location tracking (Shelves/Boxes) to prevent lost customer items.
*   **Customer History:** Recording spending habits and repair/camera history.
*   **Product Catalog:** Managing stock for film rolls, cameras, and accessories.

---

## Building and Running

### Database (PostgreSQL)
The database logic is contained in the `postgresql/` directory. 
1.  **Initialize Schema:** Run `postgresql/film_shop_schema.sql` to create the tables.
2.  **Seed Data:** Run `postgresql/film_shop_seed.sql` to populate the database with sample customers, products, and tracking items.
3.  **Run Reports:** Use `postgresql/film_shop_queries.sql` to generate business reports (Status tracking, customer spending, etc.).

### JavaScript
To run the prototype logic or verify object structures:
```powershell
node 06_bring-it-to-javascript.js
```

---

## Directory Structure
*   `01_my-ecommerce.md`: Vision, problem statement, and proposed solutions.
*   `05_product-backlog.md`: Detailed requirements and feature roadmap.
*   `postgresql/`:
    *   `film_shop_schema.sql`: Core schema for the film shop.
    *   `film_shop_seed.sql`: Sample data for testing.
    *   `film_shop_queries.sql`: Business logic queries.
    *   `create-tables.sql` & `exercise.sql`: Historical learning exercises (Restaurant-themed).
*   `*.excalidraw`: Architectural diagrams and business models.

---

## Development Conventions
*   **Surgical Database Updates:** When modifying the schema, ensure foreign key constraints are maintained for tracking tables (e.g., `FilmProcessing` depends on `OrderItems`).
*   **Naming Convention:** SQL tables use `PascalCase` (e.g., `OrderItems`), and JavaScript variables use `camelCase` (e.g., `customerID`).
*   **Status Management:** Use the standardized status strings defined in `film_shop_schema.sql` to ensure consistent tracking across the system.
