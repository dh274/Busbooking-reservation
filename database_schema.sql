-- Bus Reservation System Database Schema
CREATE DATABASE IF NOT EXISTS bus_reservation;
USE bus_reservation;

-- Bus table
CREATE TABLE IF NOT EXISTS buses (
    bus_id INT PRIMARY KEY AUTO_INCREMENT,
    bus_number VARCHAR(20) NOT NULL UNIQUE,
    bus_name VARCHAR(100) NOT NULL,
    total_seats INT NOT NULL,
    bus_type VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Routes table
CREATE TABLE IF NOT EXISTS routes (
    route_id INT PRIMARY KEY AUTO_INCREMENT,
    source VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    departure_time TIME NOT NULL,
    arrival_time TIME NOT NULL,
    fare DECIMAL(10,2) NOT NULL,
    bus_id INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (bus_id) REFERENCES buses(bus_id)
);

-- Bookings table
CREATE TABLE IF NOT EXISTS bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_name VARCHAR(100) NOT NULL,
    passenger_email VARCHAR(100) NOT NULL,
    passenger_phone VARCHAR(20) NOT NULL,
    route_id INT NOT NULL,
    travel_date DATE NOT NULL,
    number_of_seats INT NOT NULL,
    total_fare DECIMAL(10,2) NOT NULL,
    booking_status VARCHAR(20) DEFAULT 'CONFIRMED',
    seat_numbers VARCHAR(200),
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (route_id) REFERENCES routes(route_id)
);

-- Insert sample data
INSERT INTO buses (bus_number, bus_name, total_seats, bus_type) VALUES
('B001', 'Express Deluxe', 50, 'AC'),
('B002', 'City Connect', 40, 'Non-AC'),
('B003', 'Luxury Coach', 35, 'AC'),
('B004', 'Metro Bus', 45, 'Non-AC'),
('B005', 'Premium Express', 30, 'AC');

INSERT INTO routes (source, destination, departure_time, arrival_time, fare, bus_id) VALUES
('New York', 'Boston', '08:00:00', '12:00:00', 45.00, 1),
('New York', 'Philadelphia', '09:30:00', '11:30:00', 25.00, 2),
('Boston', 'New York', '14:00:00', '18:00:00', 45.00, 1),
('Philadelphia', 'New York', '16:00:00', '18:00:00', 25.00, 2),
('New York', 'Washington DC', '10:00:00', '15:00:00', 65.00, 3),
('Washington DC', 'New York', '11:00:00', '16:00:00', 65.00, 3),
('Boston', 'Philadelphia', '07:00:00', '13:00:00', 55.00, 4),
('Philadelphia', 'Boston', '15:00:00', '21:00:00', 55.00, 4);

