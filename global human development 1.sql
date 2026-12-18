create database global_human_development;
use global_human_development;

select count(*)from undp_data;
select * from undp_data limit10;

select count(*) from world_bank;
select * from world_bank limit10;


select count(*) as matched_records from undp_data as u
inner join world_bank as w on u.iso3 = w.`Country Code` and u.year = w.year;

create or replace view combined_development_data as
select u.iso3, u.country, u.region, u.year, u.hdi, u.le, u.mys, u.eys, u.gnipc,
w.GDP_per_capita, w.GDP_growth, w.unemployment_rate, w.population from undp_data as u 
join world_bank as w on iso3 = w.`Country Code` and u.year = w.year;

select * from combined_development_data limit 10;

select count(*) as total_records, 
count(distinct iso3) as total_countries,
min(year) as first_year,
max(year) as last_year from combined_development_data;

select
count(*) as total_records,
sum(case when hdi is null then 1 else 0 end) as missing_hdi,
sum(case when le is null then 1 else 0 end) as missing_life_expectancy,
sum(case when mys is null then 1 else 0 end) as missing_mean_schooling,
sum(case when eys is null then 1 else 0 end) as missing_expected_schooling,
sum(case when gnipc is null then 1 else 0 end) as missing_gni_per_capita,

sum(case when GDP_per_capita is null then 1 else 0 end) as missing_gdp_per_capita,
sum(case when GDP_growth is null then 1 else 0 end) as missing_gdp_growth,
sum(case when Unemployment_rate is null then 1 else 0 end) as missing_unemployment,
sum(case when Population is null then 1 else 0 end) as missing_population
from combined_development_data;

select
case when hdi < 0.550 then 'Low HDI'
	 when hdi < 0.700 then 'Medium HDI'
	 when hdi < 0.800 then 'High HDI'
     else 'Very High HDI' end as hdi_category,
     count(*) as total_records, round(avg(hdi),3) as average_hdi
     from combined_development_data 
     group by hdi_category
     order by average_hdi;
     
select
case when GDP_per_capita < 2000 then 'Low income'
	 when GDP_per_capita < 10000 then 'Lower-Medium income'
     when GDP_per_capita < 30000 then 'Upper-middle income'
     else 'High income' end as income_category,
     count(*) as total_records,
     round(avg(hdi),3) as average_hdi,
     round(avg(GDP_per_capita),2) as average_gdp_per_capita 
     from combined_development_data
     group by income_category
     order by average_gdp_per_capita;
     
select country,
count(*) as years_of_data,
					 min(year) as first_year,
                     max(year) as last_year from combined_development_data
                     group by country
                     order by years_of_data desc limit 10;
                     
select region,
count(*) as total_records,
count(distinct iso3) as toal_countries,
round(avg(hdi),3) as average_hdi,
round(avg(le),2) as averege_life_expectancy,
round(avg(GDP_per_capita),2) as average_gep_per_capita,
round(avg(Unemployment_rate),2) as average_unemployment
from combined_development_data 
group by region
order by average_hdi desc;

select region,
count(*) as total_records,
count(distinct iso3) as toal_countries,
round(avg(hdi),3) as average_hdi,
round(avg(le),2) as averege_life_expectancy,
round(avg(GDP_per_capita),2) as average_gep_per_capita,
round(avg(Unemployment_rate),2) as average_unemployment
from combined_development_data 
where region is not null and trim(region)<>''
group by region
order by average_hdi desc;

select region,
count(*) as total_records,
count(distinct iso3) as total_countries
from combined_development_data
where region is not null and trim(region)<>''
group by region
order by total_records desc;

select count(*) as total_records,
sum(case when region is null or trim(region) =''
then 1 else 0 end) as missing_region,
sum(case when region is not null and trim(region)<>'' 
then 1 else 0 end) as available_region 
from combined_development_data;

select year, 
count(*) as total_records,
count(distinct iso3) as total_countries,
round(avg(hdi), 3) as avg_hdi,
round(avg(le),2) as avg_life_expectancy,
round(avg(mys),2) as avg_mean_schooling 
from combined_development_data 
group by year
order by year;

