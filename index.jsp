<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bus Ticket Reservation System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header class="header">
        <div class="container">
            <h1 class="logo">🚌 BusReserve</h1>
            <nav class="nav">
                <a href="#search" class="nav-link">Search Buses</a>
                <a href="#bookings" class="nav-link">My Bookings</a>
            </nav>
        </div>
    </header>

    <main class="main">
        <section class="hero">
            <div class="container">
                <h2 class="hero-title">Book Your Bus Tickets Online</h2>
                <p class="hero-subtitle">Find and book the best bus routes across the country</p>
            </div>
        </section>

        <section id="search" class="search-section">
            <div class="container">
                <div class="search-card">
                    <h3>Search for Buses</h3>
                    <form action="search" method="get" class="search-form">
                        <div class="form-group">
                            <label for="source">From</label>
                            <select id="source" name="source" required>
                                <option value="">Select departure city</option>
                                <optgroup label="Indian Cities">
                                    <option value="Mumbai">Mumbai</option>
                                    <option value="Delhi">Delhi</option>
                                    <option value="Bangalore">Bangalore</option>
                                    <option value="Chennai">Chennai</option>
                                    <option value="Pune">Pune</option>
                                    <option value="Jaipur">Jaipur</option>
                                    <option value="Madurai">Madurai</option>
                                    <option value="Coimbatore">Coimbatore</option>
                                    <option value="Trichy">Trichy</option>
                                </optgroup>
                                <optgroup label="US Cities">
                                    <option value="New York">New York</option>
                                    <option value="Boston">Boston</option>
                                    <option value="Philadelphia">Philadelphia</option>
                                    <option value="Washington DC">Washington DC</option>
                                </optgroup>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="destination">To</label>
                            <select id="destination" name="destination" required>
                                <option value="">Select destination city</option>
                                <optgroup label="Indian Cities">
                                    <option value="Mumbai">Mumbai</option>
                                    <option value="Delhi">Delhi</option>
                                    <option value="Bangalore">Bangalore</option>
                                    <option value="Chennai">Chennai</option>
                                    <option value="Pune">Pune</option>
                                    <option value="Jaipur">Jaipur</option>
                                    <option value="Madurai">Madurai</option>
                                    <option value="Coimbatore">Coimbatore</option>
                                    <option value="Trichy">Trichy</option>
                                </optgroup>
                                <optgroup label="US Cities">
                                    <option value="New York">New York</option>
                                    <option value="Boston">Boston</option>
                                    <option value="Philadelphia">Philadelphia</option>
                                    <option value="Washington DC">Washington DC</option>
                                </optgroup>
                            </select>
                        </div>
                        
                        <button type="submit" class="btn btn-primary">Search Buses</button>
                    </form>
                </div>
            </div>
        </section>

        <section id="bookings" class="bookings-section">
            <div class="container">
                <div class="bookings-card">
                    <h3>View My Bookings</h3>
                    <form action="booking" method="get" class="bookings-form">
                        <input type="hidden" name="action" value="view">
                        <div class="form-group">
                            <label for="email">Email Address</label>
                            <input type="email" id="email" name="email" required placeholder="Enter your email">
                        </div>
                        <button type="submit" class="btn btn-secondary">View Bookings</button>
                    </form>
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









