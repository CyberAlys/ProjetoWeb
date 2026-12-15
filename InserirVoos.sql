-- 0. Helper columns (removed in step 4)
Alter table airlines_flights_data_temp
 add column row_id int not null auto_increment, add unique key (row_id);
Alter table flight add column src_row_id int, add index (src_row_id);

-- 1. Lookup tables
Insert into airline(airline_name)
 select distinct airline from airlines_flights_data_temp;
Insert into class(class_name)
 select distinct `class` from airlines_flights_data_temp;
Insert into city(city_name)
 select source_city from airlines_flights_data_temp
 union
 select destination_city from airlines_flights_data_temp;
Insert into time(time_type_description)
 select departure_time from airlines_flights_data_temp
 union
 select arrival_time from airlines_flights_data_temp;

-- 2. flight (one row per row of the temp table)
Insert into flight(flight_code, number_stops, duration, days_left, price,
 class_id, airline_id, src_row_id)
 select t.flight, t.stops, round(t.duration, 2), t.days_left, t.price,
 c.id_class, a.id_airline, t.row_id
 from airlines_flights_data_temp t
 join class c on c.class_name = t.`class`
 join airline a on a.airline_name = t.airline;

-- 3. flight_details
Insert into flight_details(departure_city_id, arrival_city_id,
 departure_time_id, arrival_time_id, flight_id)
 select cs.id_city, cd.id_city, td.id_time, ta.id_time, f.id_flight
 from airlines_flights_data_temp t
 join flight f on f.src_row_id = t.row_id
 join city cs on cs.city_name = t.source_city
 join city cd on cd.city_name = t.destination_city
 join time td on td.time_type_description = t.departure_time
 join time ta on ta.time_type_description = t.arrival_time;

-- 4. Cleanup
Alter table flight drop column src_row_id;
Alter table airlines_flights_data_temp drop column row_id;

-- 5. Check: the three numbers must be equal
Select (select count(*) from airlines_flights_data_temp) as temp_rows,
 (select count(*) from flight) as flights,
 (select count(*) from flight_details) as details;

 Drop table airlines_flights_data_temp; 