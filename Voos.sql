Create Database Voos;
use Voos;

Create table airline(id_airline int auto_increment Primary key,
airline_name varchar(30) unique);
Create table class(id_class int auto_increment Primary key,
class_name varchar(20) unique);
Create table city(id_city int auto_increment Primary key,
city_name varchar(30) unique);
Create table time(id_time int auto_increment Primary key,
time_type_description varchar(20) unique);
 
Create table flight(id_flight int auto_increment Primary key, flight_code varchar(15),
 number_stops varchar(15), duration decimal(4,2), days_left tinyint, price int,
 class_id int, airline_id int,
 CONSTRAINT fk_flight_class foreign key (class_id) references class(id_class),
 CONSTRAINT fk_flight_airline foreign key (airline_id) references airline(id_airline));
 
Create table flight_details(id_flight_city int auto_increment Primary key,
 departure_city_id int, arrival_city_id int, departure_time_id int, arrival_time_id int,
 flight_id int unique,
 CONSTRAINT fk_details_departure_city foreign key (departure_city_id) references city(id_city),
 CONSTRAINT fk_details_arrival_city foreign key (arrival_city_id) references city(id_city),
 CONSTRAINT fk_details_departure_time foreign key (departure_time_id) references time(id_time),
 CONSTRAINT fk_details_arrival_time foreign key (arrival_time_id) references time(id_time),
 CONSTRAINT fk_details_flight foreign key (flight_id) references flight(id_flight),
 CONSTRAINT chk_different_cities CHECK (departure_city_id <> arrival_city_id));

-- Importa o csv para uma tabela chamada airlines_flights_data_temp antes de executar a proxima parte do código


