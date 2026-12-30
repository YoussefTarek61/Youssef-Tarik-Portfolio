
Create Database Project1
Go

USE [Project1];
GO

WITH hotels AS
(
    SELECT hotel, is_canceled, lead_time, arrival_date_year, arrival_date_month,
        arrival_date_week_number, arrival_date_day_of_month, stays_in_weekend_nights,
        stays_in_week_nights, adults, children, babies, meal, country, market_segment,
        distribution_channel, is_repeated_guest, previous_cancellations,
        previous_bookings_not_canceled, reserved_room_type, assigned_room_type,
        booking_changes, deposit_type, TRY_CAST(agent AS FLOAT) AS agent, company,
        days_in_waiting_list, customer_type, adr, required_car_parking_spaces,
        total_of_special_requests, reservation_status, reservation_status_date
    FROM dbo.['2018$']

    UNION ALL

    SELECT hotel, is_canceled, lead_time, arrival_date_year, arrival_date_month,
        arrival_date_week_number, arrival_date_day_of_month, stays_in_weekend_nights,
        stays_in_week_nights, adults, children, babies, meal, country, market_segment,
        distribution_channel, is_repeated_guest, previous_cancellations,
        previous_bookings_not_canceled, reserved_room_type, assigned_room_type,
        booking_changes, deposit_type, TRY_CAST(agent AS FLOAT) AS agent, company,
        days_in_waiting_list, customer_type, adr, required_car_parking_spaces,
        total_of_special_requests, reservation_status, reservation_status_date
    FROM dbo.['2019$']

    UNION ALL

    SELECT hotel, is_canceled, lead_time, arrival_date_year, arrival_date_month,
        arrival_date_week_number, arrival_date_day_of_month, stays_in_weekend_nights,
        stays_in_week_nights, adults, children, babies, meal, country, market_segment,
        distribution_channel, is_repeated_guest, previous_cancellations,
        previous_bookings_not_canceled, reserved_room_type, assigned_room_type,
        booking_changes, deposit_type, TRY_CAST(agent AS FLOAT) AS agent, company,
        days_in_waiting_list, customer_type, adr, required_car_parking_spaces,
        total_of_special_requests, reservation_status, reservation_status_date
    FROM dbo.['2020$']
)
SELECT
    arrival_date_year,
    hotel,
    SUM(CAST(
        (stays_in_week_nights + stays_in_weekend_nights) * adr
        AS DECIMAL(35,2)
    )) AS Revenue_EGP
FROM hotels
LEFT JOIN dbo.meal_cost$
    ON hotels.meal = dbo.meal_cost$.meal
LEFT JOIN dbo.market_segment$
    ON hotels.market_segment = dbo.market_segment$.market_segment
WHERE hotel <> 'hotel'
And is_canceled = 0
GROUP BY arrival_date_year, hotel
ORDER BY arrival_date_year, hotel;






