CREATE DATABASE cyclistic_analysis;
USE cyclistic_analysis;
Create Table trips_raw(
ride_id Varchar(50),
rideable_type	VARCHAR(30),
started_at	DATETIME(3),
ended_at	DATETIME(3),
start_station_name	VARCHAR(255),
start_station_id	VARCHAR(100),
end_station_name	VARCHAR(255),
end_station_id	VARCHAR(100),
start_lat	DECIMAL(18,15),
start_lng	DECIMAL(18,15),
end_lat	DECIMAL(18,15),
end_lng	DECIMAL(18,15),
member_casual	VARCHAR(10)
);
SHOW GLOBAL VARIABLES LIKE 'local_infile';
SHOW SESSION VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE 'D:/Cyclistic_Data_Analysis/01_Raw_Data/CSV_Files/202609-divvy-tripdata.csv'
INTO TABLE cyclistic_analysis.trips_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    ride_id,
    rideable_type,
    started_at,
    ended_at,
    start_station_name,
    start_station_id,
    end_station_name,
    end_station_id,
    @start_lat,
    @start_lng,
    @end_lat,
    @end_lng,
    member_casual
)
SET
    start_lat = NULLIF(@start_lat, ''),
    start_lng = NULLIF(@start_lng, ''),
    end_lat = NULLIF(@end_lat, ''),
    end_lng = NULLIF(@end_lng, '');

SELECT Count(*) ride_id,
count(distinct ride_id)
From cyclistic_analysis.trips_raw;
SHOW INDEX FROM cyclistic_analysis.trips_raw;
CREATE INDEX idx_ride_id
ON cyclistic_analysis.trips_raw (ride_id);

SELECT ride_id, 
COUNT(*) AS ride_count
FROM cyclistic_analysis.trips_raw
group by(ride_id)
having count(*)>1;
SHOW FULL PROCESSLIST;
KILL QUERY 45;
KILL CONNECTION 45;
SELECT * 
FROM cyclistic_analysis.trips_raw
WHERE ride_id IN(
'03C5375398BE0649',	
'0612B2A21BA5E988'	,
'10117825A92C182D'	,
'15521787039F37E5'	,
'1DB04E901469FB2F'	,
'2034B29BDC8E2559'	,
'2038F30519CBC7E5'	,
'3767A2E3310A5B0B'	,
'3D8B4B1B10438A9F'	,
'41E2750A57535CF7'	,
'437C637BFCE893DE'	,
'47B00C2CFA51BED8'	,
'4B93DFFDA6B08DE5'	,
'4EBCC6DF233878B6'	,
'5232F2CB3D297D55'	,
'5C56F4FB55D5B5F5'	,
'67C08EEA3F45893E'	,
'69451215A387162E'	,
'76D09A47149E1197'	,
'78D590AAA74CAE97'	,
'796A83D45529C7D8'	,
'82EDB771CE5282E8'	,
'96EC33CC33D9FB6D'	,
'AE8BAD810DCE9D27'	,
'B046AA82A096C6FA'	,
'BD39C82BE83AED87'	,
'C71ACD907F4C4B61'	,
'C85BE84CF8D18F6D'	,
'C9050956F58561AD'	,
'D28B306F00821227'	,
'D45C58C1A07DDA84'	,
'D582320F33836B82'	,
'E87E123751FA42E1'	,
'E923A7ACDD4A9293',
'EAB7C279D822C763')
order by ride_id;
CREATE TABLE trips_clean
LIKE trips_raw;
SELECT member_casual, COUNT(*)
FROM cyclistic_analysis.trips_raw
GROUP BY member_casual;

SELECT member_casual,rideable_type, COUNT(*)
FROM cyclistic_analysis.trips_raw
GROUP BY member_casual,rideable_type;

