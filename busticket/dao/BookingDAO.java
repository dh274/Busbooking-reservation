package com.busticket.dao;

import com.busticket.config.DatabaseConfig;
import com.busticket.model.Booking;

import java.sql.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {
    
    public boolean createBooking(Booking booking) {
        String sql = "INSERT INTO bookings (passenger_name, passenger_email, passenger_phone, " +
                    "route_id, travel_date, number_of_seats, total_fare, seat_numbers) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, booking.getPassengerName());
            stmt.setString(2, booking.getPassengerEmail());
            stmt.setString(3, booking.getPassengerPhone());
            stmt.setInt(4, booking.getRouteId());
            stmt.setDate(5, Date.valueOf(booking.getTravelDate()));
            stmt.setInt(6, booking.getNumberOfSeats());
            stmt.setDouble(7, booking.getTotalFare());
            stmt.setString(8, booking.getSeatNumbers());
            
            int affectedRows = stmt.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        booking.setBookingId(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public Booking getBookingById(int bookingId) {
        String sql = "SELECT * FROM bookings WHERE booking_id = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, bookingId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Booking booking = new Booking();
                    booking.setBookingId(rs.getInt("booking_id"));
                    booking.setPassengerName(rs.getString("passenger_name"));
                    booking.setPassengerEmail(rs.getString("passenger_email"));
                    booking.setPassengerPhone(rs.getString("passenger_phone"));
                    booking.setRouteId(rs.getInt("route_id"));
                    booking.setTravelDate(rs.getDate("travel_date").toLocalDate());
                    booking.setNumberOfSeats(rs.getInt("number_of_seats"));
                    booking.setTotalFare(rs.getDouble("total_fare"));
                    booking.setBookingStatus(rs.getString("booking_status"));
                    booking.setBookingDate(rs.getTimestamp("booking_date").toLocalDateTime());
                    booking.setSeatNumbers(rs.getString("seat_numbers"));
                    return booking;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public List<Booking> getBookingsByEmail(String email) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT * FROM bookings WHERE passenger_email = ? ORDER BY booking_date DESC";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, email);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Booking booking = new Booking();
                    booking.setBookingId(rs.getInt("booking_id"));
                    booking.setPassengerName(rs.getString("passenger_name"));
                    booking.setPassengerEmail(rs.getString("passenger_email"));
                    booking.setPassengerPhone(rs.getString("passenger_phone"));
                    booking.setRouteId(rs.getInt("route_id"));
                    booking.setTravelDate(rs.getDate("travel_date").toLocalDate());
                    booking.setNumberOfSeats(rs.getInt("number_of_seats"));
                    booking.setTotalFare(rs.getDouble("total_fare"));
                    booking.setBookingStatus(rs.getString("booking_status"));
                    booking.setBookingDate(rs.getTimestamp("booking_date").toLocalDateTime());
                    booking.setSeatNumbers(rs.getString("seat_numbers"));
                    bookings.add(booking);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return bookings;
    }
    
    public boolean cancelBooking(int bookingId) {
        String sql = "UPDATE bookings SET booking_status = 'CANCELLED' WHERE booking_id = ?";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, bookingId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public int getAvailableSeats(int routeId, LocalDate travelDate) {
        String sql = "SELECT b.total_seats - COALESCE(SUM(book.number_of_seats), 0) as available_seats " +
                    "FROM routes r " +
                    "JOIN buses b ON r.bus_id = b.bus_id " +
                    "LEFT JOIN bookings book ON r.route_id = book.route_id " +
                    "AND book.travel_date = ? AND book.booking_status = 'CONFIRMED' " +
                    "WHERE r.route_id = ? AND r.is_active = TRUE " +
                    "GROUP BY b.total_seats";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setDate(1, Date.valueOf(travelDate));
            stmt.setInt(2, routeId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("available_seats");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return 0;
    }
}

