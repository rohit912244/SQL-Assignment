use Aaryan; #Database

select * from country;

#Question 1 : Count how many cities are there in each country?
SELECT co.Name AS country,
       COUNT(ci.ID) AS total_cities
FROM country co
JOIN city ci ON co.Code = ci.CountryCode
GROUP BY co.Name;


#Question 2 : Display all continents having more than 30 countries.

SELECT Continent, COUNT(Name) AS total_countries
FROM country
GROUP BY Continent
HAVING COUNT(Name) > 30;


#Question 3 : List regions whose total population exceeds 200 million.

select Region,
sum(Population) as Total_Population

From country
Group by region
Having sum(Population)>200000000;


#Question 4 : Find the top 5 continents by average GNP per country.

select Continent,
round(AVG(GNP),3) as AVG_GNP
From country
Group by continent
order by AVG_GNP 
DESC limit 5;

#Question 5 : Find the total number of official languages spoken in each continent.
SELECT co.Continent,
       COUNT(DISTINCT cl.Language) AS official_languages_count
FROM country co
LEFT JOIN countrylanguage cl
  ON co.Code = cl.CountryCode
  AND cl.IsOfficial = 'T'
GROUP BY co.Continent
ORDER BY official_languages_count DESC;




#Question 6 : Find the maximum and minimum GNP for each continent.
Select continent,
max(GNP) as Max_GNP,
min(GNP) as Min_GNP
from country
group by continent;


#Question 7 : Find the country with the highest average city population.

select Population,


avg (Population) as Avg_Pop

from country
group by name

order by Avg_Pop DESC
limit 1
;



#Question 8 : List continents where the average city population is greater than 200,000.

select continent ,
avg(population) as avg_population
from country
group by continent
having avg_population > 200000;





#Question 9 : Find the total population and average life expectancy for each continent, ordered by average life
#expectancy descending.

select continent,
sum(Population) as Total_Population,
Avg(LifeExpectancy)as AVG_L_E
from country
group by continent
order by AVG_L_E DESC;

#Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where
#total population is over 200 million.
SELECT Continent,
       SUM(Population) AS Total_Population,
       AVG(LifeExpectancy) AS Avg_Life_Exp
FROM country
GROUP BY Continent
HAVING SUM(Population) > 200000000
ORDER BY Avg_Life_Exp DESC
LIMIT 3;
