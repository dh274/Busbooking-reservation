<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.busticket.model.Route" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Results - Bus Reservation System</title>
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
        <section class="search-results">
            <div class="container">
                <div class="breadcrumb">
                    <a href="index.jsp">Home</a> > Search Results
                </div>
                
                <h2>Search Results</h2>
                <p class="search-info">
                    <% if (request.getAttribute("source") != null && request.getAttribute("destination") != null) { %>
                        Buses from <strong><%= request.getAttribute("source") %></strong> to <strong><%= request.getAttribute("destination") %></strong>
                    <% } %>
                </p>

                <% 
                List<Route> routes = (List<Route>) request.getAttribute("routes");
                if (routes != null && !routes.isEmpty()) { 
                %>
                    <div class="routes-list">
                        <% for (Route route : routes) { %>
                            <div class="route-card">
                                <div class="route-info">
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
                                            <span class="label">Fare:</span>
                                            <span class="value price">$<%= String.format("%.2f", route.getFare()) %></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="route-actions">
                                    <a href="booking?action=book&routeId=<%= route.getRouteId() %>" 
                                       class="btn btn-primary">Book Now</a>
                                </div>
                            </div>
                        <% } %>
                    </div>
                <% } else { %>
                    <div class="no-results">
                        <h3>No buses found</h3>
                        <p>Sorry, no buses are available for the selected route. Please try different cities.</p>
                        <a href="index.jsp" class="btn btn-primary">Search Again</a>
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














