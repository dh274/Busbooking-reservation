package com.busticket.servlet;

import com.busticket.dao.BookingDAO;
import com.busticket.dao.RouteDAO;
import com.busticket.model.Booking;
import com.busticket.model.Route;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;

@WebServlet("/booking")
public class BookingServlet extends HttpServlet {
    private BookingDAO bookingDAO = new BookingDAO();
    private RouteDAO routeDAO = new RouteDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("book".equals(action)) {
            String routeIdStr = request.getParameter("routeId");
            if (routeIdStr != null) {
                try {
                    int routeId = Integer.parseInt(routeIdStr);
                    Route route = routeDAO.getRouteById(routeId);
                    if (route != null) {
                        request.setAttribute("route", route);
                        request.getRequestDispatcher("/booking.jsp").forward(request, response);
                        return;
                    }
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
        } else if ("view".equals(action)) {
            String email = request.getParameter("email");
            if (email != null && !email.isEmpty()) {
                request.setAttribute("bookings", bookingDAO.getBookingsByEmail(email));
                request.getRequestDispatcher("/mybookings.jsp").forward(request, response);
                return;
            }
        }
        
        response.sendRedirect("index.jsp");
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("create".equals(action)) {
            createBooking(request, response);
        } else if ("cancel".equals(action)) {
            cancelBooking(request, response);
        } else {
            response.sendRedirect("index.jsp");
        }
    }
    
    private void createBooking(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int routeId = Integer.parseInt(request.getParameter("routeId"));
            String passengerName = request.getParameter("passengerName");
            String passengerEmail = request.getParameter("passengerEmail");
            String passengerPhone = request.getParameter("passengerPhone");
            LocalDate travelDate = LocalDate.parse(request.getParameter("travelDate"));
            int numberOfSeats = Integer.parseInt(request.getParameter("numberOfSeats"));
            String seatNumbers = request.getParameter("seatNumbers");
            
            Route route = routeDAO.getRouteById(routeId);
            if (route == null) {
                request.setAttribute("error", "Route not found");
                request.getRequestDispatcher("/booking.jsp").forward(request, response);
                return;
            }
            
            // Check available seats
            int availableSeats = bookingDAO.getAvailableSeats(routeId, travelDate);
            if (numberOfSeats > availableSeats) {
                request.setAttribute("error", "Not enough seats available. Available seats: " + availableSeats);
                request.setAttribute("route", route);
                request.getRequestDispatcher("/booking.jsp").forward(request, response);
                return;
            }
            
            double totalFare = route.getFare() * numberOfSeats;
            
            Booking booking = new Booking();
            booking.setPassengerName(passengerName);
            booking.setPassengerEmail(passengerEmail);
            booking.setPassengerPhone(passengerPhone);
            booking.setRouteId(routeId);
            booking.setTravelDate(travelDate);
            booking.setNumberOfSeats(numberOfSeats);
            booking.setTotalFare(totalFare);
            booking.setSeatNumbers(seatNumbers);
            booking.setBookingStatus("CONFIRMED");
            booking.setBookingDate(LocalDateTime.now());
            
            if (bookingDAO.createBooking(booking)) {
                request.setAttribute("success", "Booking confirmed! Booking ID: " + booking.getBookingId());
                request.setAttribute("booking", booking);
                request.getRequestDispatcher("/booking-confirmation.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Failed to create booking. Please try again.");
                request.setAttribute("route", route);
                request.getRequestDispatcher("/booking.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Invalid data provided. Please check your inputs.");
            request.getRequestDispatcher("/booking.jsp").forward(request, response);
        }
    }
    
    private void cancelBooking(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int bookingId = Integer.parseInt(request.getParameter("bookingId"));
            
            if (bookingDAO.cancelBooking(bookingId)) {
                request.setAttribute("success", "Booking cancelled successfully!");
            } else {
                request.setAttribute("error", "Failed to cancel booking. Please try again.");
            }
            
            String email = request.getParameter("email");
            if (email != null && !email.isEmpty()) {
                request.setAttribute("bookings", bookingDAO.getBookingsByEmail(email));
                request.getRequestDispatcher("/mybookings.jsp").forward(request, response);
            } else {
                response.sendRedirect("index.jsp");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp");
        }
    }
}














