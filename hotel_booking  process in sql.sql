------                                                                 IMPORT DATA

CREATE TABLE raw_hotel_data (
    hotel VARCHAR(255),
    is_canceled INT,
    lead_time INT,
    arrival_date_year INT,
    arrival_date_month VARCHAR(255),
    arrival_date_week_number INT,
    arrival_date_day_of_month INT,
    stays_in_weekend_nights INT,
    stays_in_week_nights INT,
    adults INT,
    children NUMERIC, 
    babies INT,
    meal VARCHAR(255),
    country VARCHAR(255),
    market_segment VARCHAR(255),
    distribution_channel VARCHAR(255),
    is_repeated_guest INT,
    previous_cancellations INT,
    previous_bookings_not_canceled INT,
    reserved_room_type VARCHAR(255),
    assigned_room_type VARCHAR(255),
    booking_changes INT,
    deposit_type VARCHAR(255),
    agent VARCHAR(255),
    company VARCHAR(255),
    days_in_waiting_list INT,
    customer_type VARCHAR(255),
    adr NUMERIC,
    required_car_parking_spaces INT,
    total_of_special_requests INT,
    reservation_status VARCHAR(255),
    reservation_status_date DATE,
    total_guests NUMERIC,
    total_nights NUMERIC,
    total_price NUMERIC,
    extra_column_36 VARCHAR(255) 
);

COPY raw_hotel_data FROM 'C:\Users\QC#\cleaned_hotel_booking_data_2.csv'
Delimiter ','
CSV HEADER;

---                   Observations
1  ---HIGEST REVENUE AND BOOKING:
select hotel,sum(total_price) as Revenue
From raw_hotel_data
group by hotel
order by Revenue DESC;

SELECT hotel ,count(*) as Total_booking
from raw_hotel_data
group by hotel 
order by Total_booking desc;
2   ---- CANCEL RATE vs CHANNELS:
SELECT 
      hotel , ROUND (avg(is_canceled) *100,2) as cancel_rate from raw_hotel_data
	  group by hotel
	  order by cancel_rate desc;
	  
select distribution_channel, hotel,
ROUND (avg(is_canceled) *100,2) as cancel_rate from raw_hotel_data
	  group by hotel, distribution_channel
	  order by cancel_rate desc;
3  -- avg LEAD TIME OF CANCELED
SELECT Round(AVG(lead_time),4) as Average_lead_time, hotel, is_canceled from raw_hotel_data
GROUP by hotel, is_canceled
order by Average_lead_time desc;

4--Most popular meal based on number of booking and calculate the avg prioce for each meal 
select meal, round(count(*),3) as number_of_booking ,ROUND(avg(adr),3)AS avg_price 
from raw_hotel_data 
group by meal
order by number_of_booking desc;

5--Avg no of total_guest per booking for each hotel type and which hotel atteract more families/Group;
SELECT hotel, Round(AVG(total_guests),2) as AVG_Total_Guests, Round(Max(total_guests),2) AS Max_Total_Guests 
FROM raw_hotel_data 
group by hotel
order by AVG_Total_Guests desc;

6--identify higest top 5 countries that generate higest total revenue for the hotel
SELECT country,hotel, Round(sum(total_price),2) AS total_Revenue
 FROM raw_hotel_data
 GROUP BY country, hotel
 ORDER BY total_Revenue DESC LIMIT 5;

 7--Which market segment has higest average room price
 SELECT market_segment,
 Round(avg(adr),2) AS average_price 
 From raw_hotel_data
 Group by market_segment
 ORDER by average_price DESC;

8--Calculate the total number of booking and cncellation for each hotal
SELECT hotel, count(*) As total_bookings,
                                     Sum(is_canceled)
									 AS total_cancel
									 FROM raw_hotel_data
									 Group by hotel;

10--Total_reveue of hotels for each month(monthly Trends)

SELECT 
    arrival_date_year,
    arrival_date_month,
    hotel,
    ROUND(SUM(total_price), 2) AS monthly_revenue
FROM raw_hotel_data
GROUP BY arrival_date_year, arrival_date_month, hotel
ORDER BY arrival_date_year, 
         CASE 
            WHEN arrival_date_month = 'January' THEN 1
            WHEN arrival_date_month = 'February' THEN 2
            WHEN arrival_date_month = 'March' THEN 3
            WHEN arrival_date_month = 'April' THEN 4
            WHEN arrival_date_month = 'May' THEN 5
            WHEN arrival_date_month = 'June' THEN 6
            WHEN arrival_date_month = 'July' THEN 7
            WHEN arrival_date_month = 'August' THEN 8
            WHEN arrival_date_month = 'September' THEN 9
            WHEN arrival_date_month = 'October' THEN 10
            WHEN arrival_date_month = 'November' THEN 11
            WHEN arrival_date_month = 'December' THEN 12
         END;


--Loyal Customer

SELECT 
is_repeated_guest, hotel,
Count(*) as total_booking
FROM Raw_hotel_data
GROUP by is_repeated_guest, hotel
Order by is_repeated_guest, hotel;



-----------------------FINAL_COL_FOR_PB
SELECT 
    hotel,
    is_canceled,
    lead_time,
    arrival_date_year,
    arrival_date_month,
    arrival_date_day_of_month,
    stays_in_weekend_nights,
    stays_in_week_nights,
    adults,
    children,
    babies,
    meal,
    country,
    market_segment,
    is_repeated_guest,
    total_of_special_requests,
    reservation_status,
    total_price, total_nights
	from raw_hotel_data;
