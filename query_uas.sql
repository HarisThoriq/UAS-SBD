-- Nama: Haris Thoriqul Audah
-- Tanggal Lahir: 30-Mei-2004

-- 1
SELECT country_name, region_id
FROM wf_countries;

-- 2
SELECT department_id, department_name
FROM departments
ORDER BY department_id ASC;

-- 3
SELECT country_name, capitol, area
FROM wf_countries
WHERE region_id = 9
ORDER BY country_name ASC;

-- 4
SELECT country_name
FROM wf_countries
WHERE country_name LIKE 'S%';

-- 5
SELECT c.country_name, c.currency_code, cur.currency_name
FROM wf_countries c
JOIN wf_currencies cur ON c.currency_code = cur.currency_code
WHERE c.country_name LIKE 'S%';

-- 6
SELECT country_name, highest_elevation
FROM wf_countries
WHERE highest_elevation BETWEEN 5000 AND 6000
ORDER BY highest_elevation DESC;

-- 7
SELECT DISTINCT region_id
FROM wf_countries
ORDER BY region_id;

-- 8
SELECT c.region_id, r.region_name, c.country_name, c.capitol, c.date_of_independence
FROM wf_countries c
JOIN wf_world_regions r ON c.region_id = r.region_id
WHERE SUBSTR(c.date_of_independence, -4) IN ('1944', '1945', '1946')
ORDER BY c.region_id ASC, c.country_name ASC;

-- 9
SELECT country_name,
       date_of_independence,
       COUNT(*) OVER() AS total_negara
FROM wf_countries
WHERE date_of_independence IS NOT NULL
  AND (
       (REGEXP_LIKE(date_of_independence, '^\d{1,2}-[A-Za-z]{3}-\d{4}$')
        AND TO_DATE(date_of_independence, 'DD-Mon-YYYY', 'NLS_DATE_LANGUAGE=AMERICAN') < DATE '1945-08-17')
       OR date_of_independence IN ('3 September A.D. 301', '10th century', '660 B.C.', '24 May 1822')
  )
ORDER BY country_name ASC;

-- 10 (Tanggal Lahir: 30-Mei-2004)
SELECT country_name,
       date_of_independence,
       TRUNC(MONTHS_BETWEEN(SYSDATE, TO_DATE(date_of_independence, 'DD-Mon-YYYY', 'NLS_DATE_LANGUAGE=AMERICAN')) / 12) AS umur_negara,
       COUNT(*) OVER() AS total_negara
FROM wf_countries
WHERE REGEXP_LIKE(date_of_independence, '^\d{1,2}-[A-Za-z]{3}-\d{4}$')
  AND EXTRACT(MONTH FROM TO_DATE(date_of_independence, 'DD-Mon-YYYY', 'NLS_DATE_LANGUAGE=AMERICAN')) = 5
  AND (MONTHS_BETWEEN(SYSDATE, TO_DATE(date_of_independence, 'DD-Mon-YYYY', 'NLS_DATE_LANGUAGE=AMERICAN')) / 12) BETWEEN 30 AND 50;

-- 11
SELECT country_name, currency_code
FROM wf_countries
WHERE currency_code = 'EUR'
ORDER BY country_name ASC;

-- 12
SELECT country_name, climate
FROM wf_countries
WHERE UPPER(climate) LIKE '%COLD%'
ORDER BY country_name ASC;

-- 13
SELECT country_name, highest_elevation, highest_elev_name
FROM wf_countries
ORDER BY highest_elevation DESC NULLS LAST
FETCH FIRST 5 ROWS ONLY;

-- 14
SELECT country_name, lowest_elevation, lowest_elev_name
FROM wf_countries
ORDER BY lowest_elevation ASC NULLS LAST
FETCH FIRST 5 ROWS ONLY;

-- 15
SELECT country_name,
       highest_elevation AS elevasi_estonia,
       ROUND((SELECT AVG(highest_elevation) FROM wf_countries), 2) AS rata_rata_dunia,
       ROUND(highest_elevation - (SELECT AVG(highest_elevation) FROM wf_countries), 2) AS selisih_elevasi
FROM wf_countries
WHERE UPPER(country_name) LIKE '%ESTONIA%';

-- 16
SELECT c.country_name, r.region_name
FROM wf_countries c
JOIN wf_world_regions r ON c.region_id = r.region_id
WHERE UPPER(r.region_name) LIKE '%ASIA%'
ORDER BY r.region_name, c.country_name;

-- 17
SELECT c.country_name, r.region_name
FROM wf_countries c
JOIN wf_world_regions r ON c.region_id = r.region_id
WHERE UPPER(r.region_name) LIKE '%EUROPE%'
ORDER BY r.region_name, c.country_name;

-- 18
SELECT 
    COUNT(CASE WHEN UPPER(r.region_name) LIKE '%ASIA%' THEN 1 END) AS total_asia,
    COUNT(CASE WHEN UPPER(r.region_name) LIKE '%EUROPE%' THEN 1 END) AS total_eropa,
    ABS(
        COUNT(CASE WHEN UPPER(r.region_name) LIKE '%ASIA%' THEN 1 END) - 
        COUNT(CASE WHEN UPPER(r.region_name) LIKE '%EUROPE%' THEN 1 END)
    ) AS selisih
FROM wf_countries c
JOIN wf_world_regions r ON c.region_id = r.region_id;