select member_casual,
count(*) AS total_rides,
avg(
case
when started_at IS NOT NULL and ended_at IS NOT NULL and ended_at >= started_at
then timestampdiff(second,started_at,ended_at)
else NULL
end
)
as avg_ride_time,
min(
case
when started_at IS NOT NULL and ended_at IS NOT NULL and ended_at >= started_at
then timestampdiff(second,started_at,ended_at)
else NULL
end
)
as min_ride_time,
max(
case
when started_at IS NOT NULL and ended_at IS NOT NULL and ended_at >= started_at
then timestampdiff(second,started_at,ended_at)
else NULL
end
)
as max_ride_time,
SUM(
case 
when started_at IS NULL or ended_at is null then 1
else 0
end
)as missing_timestamp_rides,
sum(
case 
when ended_at < started_at then 1
else 0
end 
)as negative_duration_rides,
sum(
case 
when started_at = ended_at then 1
else 0 
end
)as zero_duration
from trips_raw
group by member_casual;

SELECT
    member_casual,
    dayofweek(started_at),
    COUNT(*) AS total_rides,
   avg(
case
when started_at IS NOT NULL and ended_at IS NOT NULL and ended_at >= started_at
then timestampdiff(second,started_at,ended_at)
else NULL
end
)
as avg_ride_time
FROM trips_raw
GROUP BY member_casual, dayofweek(started_at);

SELECT
    member_casual,
    YEAR(started_at),
    MONTH(started_at),
   COUNT(*) AS total_rides,
   avg(
case
when started_at IS NOT NULL and ended_at IS NOT NULL and ended_at >= started_at
then timestampdiff(second,started_at,ended_at)
else NULL
end) as avg_ride
FROM trips_raw
GROUP BY
    member_casual,
    YEAR(started_at),
    MONTH(started_at);
    
SELECT
    member_casual,
    rideable_type,
    YEAR(started_at),
    MONTH(started_at),
   COUNT(*) AS total_rides,
   avg(
case
when started_at IS NOT NULL and ended_at IS NOT NULL and ended_at >= started_at
then timestampdiff(second,started_at,ended_at)
else NULL
end) as avg_ride
FROM trips_raw
GROUP BY
    member_casual,
    rideable_type,
    YEAR(started_at),
    MONTH(started_at);
    
SELECT
    member_casual,
    rideable_type,
   COUNT(*) AS total_rides,
   avg(
case
when started_at IS NOT NULL and ended_at IS NOT NULL and ended_at >= started_at
then timestampdiff(second,started_at,ended_at)
else NULL
end) as avg_ride
FROM trips_raw
GROUP BY
    member_casual,
    rideable_type;
    
SElect	member_casual,
hour(started_at),
COUNT(*) as total_rides
FROM trips_raw
group by member_casual,
hour(started_at);

SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN start_station_name IS NULL OR TRIM(start_station_name) = '' THEN 1 ELSE 0 END) AS missing_start_station_names,
    SUM(CASE WHEN start_station_id IS NULL OR TRIM(start_station_id) = '' THEN 1 ELSE 0 END) AS missing_start_station_ids,
    SUM(CASE WHEN end_station_name IS NULL OR TRIM(end_station_name) = '' THEN 1 ELSE 0 END) AS missing_end_station_names,
    SUM(CASE WHEN end_station_id IS NULL OR TRIM(end_station_id) = '' THEN 1 ELSE 0 END) AS missing_end_station_ids
FROM cyclistic_analysis.trips_raw;

SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN start_lat IS NULL OR TRIM(start_lat) = '' THEN 1 ELSE 0 END) AS missing_start_lat,
    SUM(CASE WHEN start_lng IS NULL OR TRIM(start_lng) = '' THEN 1 ELSE 0 END) AS missing_start_lng,
    SUM(CASE WHEN end_lat IS NULL OR TRIM(end_lat) = '' THEN 1 ELSE 0 END) AS missing_end_lat,
    SUM(CASE WHEN end_lng IS NULL OR TRIM(end_lng) = '' THEN 1 ELSE 0 END) AS missing_end_lng,
    SUM(CASE WHEN end_lat IS NULL AND end_lng IS NULL THEN 1 ELSE 0 END) as both_end_cor
