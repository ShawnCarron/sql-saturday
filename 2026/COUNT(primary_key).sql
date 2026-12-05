SELECT * FROM film    
    

SELECT
        f.rating AS Rating,
        COUNT(f.film_id) AS "Rating Count"
    FROM film f
    GROUP BY f.rating;
    
    
    
        SELECT
        f.rating AS Rating,
        COUNT(f.rating) AS "Rating Count"
    FROM film f
    GROUP BY f.rating;