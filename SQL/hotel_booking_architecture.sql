USE HotelBookingDB
CREATE TABLE hotel.hotel_booking(
    Booking_ID NVARCHAR(20),
    no_of_adults INT,
    no_of_children INT,
    no_of_weekend_nights INT,
    no_of_week_nights INT,
    type_of_meal_plan NVARCHAR(50),
    required_car_parking_space INT,
    room_type_reserved NVARCHAR(50),
    lead_time INT,
    arrival_year INT,
    arrival_month INT,
    arrival_date INT,
    market_segment_type NVARCHAR(50),
    repeated_guest INT,
    no_of_previous_cancellations INT,
    no_of_previous_bookings_not_canceled INT,
    avg_price_per_room DECIMAL(10,2),
    no_of_special_requests INT,
    booking_status NVARCHAR(30)
);

BULK INSERT hotel.hotel_booking
FROM 'D:\Aayan\Data Analyst\PROJECTS\Hotel Reservation\DOCS\Hotel Reservations.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK,
    CODEPAGE = '65001'
);