FROM cyclistic_analysis.trips_raw;

SELECT 
    COUNT(*) AS total_records,
    SUM(CASE
        WHEN
            TIMESTAMPDIFF(SECOND,
                started_at,
                ended_at) > 86400
        THEN
            1
        ELSE 0
    END) AS ride_over_24_hours
FROM
    cyclistic_analysis.trips_raw;
    
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN started_at IS NULL OR TRIM(started_at) = '' THEN 1 ELSE 0 END) AS missing_start_time,
    SUM(CASE WHEN ended_at IS NULL OR TRIM(ended_at) = '' THEN 1 ELSE 0 END) AS missing_end_time,
    SUM(CASE WHEN started_at IS NULL AND ended_at IS NULL THEN 1 ELSE 0 END) as missing_both
FROM cyclistic_analysis.trips_raw;

SELECT
    COUNT(*) AS records_inside_period,
    SUM(
        CASE
            WHEN started_at < '2025-10-01'
              OR started_at >= '2026-10-01'
            THEN 1
            ELSE 0
        END
    ) AS records_outside_period
FROM cyclistic_analysis.trips_raw
WHERE started_at IS NOT NULL;

SELECT
    start_station_name,
    COUNT(*) AS total_rides
FROM trips_raw
WHERE started_at >= '2025-10-01'
  AND started_at < '2026-10-01'
  AND start_station_name IS NOT NULL
  AND TRIM(start_station_name) <> ''
GROUP BY start_station_name
ORDER BY total_rides DESC
LIMIT 10;
   
SELECT
    end_station_name,
    COUNT(*) AS total_rides
FROM trips_raw
WHERE started_at >= '2025-10-01'
  AND started_at < '2026-10-01'
  AND end_station_name IS NOT NULL
  AND TRIM(end_station_name) <> ''
GROUP BY end_station_name
ORDER BY total_rides DESC
LIMIT 10;
  
  
SELECT
    start_station_name,
    member_casual,
    COUNT(*) AS total_rides
FROM cyclistic_analysis.trips_raw
WHERE started_at >= '2025-10-01'
  AND started_at < '2026-10-01'
  AND start_station_name IN (
      'Navy Pier',
      'DuSable Lake Shore Dr & Monroe St',
      'Michigan Ave & Oak St',
      'DuSable Lake Shore Dr & North Blvd',
      'State St & Chicago Ave',
      'Canal St & Madison St',
      'Wells St & Concord Ln',
      'Wells St & Elm St',
      'Theater on the Lake',
      'Wells St & Hubbard St'
  )
GROUP BY
    start_station_name,
    member_casual
ORDER BY
    start_station_name,
    member_casual;
    
SELECT
    end_station_name,
    member_casual,
    COUNT(*) AS ride_count
FROM cyclistic_analysis.trips_raw
WHERE started_at >= '2025-10-01'
  AND started_at < '2026-10-01'
  AND end_station_name IS NOT NULL
  AND TRIM(end_station_name) <> ''
  AND end_station_name IN (
      'Navy Pier',
      'DuSable Lake Shore Dr & Monroe St',
      'Michigan Ave & Oak St',
      'DuSable Lake Shore Dr & North Blvd',
      'State St & Chicago Ave',
      'Canal St & Madison St',
      'Wells St & Concord Ln',
      'Wells St & Elm St',
      'Theater on the Lake',
      'Millennium Park'
  )
GROUP BY
    end_station_name,
    member_casual
ORDER BY
    end_station_name,
    ride_count DESC;

SELECT member_casual,
 CASE 
  WHEN dayofweek(started_at) in (1,7) then 'WEEKEND'
  ELSE 'WEEKDAY'
  END as day_type,
  COUNT(*) AS total_ride 
  FROM trips_raw
  where started_at >= '2025-10-01'
AND started_at < '2026-10-01'
group by member_casual, day_type
order by member_casual, day_type;