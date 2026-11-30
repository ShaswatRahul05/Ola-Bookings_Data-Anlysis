Create database Ola;
Use Ola;


#1. Retrieve all the successive bookings:
Create view Successful_Bookings As
SELECT * FROM Bookings
WHERE Booking_status = 'Success';




#2. Find the average ride distance for each vehicle type:
Create View ride_distance_for_each_vehicle As
SELECT Vehicle_Type, AVG(Ride_Distance)
as avg_distance FROM bookings
GROUP BY Vehicle_Type;

Select * from ride_distance_for_each_vehicle;




#3. Get the total number of canclled rides by customers:
Create View canceled_rides_by_customers As
SELECT COUNT(*) FROM bookings
WHERE Booking_status = 'Canceled by Customer';

Select * from canceled_rides_by_customers;





#4. List the top 5 customers who booked the highest number of rides:
Create View Top_5_customers As
SELECT Customer_ID, COUNT(Booking_ID) AS total_rides
FROM bookings
GROUP BY Customer_ID
ORDER BY total_rides DESC LIMIT 5;

Select * from Top_5_customers;





#5. Get the number of rides canceled by drivers due to personal and car-related issues:
Create view Rides_by_Drivers_P_C_Issues As
SELECT COUNT(*) FROM bookings
WHERE Canceled_Rides_by_Driver = 'Personal $ Car related issue';

Select * from Rides_by_Drivers_P_C_Issues;





#6. Find the minimum and maximum driver rating for Prime Sedan bookings:
Create View Max_Min_Driver_Rating As
SELECT MAX(Driver_Ratings)as max_rating,
MIN(Driver_Ratings) as min_rating
From bookings WHERE Vehicle_Type = 'Prime Sedan';

Select * from Max_Min_Driver_Rating;





#7. Retrieve all rides where payment was made using UPI:
Create view UPI_payment As
SELECT COUNT(*) As UPI_Payments FROM bookings
WHERE payment_Method = 'UPI' ;




#8. Find the average customer rating per vehicle type:
create view AVG_Cust_Rating As
SELECT Vehicle_Type, AVG(Customer_Rating) As avg_customer_rating
FROM bookings
GROUP BY Vehicle_Type;







#9. Calculate the total booking value of redes completed succesfully:
Create View total_successful_Ride_value As
SELECT SUM(Booking_Value)as total_successful_Ride_value
FROM bookings
WHERE Booking_Status = 'Success';





#10. List all incomplete rides along with the reason:
Create View Incomplete_Rides_Reason As
SELECT Booking_ID, Incomplete_Rides_Reason
FROM bookings
WHERE Incomplete_Rides = 'YES';

























#1. Retrieve all the successive bookings:
select * from Successful_Bookings;

#2. Find the average ride distance for each vehicle type:
select * from  ride_distance_for_each_vehicle;

#3. Get the total number of canclled rides by customers:
select * from canceled_rides_by_customers;

#4. List the top 5 customers who booked the highest number of rides:
select * from Top_5_customers;

#5. Get the number of rides canceled by drivers due to personal and car-related issues:
select * from Rides_by_Drivers_P_C_Issues;

#6. Find the minimum and maximum driver rating for Prime Sedan bookings:
select * from  Max_Min_Driver_Rating 

#7. Retrieve all rides where payment was made using UPI:
Select * from UPI_payment; 

#8. Find the average customer rating per vehicle type:
select * from AVG_Cust_Rating;

#9. Calculate the total booking value of redes completed succesfully:
select * from total_successful_Ride_value ;

#9. Calculate the total booking value of redes completed succesfully:
select * from Incomplete_Rides_Reason;