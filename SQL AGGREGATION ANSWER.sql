USE WORLD;

##Q1
select
CountryCode,
count(*) as City_Count
from city
group by CountryCode;

##Q2
select
Continent,count(*)
as Country_count
from country
group by Continent
having count(*)> 30;

##Q3
select
region,
sum(Country_Pop) as Total_Population
from country
group by Region
having sum(Country_Pop)>200000000;

##Q4
select
continent,
avg(GNP) as avg_GNP
from country
group by continent
order by avg_GNP desc
limit 5;

##Q5
SELECT co.Continent,
COUNT(cl.Language) AS total_official_languages
FROM country co
JOIN countrylanguage cl
ON co.country_Code = cl.CountryCode
WHERE cl.IsOfficial = 'T'
GROUP BY co.Continent;

##Q6
select continent,
max(GNP) AS max_GNP,
min(GNP) AS min_GNP
from country
group by continent;

##Q7
SELECT c.CountryCode, AVG(c.City_Pop) AS avg_city_population
FROM city c
GROUP BY c.CountryCode
ORDER BY avg_city_population DESC
LIMIT 1;

##Q8
SELECT co.Continent, AVG(ci.City_Pop) AS avg_city_population
FROM city ci
JOIN country co
ON ci.CountryCode = co.Country_Code
GROUP BY co.Continent
HAVING AVG(ci.City_Pop) > 200000;

##Q9
SELECT Continent,
SUM(country_pop) AS total_population,
round(Avg(LifeExpectancy),5) AS avg_life_expectancy
FROM country
GROUP BY Continent
ORDER BY avg_life_expectancy DESC;

##Q10
SELECT Continent,
AVG(LifeExpectancy) AS avg_life_expectancy,
SUM(country_pop) AS total_population
FROM country
GROUP BY Continent
HAVING SUM(country_pop) > 200000000
ORDER BY avg_life_expectancy DESC
LIMIT 3;