select case
when GDP_growth < 0 then 'negative growth'
when GDP_growth < 3 then 'low growth'
when GDP_growth < 6 then 'moderate growth'
else 'high growth'
end as growth_category,

count(*) as total_records,
round(avg(GDP_growth),2) as avg_growth,
round(avg(hdi),3) as avg_hdi,
round(avg(le),2) as avg_life_expectancy
from combined_development_data
group by 1
order by avg_growth;

SELECT country, Year,
    ROUND(GDP_Growth, 2) AS GDP_Growth,
    ROUND(hdi, 3) AS HDI,
    ROUND(le, 2) AS Life_Expectancy
FROM combined_development_data
WHERE GDP_Growth < 0
ORDER BY GDP_Growth ASC
LIMIT 15;

SELECT country, Year,
    ROUND(GDP_Growth, 2) AS GDP_Growth,
    ROUND(hdi, 3) AS HDI,
    ROUND(le, 2) AS Life_Expectancy
FROM combined_development_data
WHERE GDP_Growth < 0
AND hdi >= 0.700
ORDER BY GDP_Growth desc
LIMIT 15;

select case
when Unemployment_rate < 5 then 'low unemployment'
when Unemployment_rate < 10 then 'Moderate unemployment'
else 'high unemployment'
end as unemployment_category,
count(*) as total_records,
round(avg(unemployment_rate),2) as avg_unemployment,
round(avg(hdi),3) as avg_hdi,
round(avg(le),2) as avg_life_expectancy
from combined_development_data
group by 1
order by avg_unemployment;

select case
when Unemployment_rate < 5 then 'low unemployment'
when Unemployment_rate < 10 then 'Moderate unemployment'
else 'high unemployment'
end as unemployment_category,

case when hdi < 0.550 then 'low HDI'
	 when hdi < 0.700 then 'medium HDI'
     when hdi < 0.800 then 'high HDI'
     else 'very high HDI'
     END AS hdi_category,
          
count(*) as total_records,
round(avg(hdi),3) as avg_hdi
from combined_development_data
where Unemployment_rate is not null and hdi is not null
group by unemployment_category, hdi_category
order by unemployment_category, hdi_category;

select country,
count(*) as years_with_high_unemployment,
round(avg(unemployment_rate),2) as avg_unemployment,
round(avg(hdi),3) as avg_hdi,
min(year) as first_year,
max(year) as last_year
from combined_development_data
where Unemployment_rate >= 10 and hdi >= 0.800
group by country
order by years_with_high_unemployment desc;

select year,
round(unemployment_rate,2) as unemployment_rate,
round(hdi,3) as avg_hdi,
round(le,2) as life_expectancy,
round(GDP_Growth,2) as gdp_growth
from combined_development_data
where country = 'spain' 
and unemployment_rate >=10
and hdi >=0.800
order by year;

select year,
round(gnipc,2) as GNI_per_capita,
round(GDP_per_capita,2) as GDP_per_capita,
round(unemployment_rate,2) as unemployment_rate,
round(hdi,3) as HDI,
round(le,2) as life_expectanc
from combined_development_data
where country = 'Spain'
order by year;


SELECT
    MIN(Year) AS first_year,
    MAX(Year) AS last_year,

    ROUND(
        (MAX(GNIPC) - MIN(GNIPC)) / MIN(GNIPC) * 100, 2) AS gni_change_pct,

    ROUND(
        (MAX(GDP_Per_Capita) - MIN(GDP_Per_Capita))/ MIN(GDP_Per_Capita) * 100, 2) AS gdp_change_pct,

    ROUND(
        (MAX(hdi) - MIN(hdi))/ MIN(hdi) * 100, 2) AS hdi_change_pct,

    ROUND(MAX(le) - MIN(le), 2)
        AS life_expectancy_increase
FROM combined_development_data
WHERE country = 'Spain';

SELECT
ROUND((AVG(GDP_Per_Capita * hdi) - AVG(GDP_Per_Capita) * AVG(hdi)) /
        (STDDEV_POP(GDP_Per_Capita) * STDDEV_POP(hdi)),3) AS gdp_hdi_correlation
