<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.busticket.model.Booking" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Confirmation - Bus Reservation System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header class="header">
        <div class="container">
            <h1 class="logo">🚌 BusReserve</h1>
            <nav class="nav">
                <a href="index.jsp" class="nav-link">Home</a>
                <a href="#bookings" class="nav-link">My Bookings</a>
            </nav>
        </div>
    </header>

    <main class="main">
        <section class="confirmation-section">
            <div class="container">
                <% 
                Booking booking = (Booking) request.getAttribute("booking");
                if (booking != null) { 
                %>
                    <div class="confirmation-card">
                        <div class="success-icon">✅</div>
                        <h2>Booking Confirmed!</h2>
                        <p class="confirmation-message">Your bus ticket has been successfully booked.</p>
                        
                        <div class="booking-details">
                            <h3>Booking Details</h3>
                            <div class="detail-grid">
                                <div class="detail-item">
                                    <span class="label">Booking ID:</span>
                                    <span class="value"><%= booking.getBookingId() %></span>
                                </div>
                                <div class="detail-item">
                                    <span class="label">Passenger Name:</span>
                                    <span class="value"><%= booking.getPassengerName() %></span>
                                </div>
                                <div class="detail-item">
                                    <span class="label">Email:</span>
                                    <span class="value"><%= booking.getPassengerEmail() %></span>
                                </div>
                                <div class="detail-item">
                                    <span class="label">Phone:</span>
                                    <span class="value"><%= booking.getPassengerPhone() %></span>
                                </div>
                                <div class="detail-item">
                                    <span class="label">Travel Date:</span>
                                    <span class="value"><%= booking.getTravelDate() %></span>
                                </div>
                                <div class="detail-item">
                                    <span class="label">Number of Seats:</span>
                                    <span class="value"><%= booking.getNumberOfSeats() %></span>
                                </div>
                                <% if (booking.getSeatNumbers() != null && !booking.getSeatNumbers().isEmpty()) { %>
                                <div class="detail-item">
                                    <span class="label">Seat Numbers:</span>
                                    <span class="value"><%= booking.getSeatNumbers() %></span>
                                </div>
                                <% } %>
                                <div class="detail-item">
                                    <span class="label">Total Fare:</span>
                                    <span class="value price">$<%= String.format("%.2f", booking.getTotalFare()) %></span>
                                </div>
                                <div class="detail-item">
                                    <span class="label">Status:</span>
                                    <span class="value status-confirmed"><%= booking.getBookingStatus() %></span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="confirmation-actions">
                            <a href="index.jsp" class="btn btn-primary">Book Another Ticket</a>
                            <a href="booking?action=view&email=<%= booking.getPassengerEmail() %>" 
                               class="btn btn-secondary">View All Bookings</a>
                        </div>
                    </div>
                <% } else { %>
                    <div class="error-card">
                        <h2>Booking Error</h2>
                        <p>There was an error processing your booking. Please try again.</p>
                        <a href="index.jsp" class="btn btn-primary">Go Home</a>
                    </div>
                <% } %>
            </div>
        </section>
    </main>

    <footer class="footer">
        <div class="container">
            <p>&copy; 2024 Bus Reservation System. All rights reserved.</p>
        </div>
    </footer>
</body>
</html>














