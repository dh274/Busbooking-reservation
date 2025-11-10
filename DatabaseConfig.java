package com.busticket.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;

public class DatabaseConfig {
    private static final String URL = "jdbc:h2:mem:bus_reservation;DB_CLOSE_DELAY=-1;MODE=MySQL";
    private static final String USERNAME = "sa";
    private static final String PASSWORD = "";
    private static boolean initialized = false;
    
    static {
        try {
            Class.forName("org.h2.Driver");
            initializeDatabase();
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("H2 JDBC Driver not found", e);
        } catch (SQLException e) {
            throw new RuntimeException("Failed to initialize database", e);
        }
    }
    
    private static void initializeDatabase() throws SQLException {
        if (initialized) return;
        
        try (Connection conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
             Statement stmt = conn.createStatement()) {
            
            // Create tables
            stmt.execute("CREATE TABLE IF NOT EXISTS buses (" +
                "bus_id INT PRIMARY KEY AUTO_INCREMENT, " +
                "bus_number VARCHAR(20) NOT NULL UNIQUE, " +
                "bus_name VARCHAR(100) NOT NULL, " +
                "total_seats INT NOT NULL, " +
                "bus_type VARCHAR(50) NOT NULL, " +
                "is_active BOOLEAN DEFAULT TRUE, " +
                "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)");
            
            stmt.execute("CREATE TABLE IF NOT EXISTS routes (" +
                "route_id INT PRIMARY KEY AUTO_INCREMENT, " +
                "source VARCHAR(100) NOT NULL, " +
                "destination VARCHAR(100) NOT NULL, " +
                "departure_time TIME NOT NULL, " +
                "arrival_time TIME NOT NULL, " +
                "fare DECIMAL(10,2) NOT NULL, " +
                "bus_id INT NOT NULL, " +
                "is_active BOOLEAN DEFAULT TRUE, " +
                "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, " +
                "FOREIGN KEY (bus_id) REFERENCES buses(bus_id))");
            
            stmt.execute("CREATE TABLE IF NOT EXISTS bookings (" +
                "booking_id INT PRIMARY KEY AUTO_INCREMENT, " +
                "passenger_name VARCHAR(100) NOT NULL, " +
                "passenger_email VARCHAR(100) NOT NULL, " +
                "passenger_phone VARCHAR(20) NOT NULL, " +
                "route_id INT NOT NULL, " +
                "travel_date DATE NOT NULL, " +
                "number_of_seats INT NOT NULL, " +
                "total_fare DECIMAL(10,2) NOT NULL, " +
                "booking_status VARCHAR(20) DEFAULT 'CONFIRMED', " +
                "seat_numbers VARCHAR(200), " +
                "booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, " +
                "FOREIGN KEY (route_id) REFERENCES routes(route_id))");
            
            // Check if data exists
            try (var rs = stmt.executeQuery("SELECT COUNT(*) FROM buses")) {
                if (rs.next() && rs.getLong(1) == 0) {
                    // Insert sample data
                    stmt.execute("INSERT INTO buses (bus_number, bus_name, total_seats, bus_type) VALUES " +
                        "('B001', 'Express Deluxe', 50, 'AC'), " +
                        "('B002', 'City Connect', 40, 'Non-AC'), " +
                        "('B003', 'Luxury Coach', 35, 'AC'), " +
                        "('B004', 'Super Fast', 45, 'AC'), " +
                        "('B005', 'Economy Plus', 55, 'Non-AC'), " +
                        "('B006', 'Northeast Express', 48, 'AC'), " +
                        "('B007', 'Coastal Line', 42, 'AC'), " +
                        "('B008', 'Metro Connect', 38, 'Non-AC'), " +
                        "('B009', 'Tamil Nadu Express', 46, 'AC'), " +
                        "('B010', 'South Express', 44, 'AC'), " +
                        "('B011', 'Royal Travels', 50, 'AC'), " +
                        "('B012', 'City Express', 40, 'Non-AC')");
                    
                    stmt.execute("INSERT INTO routes (source, destination, departure_time, arrival_time, fare, bus_id) VALUES " +
                        "('Mumbai', 'Chennai', '06:00:00', '14:00:00', 1800.00, 1), " +
                        "('Mumbai', 'Madurai', '08:00:00', '16:00:00', 2000.00, 1), " +
                        "('Mumbai', 'Coimbatore', '07:00:00', '15:00:00', 1900.00, 2), " +
                        "('Mumbai', 'Trichy', '09:00:00', '17:00:00', 1850.00, 2), " +
                        "('Delhi', 'Chennai', '08:00:00', '20:00:00', 2500.00, 3), " +
                        "('Delhi', 'Madurai', '10:00:00', '22:00:00', 2800.00, 3), " +
                        "('Delhi', 'Coimbatore', '09:00:00', '21:00:00', 2700.00, 4), " +
                        "('Delhi', 'Trichy', '11:00:00', '23:00:00', 2600.00, 4), " +
                        "('Bangalore', 'Chennai', '07:00:00', '12:00:00', 1200.00, 5), " +
                        "('Bangalore', 'Madurai', '06:00:00', '13:00:00', 1400.00, 5), " +
                        "('Bangalore', 'Coimbatore', '08:00:00', '14:00:00', 1300.00, 6), " +
                        "('Bangalore', 'Trichy', '09:00:00', '15:00:00', 1350.00, 6), " +
                        "('Pune', 'Chennai', '09:00:00', '17:00:00', 2000.00, 7), " +
                        "('Pune', 'Madurai', '10:00:00', '18:00:00', 2200.00, 7), " +
                        "('Pune', 'Coimbatore', '11:00:00', '19:00:00', 2100.00, 8), " +
                        "('Jaipur', 'Chennai', '10:00:00', '22:00:00', 2800.00, 9), " +
                        "('Jaipur', 'Madurai', '12:00:00', '00:00:00', 3000.00, 9), " +
                        "('Chennai', 'Madurai', '06:00:00', '10:00:00', 600.00, 10), " +
                        "('Chennai', 'Coimbatore', '07:00:00', '11:00:00', 550.00, 10), " +
                        "('Chennai', 'Trichy', '08:00:00', '12:00:00', 650.00, 11), " +
                        "('Chennai', 'Mumbai', '06:00:00', '14:00:00', 1800.00, 11), " +
                        "('Chennai', 'Delhi', '08:00:00', '20:00:00', 2500.00, 12), " +
                        "('Chennai', 'Bangalore', '06:00:00', '11:00:00', 1200.00, 1), " +
                        "('Madurai', 'Chennai', '06:00:00', '10:00:00', 600.00, 2), " +
                        "('Madurai', 'Bangalore', '07:00:00', '14:00:00', 1400.00, 3), " +
                        "('Madurai', 'Coimbatore', '08:00:00', '11:00:00', 500.00, 4), " +
                        "('Madurai', 'Trichy', '09:00:00', '11:30:00', 400.00, 5), " +
                        "('Coimbatore', 'Chennai', '07:00:00', '11:00:00', 550.00, 6), " +
                        "('Coimbatore', 'Madurai', '08:00:00', '11:00:00', 500.00, 7), " +
                        "('Coimbatore', 'Bangalore', '06:00:00', '12:00:00', 1300.00, 8), " +
                        "('Trichy', 'Chennai', '08:00:00', '12:00:00', 650.00, 9), " +
                        "('Trichy', 'Madurai', '09:00:00', '11:30:00', 400.00, 10), " +
                        "('Trichy', 'Bangalore', '07:00:00', '13:00:00', 1350.00, 11), " +
                        "('New York', 'Chennai', '07:00:00', '11:30:00', 850.00, 12), " +
                        "('New York', 'Madurai', '08:00:00', '12:30:00', 950.00, 1), " +
                        "('Boston', 'Chennai', '13:00:00', '17:30:00', 900.00, 2), " +
                        "('Boston', 'Madurai', '14:00:00', '18:30:00', 1000.00, 3)");
                }
            }
            
            initialized = true;
        }
    }
    
    public static Connection getConnection() throws SQLException {
        Connection conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
        return conn;
    }
}

