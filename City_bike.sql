--Example 1: Use a subquery in a SELECT statement

SELECT
	station_id,
	num_bikes_available,
	(SELECT
		AVG(num_bikes_available)
	FROM bigquery-public-data.new_york.citibike_stations) AS avg_num_bikes_available
FROM bigquery-public-data.new_york.citibike_stations;



	SELECT
		AVG(num_bikes_available)
	FROM bigquery-public-data.new_york.citibike_stations AS avg_num_bikes_available


---Example 2: Use a subquery in a FROM statement

--So the reason you can put a query under FROM is because SQL allows you to use subqueries as “virtual tables.” They behave just like real tables once you give them an alias.
--This means:
---You are creating a temporary table on the fly using the results of that inner query.
-- You give it a name (AS station_num_trips) so the outer query can use it just like a normal table.






SELECT 
	station_id,
	name,
	number_of_rides AS number_of_rides_starting_at_station
FROM
	(
		SELECT
			CAST(start_station_id AS STRING) AS start_station_id_str, #**
			COUNT(*) AS number_of_rides
		FROM 
      		bigquery-public-data.new_york.citibike_trips
		GROUP BY 
			CAST(start_station_id AS STRING) #**
	)
	AS station_num_trips
	INNER JOIN 
		bigquery-public-data.new_york.citibike_stations 
	ON 
		station_id = start_station_id_str #**
	ORDER BY 
		number_of_rides DESC;



--Example 3: Use a subquery in a WHERE statement

--- Inner query: Collects all station IDs where subscribers started trips.
-- Outer query: From the stations table, show only those stations (ID + name) that appear in the inner query list.
-- Together: The query finds all stations that subscribers have actually used to start rides, and shows their IDs and names.


SELECT
	station_id,
	name
FROM
	bigquery-public-data.new_york.citibike_stations
WHERE
	station_id IN
	(
		SELECT
			CAST(start_station_id AS STRING) AS start_station_id_str #**
		FROM
	    	bigquery-public-data.new_york.citibike_trips
	  	WHERE
			usertype = 'Subscriber'
  	);
		SELECT
			CAST(start_station_id AS STRING) AS start_station_id_str, #**
			COUNT(*) AS number_of_rides
		FROM 
      		bigquery-public-data.new_york.citibike_trips
		GROUP BY 
			CAST(start_station_id AS STRING)
