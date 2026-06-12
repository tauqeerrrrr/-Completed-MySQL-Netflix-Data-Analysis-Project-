use churn_db;
#Total Customer 
select count(*) from netflix_titles;
describe netflix_titles;
select date_added from netflix_titles;
describe netflix_titles;

select sum(case when director is null then 1 else 0 end ) as null_values,
round(sum(case when director is null then 1 else 0 end )*100/(select count(*) from netflix_titles),2) as Null_Val_pct
 from netflix_titles;
--  P1 Data cleaning + null analysis — kaun sa column kitna messy hai?
select 
sum( case when type is null then 1 else 0 end) as type_null,
sum( case when title is null then 1 else 0 end) as title_null,
sum( case when director is null then 1 else 0 end) as director_null,
sum( case when cast is null then 1 else 0 end) as cast_null,
sum( case when country is null then 1 else 0 end) as country_null,
sum( case when date_added is null then 1 else 0 end) as date_added_null,
sum( case when rating is null then 1 else 0 end) as rating_null,
sum( case when duration is null then 1 else 0 end) as duration_null,
sum( case when listed_in is null then 1 else 0 end) as listed_in_null,
sum( case when description is null then 1 else 0 end) as description_null
 from netflix_titles;
 
 ## fill the null values
 select director from netflix_titles;
 update netflix_titles
 set director = "Unknow"
 where director is null;
 
 
 select cast  from netflix_titles;
 update netflix_titles
 set cast="Unknow"
 where cast is null;
 
  select country from netflix_titles;
  update netflix_titles
  set country ="Unknow"
  where country is null ;
 
 update netflix_titles
 set date_added='January 1, 2020'
 where  date_added is null;
 
describe netflix_titles ;
alter table netflix_titles 
modify column date_added date;

SELECT
    date_added,
    STR_TO_DATE(date_added, '%M %d, %Y') AS converted_date
FROM netflix_titles;

update	 netflix_titles 
set date_added=STR_TO_DATE(date_added, '%M %d, %Y');
select * from netflix_titles;

alter table netflix_titles
modify column date_added date;

describe netflix_titles;

-- Top 10 content-producing countries — aur India ka kya position hai?
select country, count(show_id) as Total_content from netflix_titles
group by 1 order by 2 desc limit 10;
 # India has a second place 
 
 #P6 Top 20 most prolific directors — aur unka genre/type breakdown
WITH top_directors AS
(
    SELECT director,
           COUNT(*) AS total_titles
    FROM netflix_titles
    WHERE director IS NOT NULL
    GROUP BY director
    ORDER BY total_titles DESC
    LIMIT 20
)

SELECT
    n.director,
    n.type,
    COUNT(*) AS total_titles
FROM netflix_titles n
JOIN top_directors t
    ON n.director = t.director
GROUP BY n.director, n.type
ORDER BY n.director, total_titles DESC;


-- P8
--  — konse months mein zyada content aata hai?
select extract(Month from date_added) as Month , Count(show_id) content from netflix_titles
group by 1 order by 2 desc ;


-- P9  Window function — director ka cumulative content growth over tim
SELECT
    year,
    total_content,
    SUM(total_content) OVER (
        ORDER BY year
    ) AS cumulative_content
FROM
(
    SELECT
        EXTRACT(YEAR FROM date_added) AS year,
        COUNT(*) AS total_content
    FROM netflix_titles
    WHERE date_added IS NOT NULL
    GROUP BY year
) t;


-- P12
-- TV Show multi-season analysis — kaun se shows Netflix pe zyada seasons tak chale?
SELECT
    title,
    CAST(
        SUBSTRING_INDEX(duration,' ',1)
        AS UNSIGNED
    ) AS seasons
FROM netflix_titles
WHERE type='TV Show'
ORDER BY seasons DESC
LIMIT 10;


-- 3
-- Release lag analysis — kitne saal baad content Netflix pe aata hai?
SELECT
    title,
    type,
    release_year,
    YEAR(date_added) AS added_year,
    YEAR(date_added) - release_year AS release_lag_years
FROM netflix_titles
WHERE date_added IS NOT NULL;

