-- 1. สร้างตารางชื่อ users
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name TEXT,
    email TEXT UNIQUE
);

-- 2. ลองเพิ่มข้อมูล
INSERT INTO users (name, email) 
VALUES ('Your Name', 'test@example.com');

-- 3. ดึงข้อมูลออกมาดู
SELECT * FROM users;