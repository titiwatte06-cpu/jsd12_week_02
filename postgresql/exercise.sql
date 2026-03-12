/* select * from staff //exercise 1*/

/* select * from menuitems where category = 'Burger' //exercise 2 */

/* select * from menuitems order by price DESC //exercise 3 */

/* select * from menuitems order by price ASC limit 3 //exercise 4 */

/* select i.name as ingredient_name
from ingredients as i 
left join suppliers s 
on i.supplier_id = s.supplier_id
where s.name = 'Patty''s Premium Meats' //exercise 5 */ 

/* select * from orders where staff_id = 1 //exercise 6 */

/* select s.first_name , s.last_name , count(o.order_id) as order_count 
from staff as s 
join orders as o 
on o.staff_id = s.staff_id
group by s.staff_id 
order by order_count DESC //exercise 7 */

/* SELECT
    DATE(order_date) AS sales_day,
    SUM(total_price) AS daily_revenue
FROM Orders
GROUP BY sales_day
ORDER BY sales_day; //exercise 8 */ /*ข้อนี้ทำผิดนิดหน่อย */

/*select m.name , oi.item_id , SUM(oi.quantity) as item_quantity
from orderitems as oi 
join menuitems as m 
on oi.item_id = m.item_id
group by oi.item_id , m.name 
order by item_quantity DESC
limit 1;*/ /*exercise 9 */



/* select i.name  , m.name , r.quantity_needed
from ingredients as i
join recipeitems as r on i.ingredient_id = r.ingredient_id
join menuitems as m on r.item_id = m.item_id

where m.name = 'Bacon Cheeseburger'; exercise 10 */



