-- DataCamp SQL Associate Practical Exam: Hotel Operations Analysis
-- Author: Ahmed Osama
-- Date: September 19, 2025

-- TASK 1: Data Validation and Cleaning
-- Cleaning the 'branch' table based on the provided data description.
WITH clean_branch_cte AS (
    SELECT 
        id,
        COALESCE(location, 'Unknown') AS location, 
        COALESCE(total_rooms, 100) AS total_rooms, 
        COALESCE(staff_count, total_rooms * 1.5) AS staff_count, 
        COALESCE(NULLIF(opening_date, ''), '2023') AS opening_date, 
        CASE 
            WHEN target_guests IN ('B.', 'Busniess') THEN 'Business' 
            WHEN target_guests IS NULL THEN 'Leisure' 
            ELSE target_guests 
        END AS target_guests
    FROM branch
)
SELECT * FROM clean_branch_cte; -- Saving as 'clean_branch_data'


-- TASK 2: Average and Maximum Duration per Service
-- Calculating performance metrics for each branch and service.
SELECT 
    service_id,
    branch_id,
    ROUND(AVG(time_taken), 2) AS avg_time_taken, 
    ROUND(MAX(time_taken), 2) AS max_time_taken  
FROM Request
GROUP BY service_id, branch_id; -- Saving as 'average_time_service'


-- TASK 3: Targeted Regional Analysis
-- Extracting details for Meal and Laundry services in EMEA and LATAM.
SELECT 
    s.description,
    b.id,
    b.location,
    r.id AS request_id,
    r.rating
FROM branch AS b
LEFT JOIN Request AS r ON b.id = r.branch_id
LEFT JOIN Service AS s ON r.service_id = s.id
WHERE b.location IN ('EMEA', 'LATAM') 
  AND s.description IN ('Meal', 'Laundry'); 
-- Saving as 'target_hotels'


-- TASK 4: Low-Rating Performance Identification
-- Identifying combinations where average rating is below the 4.5 target.
SELECT 
    service_id,
    branch_id,
    ROUND(AVG(rating), 2) AS avg_rating 
FROM Request
GROUP BY service_id, branch_id
HAVING AVG(rating) < 4.5; 
-- Saving as 'average_rating'