SELECT COUNT(*) AS drug_related_stops
FROM traffic_stops
WHERE drugs_related_stop = 1;

SELECT violation, COUNT(*) AS search_count
FROM traffic_stops
WHERE search_conducted = 1
GROUP BY violation
ORDER BY search_count DESC;

SELECT
  CASE
    WHEN driver_age < 25 THEN 'Under 25'
    WHEN driver_age BETWEEN 25 AND 40 THEN '25-40'
    ELSE 'Above 40'
  END AS age_group,
  AVG(is_arrested) * 100 AS arrest_rate
FROM traffic_stops
GROUP BY age_group;

SELECT country_name, driver_gender, COUNT(*) AS total_stops
FROM traffic_stops
GROUP BY country_name, driver_gender;

SELECT driver_race, driver_gender,
       AVG(search_conducted) * 100 AS search_rate
FROM traffic_stops
GROUP BY driver_race, driver_gender
ORDER BY search_rate DESC;

SELECT strftime('%H', stop_time) AS hour,
       COUNT(*) AS total_stops
FROM traffic_stops
GROUP BY hour
ORDER BY total_stops DESC;

SELECT violation, COUNT(*) AS total_stops
FROM traffic_stops
GROUP BY violation;

SELECT
  CASE
    WHEN CAST(strftime('%H', stop_time) AS INTEGER) BETWEEN 20 AND 23
      OR CAST(strftime('%H', stop_time) AS INTEGER) BETWEEN 0 AND 5
    THEN 'Night'
    ELSE 'Day'
  END AS time_period,
  AVG(is_arrested) * 100 AS arrest_rate
FROM traffic_stops
GROUP BY time_period;

SELECT violation, AVG(is_arrested) * 100 AS arrest_rate
FROM traffic_stops
GROUP BY violation
ORDER BY arrest_rate DESC;

SELECT violation, COUNT(*) AS total
FROM traffic_stops
WHERE driver_age < 25
GROUP BY violation
ORDER BY total DESC;

SELECT violation
FROM traffic_stops
GROUP BY violation
HAVING AVG(search_conducted) < 0.05
   AND AVG(is_arrested) < 0.05;

SELECT country_name, COUNT(*) AS drug_stops
FROM traffic_stops
WHERE drugs_related_stop = 1
GROUP BY country_name
ORDER BY drug_stops DESC;

SELECT country_name, violation,
       AVG(is_arrested) * 100 AS arrest_rate
FROM traffic_stops
GROUP BY country_name, violation;

SELECT country_name, COUNT(*) AS searches
FROM traffic_stops
WHERE search_conducted = 1
GROUP BY country_name
ORDER BY searches DESC;

SELECT
  strftime('%Y', stop_date) AS year,
  country_name,
  COUNT(*) AS total_stops,
  SUM(is_arrested) AS total_arrests
FROM traffic_stops
GROUP BY year, country_name;

SELECT driver_race, violation, COUNT(*) AS total
FROM traffic_stops
WHERE driver_age < (
  SELECT AVG(driver_age) FROM traffic_stops
)
GROUP BY driver_race, violation;

SELECT
  strftime('%Y', stop_date) AS year,
  strftime('%m', stop_date) AS month,
  strftime('%H', stop_time) AS hour,
  COUNT(*) AS total_stops
FROM traffic_stops
GROUP BY year, month, hour;

SELECT violation,
       AVG(search_conducted) * 100 AS search_rate,
       AVG(is_arrested) * 100 AS arrest_rate,
       RANK() OVER (ORDER BY AVG(is_arrested) DESC) AS rank
FROM traffic_stops
GROUP BY violation;

SELECT country_name,
       AVG(driver_age) AS avg_age,
       driver_gender,
       driver_race,
       COUNT(*) AS total_stops
FROM traffic_stops
GROUP BY country_name, driver_gender, driver_race;

SELECT violation, AVG(is_arrested) * 100 AS arrest_rate
FROM traffic_stops
GROUP BY violation
ORDER BY arrest_rate DESC
LIMIT 5;
