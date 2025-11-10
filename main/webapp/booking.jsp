<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.busticket.model.Route" %>
<%@ page import="java.time.LocalDate" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Ticket - Bus Reservation System</title>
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
        <section class="booking-section">
            <div class="container">
                <div class="breadcrumb">
                    <a href="index.jsp">Home</a> > <a href="search.jsp">Search</a> > Book Ticket
                </div>
                
                <% 
                Route route = (Route) request.getAttribute("route");
                if (route != null) { 
                %>
                    <div class="booking-card">
                        <h2>Book Your Ticket</h2>
                        
                        <div class="route-summary">
                            <h3><%= route.getSource() %> → <%= route.getDestination() %></h3>
                            <div class="route-details">
                                <div class="detail-item">
                                    <span class="label">Departure:</span>
                                    <span class="value"><%= route.getDepartureTime() %></span>
                                </div>
                                <div class="detail-item">
                                    <span class="label">Arrival:</span>
                                    <span class="value"><%= route.getArrivalTime() %></span>
                                </div>
                                <div class="detail-item">
                                    <span class="label">Fare per seat:</span>
                                    <span class="value price">$<%= String.format("%.2f", route.getFare()) %></span>
                                </div>
                            </div>
                        </div>

                        <% if (request.getAttribute("error") != null) { %>
                            <div class="alert alert-error">
                                <%= request.getAttribute("error") %>
                            </div>
                        <% } %>

                        <form action="booking" method="post" class="booking-form">
                            <input type="hidden" name="action" value="create">
                            <input type="hidden" name="routeId" value="<%= route.getRouteId() %>">
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="passengerName">Passenger Name</label>
                                    <input type="text" id="passengerName" name="passengerName" required>
                                </div>
                                
                                <div class="form-group">
                                    <label for="passengerEmail">Email Address</label>
                                    <input type="email" id="passengerEmail" name="passengerEmail" required>
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="passengerPhone">Phone Number</label>
                                    <input type="tel" id="passengerPhone" name="passengerPhone" required>
                                </div>
                                
                                <div class="form-group">
                                    <label for="travelDate">Travel Date</label>
                                    <input type="date" id="travelDate" name="travelDate" 
                                           min="<%= LocalDate.now() %>" required>
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="numberOfSeats">Number of Seats</label>
                                    <select id="numberOfSeats" name="numberOfSeats" required onchange="calculateTotal()">
                                        <option value="">Select seats</option>
                                        <% for (int i = 1; i <= 10; i++) { %>
                                            <option value="<%= i %>"><%= i %></option>
                                        <% } %>
                                    </select>
                                </div>
                                
                                <div class="form-group">
                                    <label for="seatNumbers">Seat Numbers (Optional)</label>
                                    <input type="text" id="seatNumbers" name="seatNumbers" 
                                           placeholder="e.g., 1A, 2B, 3C">
                                </div>
                            </div>
                            
                            <div class="total-fare">
                                <h3>Total Fare: $<span id="totalFare">0.00</span></h3>
                            </div>
                            
                            <div class="form-actions">
                                <a href="search.jsp" class="btn btn-secondary">Cancel</a>
                                <button type="submit" class="btn btn-primary">Confirm Booking</button>
                            </div>
                        </form>
                    </div>
                <% } else { %>
                    <div class="error-card">
                        <h2>Route Not Found</h2>
                        <p>The selected route is not available.</p>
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

    <script>
        function calculateTotal() {
            const numberOfSeats = document.getElementById('numberOfSeats').value;
            const farePerSeat = <%= route != null ? route.getFare() : 0 %>;
            const totalFare = numberOfSeats * farePerSeat;
            document.getElementById('totalFare').textContent = totalFare.toFixed(2);
        }
    </script>
</body>
</html>














