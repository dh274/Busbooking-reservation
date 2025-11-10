<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.busticket.model.Booking" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bookings - Bus Reservation System</title>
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
        <section class="bookings-section">
            <div class="container">
                <div class="breadcrumb">
                    <a href="index.jsp">Home</a> > My Bookings
                </div>
                
                <h2>My Bookings</h2>
                
                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>
                
                <% if (request.getAttribute("success") != null) { %>
                    <div class="alert alert-success">
                        <%= request.getAttribute("success") %>
                    </div>
                <% } %>

                <% 
                List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
                if (bookings != null && !bookings.isEmpty()) { 
                %>
                    <div class="bookings-list">
                        <% for (Booking booking : bookings) { %>
                            <div class="booking-card">
                                <div class="booking-header">
                                    <h3>Booking #<%= booking.getBookingId() %></h3>
                                    <span class="booking-status status-<%= booking.getBookingStatus().toLowerCase() %>">
                                        <%= booking.getBookingStatus() %>
                                    </span>
                                </div>
                                
                                <div class="booking-details">
                                    <div class="detail-grid">
                                        <div class="detail-item">
                                            <span class="label">Passenger:</span>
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
                                            <span class="label">Seats:</span>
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
                                            <span class="label">Booking Date:</span>
                                            <span class="value"><%= booking.getBookingDate().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm")) %></span>
                                        </div>
                                    </div>
                                </div>
                                
                                <% if ("CONFIRMED".equals(booking.getBookingStatus())) { %>
                                <div class="booking-actions">
                                    <form action="booking" method="post" style="display: inline;">
                                        <input type="hidden" name="action" value="cancel">
                                        <input type="hidden" name="bookingId" value="<%= booking.getBookingId() %>">
                                        <input type="hidden" name="email" value="<%= booking.getPassengerEmail() %>">
                                        <button type="submit" class="btn btn-danger" 
                                                onclick="return confirm('Are you sure you want to cancel this booking?')">
                                            Cancel Booking
                                        </button>
                                    </form>
                                </div>
                                <% } %>
                            </div>
                        <% } %>
                    </div>
                <% } else { %>
                    <div class="no-bookings">
                        <h3>No Bookings Found</h3>
                        <p>You don't have any bookings yet. <a href="index.jsp">Book your first ticket!</a></p>
                    </div>
                <% } %>
                
                <div class="bookings-actions">
                    <a href="index.jsp" class="btn btn-primary">Book New Ticket</a>
                </div>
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