FROM combined_development_data
WHERE GDP_Per_Capita IS NOT NULL
  AND hdi IS NOT NULL;
  
SELECT ROUND((AVG(gnipc * hdi)- AVG(gnipc) * AVG(hdi))/
(STDDEV_POP(gnipc) * STDDEV_POP(hdi)),3) AS gni_hdi_correlation
FROM combined_development_data
WHERE gnipc IS NOT NULL
AND hdi IS NOT NULL;
  
SELECT
    ROUND((AVG(gnipc * le) - AVG(gnipc) * AVG(le))/
    (STDDEV_POP(gnipc) * STDDEV_POP(le)),3) AS gni_life_expectancy_correlation
FROM combined_development_data
WHERE gnipc IS NOT NULL
AND le IS NOT NULL;

SELECT
    ROUND((AVG(mys * hdi) - AVG(mys) * AVG(hdi))/
	(STDDEV_POP(mys) * STDDEV_POP(hdi)),3) AS schooling_hdi_correlation
FROM combined_development_data
WHERE mys IS NOT NULL
AND hdi IS NOT NULL;

SELECT
    ROUND((AVG(le * hdi)- AVG(le) * AVG(hdi))/
	(STDDEV_POP(le) * STDDEV_POP(hdi)),3) AS life_expectancy_hdi_correlation
FROM combined_development_data
WHERE le IS NOT NULL
  AND hdi IS NOT NULL;
  
SELECT
    ROUND((AVG(Population * hdi)- AVG(Population) * AVG(hdi))/
	(STDDEV_POP(Population) * STDDEV_POP(hdi)),3) AS population_hdi_correlation
FROM combined_development_data
WHERE Population IS NOT NULL
AND hdi IS NOT NULL;

SELECT
    ROUND((AVG(Unemployment_Rate * hdi)- AVG(Unemployment_Rate) * AVG(hdi))/
	(STDDEV_POP(Unemployment_Rate) * STDDEV_POP(hdi)),3) AS unemployment_hdi_correlation
FROM combined_development_data
WHERE Unemployment_Rate IS NOT NULL
  AND hdi IS NOT NULL;
  
SELECT country,
    ROUND(AVG(gnipc), 0) AS avg_gni_per_capita,
    ROUND(AVG(hdi), 3) AS avg_hdi,
    ROUND(AVG(le), 2) AS avg_life_expectancy,
    ROUND(AVG(mys), 2) AS avg_years_schooling
FROM combined_development_data
GROUP BY country
HAVING AVG(hdi) >= 0.750
   AND AVG(gnipc) < 20000
ORDER BY AVG(hdi) DESC;

SELECT country,
    ROUND(AVG(gnipc), 0) AS avg_gni_per_capita,
    ROUND(AVG(hdi), 3) AS avg_hdi,
    ROUND(AVG(le), 2) AS avg_life_expectancy,
    ROUND(AVG(mys), 2) AS avg_years_schooling,
    count(*) as years_avaliable
    FROM combined_development_data
    where country in
    ('chile', 'georgia', 'belarus', 'barbados',
      'bulgaria', 'serbia', 'costa rica', 'saint vincent and the grenadines')
GROUP BY country
ORDER BY AVG(hdi) DESC;

select country,
min(year) as first_year,
max(year) as last_year,
count(*) as years_avaliable,
round(avg(hdi), 2) as avg_hdi,
round(avg(gnipc),2) as avg_gni
from combined_development_data
where country in('chile', 'georgia', 'belarus', 'barbados',
      'bulgaria', 'serbia', 'costa rica', 'saint vincent and the grenadines')
GROUP BY country
ORDER BY AVG(hdi) DESC;

SELECT country,
	count(*) as years_avaliable,
    ROUND(AVG(gnipc), 0) AS avg_gni,
    ROUND(AVG(hdi), 3) AS avg_hdi,
    ROUND(AVG(le), 2) AS avg_life_expectancy,
    ROUND(AVG(mys), 2) AS avg_years_schooling
    FROM combined_development_data
    where year between 2000 and 2025 and
    country in('chile', 'georgia', 'belarus', 'barbados',
      'bulgaria', 'serbia', 'costa rica', 'saint vincent and the grenadines')
