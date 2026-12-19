use sakila ; 
-- PART 1 

-- 1 

SELECT c.first_name ,c.last_name , r.rental_id , r.rental_date
FROM customer c 
INNER JOIN rental r ON c.customer_id = r.customer_id ;

-- 2 

SELECT c.first_name , c.last_name , p.payment_id ,p.amount , p.payment_date
FROM customer c
INNER JOIN  payment p ON c.customer_id = p.customer_id ;

-- 3 

SELECT  f.title , l.name
FROM film f
INNER JOIN language l ON l.language_id  = f.language_id ;

-- 4 

SELECT f.title , c.name FROM film f 
INNER JOIN film_category fc ON f.film_id=fc.film_id 
INNER JOIN category c ON c.category_id = fc.category_id ;

-- 5 

Select a.first_name , a.last_name ,f.title 
FROM film f 
INNER JOIN film_actor fa ON fa.film_id = f.film_id 
INNER JOIN actor a ON a.actor_id = fa.actor_id ;

-- PART 2

-- 6 

SELECT c.first_name , c.last_name ,r.rental_id 
FROM customer c 
left join rental r ON r.customer_id = c.customer_id ;

-- 7 

SELECT f.title , i.inventory_id FROM film f 
LEFT JOIN inventory i ON i.film_id = f.film_id ;


-- 8 

SELECT c.name ,f.title FROM category c 
LEFT JOIN film_category fc ON fc.category_id = c.category_id 
LEFT JOIN film f ON f.film_id = fc.film_id ;

-- 9 

SELECT c.first_name , c.last_name , p.payment_id , p.amount,p.payment_date  
FROM payment p 
RIGHT JOIN customer c ON c.customer_id = p.customer_id ;

-- 10 

SELECT f.title , i.inventory_id FROM inventory i
RIGHT JOIN film f ON f.film_id = i.film_id ;

-- 11 

SELECT s.first_name ,s.last_name , p.amount FROM staff s 
LEFT JOIN payment p ON p.staff_id = s.staff_id ;

-- PART 3 

-- 12 

SELECT title FROM film
WHERE rental_rate > ( SELECT AVG(rental_rate) FROM film ); 

-- 13 

SELECT title FROM film 
WHERE length > ( SELECT AVG(length) FROM film);

-- 14 

SELECT first_name , last_name from customer 
WHERE address_id in ( SELECT address_id FROM address 
                     WHERE city_id = ( SELECT city_id FROM address 
                                       WHERE address_id = ( SELECT address_id FROM customer
                                                            WHERE customer_id = 1)));
                                                            
-- 15 
 
 SELECT payment_id , amount FROM payment 
 WHERE amount > (SELECT AVG(amount) FROM payment);
 
 -- 16 
 
 SELECT first_name , last_name FROM actor 
 WHERE actor_id in( SELECT actor_id 
                    FROM film_actor
                    WHERE film_id in ( SELECT film_id FROM film 
                                     WHERE film_id  in ( SELECT film_id FROM film_category
													  WHERE category_id  in ( SELECT category_id 
																		   FROM category 
																		   WHERE name ='Action'))));
                                                      
                                                      
-- 17 

SELECT title FROM film 
WHERE rental_rate = ( SELECT rental_rate FROM film 
                      WHERE title ='ALIEN CENTER');
		
-- PART 4 

-- 18 

SELECT title , length , row_number() OVER( ORDER BY length ASC ) AS rom_rank
FROM film ;

-- 19 

SELECT payment_id , amount , row_number() OVER( ORDER BY amount DESC) AS row_rank
FROM payment; 
                                     
-- 20 

SELECT c.first_name ,c.last_name , r.rental_date , row_number() 
OVER( partition by c.first_name ,c.last_name ORDER BY rental_date DESC) AS row_rank 
FROM customer c 
INNER JOIN rental r ON c.customer_id = r.customer_id ;
 
 
 -- 21
 
 SELECT c.first_name , c.last_name , p.amount , row_number() 
 OVER ( partition by c.first_name , c.last_name ORDER BY amount DESC) AS row_rank 
 FROM customer c 
 INNER JOIN payment p ON p.customer_id = c.customer_id ;
 
 -- PART 5 
 
 -- 22 
 
 SELECT title , length , rank() 
 OVER( ORDER BY length DESC ) AS row_rank 
 FROM film ;
 
 -- 23 
 
 SELECT title , rental_rate , dense_rank() 
 OVER( ORDER BY rental_rate DESC) AS row_rank 
 FROM film ;
 
 -- 24 
 
 SELECT c.first_name ,c.last_name , sum(p.amount) AS sales , rank()
 OVER( ORDER BY sum(p.amount) DESC ) AS sales_rank 
 FROM customer c 
 INNER JOIN payment p ON p.customer_id = c.customer_id 
 GROUP BY c.first_name ,c.last_name ;
 
 -- 25 
 
 SELECT s.first_name , s.last_name , COUNT(r.rental_id) AS transactions , dense_rank() 
 OVER ( ORDER BY COUNT(R.rental_id) DESC) AS row_rank
 FROM staff s 
 INNER JOIN rental r ON r.staff_id = s.staff_id 
 GROUP BY s.first_name , s.last_name ;
 
 -- 26 
 
 SELECT rating ,title , length , rank() 
 OVER ( partition bY rating ORDER BY length) AS row_rank
 FROM film ;
  
  -- 27 
  
  SELECT c.name , f.title , f.rental_rate ,dense_rank()
  OVER ( partition by c.name ORDER BY f.rental_rate DESC) AS row_rank
  FROM film f 
  INNER JOIN film_category fc ON fc.film_id = f.film_id 
  INNER JOIN category c ON c.category_id = fc.category_id ;
  
  
  -- PART 6 
  
  -- 28 
  
  SELECT c.name, f.title , row_number()
  OVER ( partition by c.name ORDER BY f.title ASC ) 
  FROM film f 
  INNER JOIN film_category fc ON f.film_id = fc.film_id 
  INNER JOIN category c ON c.category_id = fc.category_id ;
  
  
  -- 29 
  
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(p.amount) AS total_payment
FROM customer c
JOIN payment p
    ON c.customer_id = p.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING SUM(p.amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(amount) AS customer_total
        FROM payment
        GROUP BY customer_id
    ) AS totals
);

-- 30 

SELECT c.first_name , c.last_name , COUNT(r.rental_id)  AS transactions ,rank()
OVER (ORDER BY COUNT(r.rental_id) DESC ) AS row_rank
FROM customer c 
INNER JOIN rental r ON r.customer_id = c.customer_id 
group by c.first_name , c.last_name ;
 
 -- 31
 
 SELECT rating , title , length , row_number() 
 OVER ( partition by rating ORDER BY length DESC ) AS row_rank
 FROM film ;
 WITH film_rank AS  (SELECT rating , title , length , row_number() 
 OVER ( partition by rating ORDER BY length DESC ) AS row_rank
 FROM film )
	SELECT * FROM film_rank 
    WHERE row_rank BETWEEN 1 AND 3 ;
    
    -- 32 
    
   SELECT a.first_name , a.last_name , count(fa.film_id) AS total_films , dense_rank() 
   OVER ( ORDER BY count(fa.film_id) DESC ) AS row_rank 
   FROM actor a 
   INNER JOIN film_actor fa ON a.actor_id = fa.actor_id 
   GROUP BY  a.first_name , a.last_name 
   
    -- TOP SQL 'hamada'
    
		