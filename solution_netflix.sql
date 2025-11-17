--Netflix Project 

CREATE TABLE NETFLIX (
	SHOW_ID VARCHAR(6),
	TYPE VARCHAR(10),
	TITLE VARCHAR(150),
	DIRECTOR VARCHAR(208),
	CASTS VARCHAR(1000),
	COUNTRY VARCHAR(150),
	DATE_ADDED VARCHAR(50),
	RELEASE_DATE INT,
	RATING VARCHAR(10),
	DURATION VARCHAR(15),
	LISTED_IN VARCHAR(25),
	DESCRIPTION VARCHAR(250)
);
ALTER TABLE NETFLIX
ALTER COLUMN LISTED_IN TYPE VARCHAR(250);

SELECT
	*
FROM
	NETFLIX;

SELECT
	COUNT(*) AS TOTAL_CONTENT
FROM
	NETFLIX

SELECT DISTINCT
	TYPE
FROM
	NETFLIX;

--15 business problems 

--1. Count the number of movies vs tv shows

SELECT
	TYPE,
	COUNT(*) AS TOTAL_CONTENT
FROM
	NETFLIX
GROUP BY
	TYPE
--2. Find the most common rating for movies and tv show
SELECT
	TYPE,
	RATING
FROM
	(
		SELECT
			TYPE,
			RATING,
			COUNT(*),
			RANK() OVER (
				PARTITION BY
					TYPE
				ORDER BY
					COUNT(*)
			) AS RANKING
		FROM
			NETFLIX
		GROUP BY
			1,
			2
		ORDER BY
			1,
			3 DESC
	) AS T1
WHERE
	RANKING = 1

--3. list all movies relesdes in a specific year(e.g., 2020)

SELECT
	*
FROM
	NETFLIX
WHERE
	TYPE = 'Movie'
	AND RELEASE_DATE = 2020
--4. find the top 5 counries with the most content on netflix 

SELECT
	UNNEST(STRING_TO_ARRAY(COUNTRY, ',')) AS NEW_COUNTRY,
	COUNT(SHOW_ID) AS TOTAL_CONTENT
FROM
	NETFLIX
GROUP BY
	1
ORDER BY
	2 DESC
LIMIT
	5
--5. Identify the longest movie or tv show duration 

SELECT
	*
FROM
	NETFLIX
WHERE
	TYPE = 'Movie'
	AND DURATION = (
		SELECT
			MAX(DURATION)
		FROM
			NETFLIX
	)
--6. find content added in the last five year 

SELECT
	*
FROM
	NETFLIX
WHERE
	TO_DATE(DATE_ADDED, 'month DD, YYYY') >= CURRENT_DATE - INTERVAL '5 year'

--7. find all the movies and tv shows directed by Rajiv Chilaka

SELECT
	*
FROM
	NETFLIX
WHERE
	DIRECTOR LIKE  '%Rajiv Chilaka%'

	
--8. List all TV shows with more than 5 seasons

select * from netflix where 

--9. Count the number of content items in each genre

--10.Find each year and the average numbers of content release in India on netflix. 
  return top 5 year with highest avg content release!


--11. List all movies that are documentaries

SELECT
	*
FROM
	NETFLIX
WHERE
	LISTED_IN LIKE '%Documentaries%' 

	
-- 10. Find each year and the average numbers of content release by India on netflix. 
-- return top 5 year with highest avg content release !


SELECT 
	country,
	release_year,
	COUNT(show_id) as total_release,
	ROUND(
		COUNT(show_id)::numeric/
								(SELECT COUNT(show_id) FROM netflix WHERE country = 'India')::numeric * 100 
		,2
		)
		as avg_release
FROM netflix
WHERE country = 'India' 
GROUP BY country, 2
ORDER BY avg_release DESC 
LIMIT 5

--13. Find how many movies actor 'Salman Khan' appeared in last 10 years!

select * from netflix where casts like '%Salman Khan%'
and release_date > extract(year from current_date) - 10
--14. Find the top 10 actors who have appeared in the highest number of movies produced in India.

SELECT 
	UNNEST(STRING_TO_ARRAY(casts, ',')) as actor,
	COUNT(*)
FROM netflix
WHERE country = 'India'
GROUP BY 1
ORDER BY 2 DESC
LIMIT 10



/*15.Categorize the content based on the presence of the keywords 'kill' and 'violence' in 
 the description field. Label content containing these keywords as 'Bad' and all other 
 content as 'Good'. Count how many items fall into each category.*/

 
SELECT 
    category,
	TYPE,
    COUNT(*) AS content_count
FROM (
    SELECT 
		*,
        CASE 
            WHEN description ILIKE '%kill%' OR description ILIKE '%violence%' THEN 'Bad'
            ELSE 'Good'
        END AS category
    FROM netflix
) AS categorized_content
GROUP BY 1,2
ORDER BY 2