GROUP BY country
ORDER BY AVG(hdi) DESC;

SELECT country,
	round(max(case when year = 2000 then hdi end),3) as hdi_2000,
    round(max(case when year = 2025 then hdi end),3) as hdi_2025,
    round(max(case when year = 2025 then hdi end) - max(case when year = 2000 then hdi end),3) as hdi_improvement
    FROM combined_development_data
    where year between 2000 and 2025 and
    country in('chile', 'georgia', 'belarus', 'barbados',
      'bulgaria', 'serbia', 'costa rica', 'saint vincent and the grenadines')
GROUP BY country
ORDER BY hdi_improvement desc;

WITH country_averages AS (SELECT country,
        AVG(gnipc) AS avg_gni,
        AVG(hdi) AS avg_hdi
    FROM combined_development_data
    WHERE gnipc IS NOT NULL
      AND hdi IS NOT NULL
    GROUP BY country),

ranked_countries as 
(select country, 
round(avg_gni, 0) as avg_gni,
round(avg_hdi,3) as avg_hdi, 

percent_rank() over(order by avg_gni) as gni_rank,
percent_rank() over (order by avg_hdi) as hdi_rank
from country_averages)

SELECT country, avg_gni, avg_hdi,
round(gni_rank,3) as gni_percentile,
round(hdi_rank,3) as hdi_percentile,
round(gni_rank - hdi_rank,3) as rank_gap
from ranked_countries
where ABS(gni_rank - hdi_rank) >= 0.30
ORDER BY rank_gap DESC;

WITH country_averages AS (SELECT country,
        AVG(gnipc) AS avg_gni,
        AVG(hdi) AS avg_hdi
    FROM combined_development_data
    WHERE gnipc IS NOT NULL
      AND hdi IS NOT NULL
    GROUP BY country),

ranked_countries as 
(select country, 
round(avg_gni, 0) as avg_gni,
round(avg_hdi,3) as avg_hdi, 

percent_rank() over(order by avg_gni) as gni_rank,
percent_rank() over (order by avg_hdi) as hdi_rank
from country_averages)

SELECT country, avg_gni, avg_hdi,
round(gni_rank,3) as gni_percentile,
round(hdi_rank,3) as hdi_percentile,
round(gni_rank - hdi_rank,3) as rank_gap,
case when gni_rank - hdi_rank >= 0.20
then 'Higher income than hdi ranking'
else 'Higher hdi than income ranking'
end as development_pattern 
from ranked_countries where ABS(gni_rank - hdi_rank)>= 0.20
ORDER BY rank_gap DESC;

select country,
count(*) as years_avaliable,
min(year) as first_year,
max(year) as last_year,
round(avg(gnipc),0) as avg_gni,
round(avg(hdi),3) as avg_hdi,
round(avg(le),2) as avg_life_expectancy,
round(avg(mys),2) as avg_schooling from combined_development_data
where country in('Equatorial Guinea','Kuwait','Tonga','Cuba')
group by country
order by avg(hdi) desc;

select country,
count(*) as years_avaliable,
min(year) as first_year,
max(year) as last_year,
round(avg(gnipc),0) as avg_gni,
round(avg(hdi),3) as avg_hdi,
round(avg(le),2) as avg_life_expectancy,
round(avg(mys),2) as avg_schooling from combined_development_data
where year between 2000 and 2020 and country in('Equatorial Guinea','Kuwait','Tonga','Cuba')
group by country
order by avg(hdi) desc;

select * from combined_development_data;

with country_averages as
(select country, avg(gnipc) as avg_gni,
avg(hdi) as avg_hdi from combined_development_data
where year between 2000 and 2020 and gnipc is not null
and hdi is not null group by country),
ranked_countries as (select country, 
percent_rank() over(order by avg_gni) as income_rank,
percent_rank() over(order by avg_hdi) as hdi_rank from country_averages)
select country,
round(income_rank * 100,1)  as income_percentile, 
round(hdi_rank * 100,1) as hdi_percentile from ranked_countries 
where country in('Equatorial Guinea','Kuwait','Tonga','Cuba')
order by country;