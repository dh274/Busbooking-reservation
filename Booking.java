package com.busticket.model;

import java.time.LocalDate;
import java.time.LocalDateTime;

public class Booking {
    private int bookingId;
    private String passengerName;
    private String passengerEmail;
    private String passengerPhone;
    private int routeId;
    private LocalDate travelDate;
    private int numberOfSeats;
    private double totalFare;
    private String bookingStatus;
    private LocalDateTime bookingDate;
    private String seatNumbers;
    
    public Booking() {}
    
    public Booking(int bookingId, String passengerName, String passengerEmail, String passengerPhone,
                  int routeId, LocalDate travelDate, int numberOfSeats, double totalFare,
                  String bookingStatus, LocalDateTime bookingDate, String seatNumbers) {
        this.bookingId = bookingId;
        this.passengerName = passengerName;
        this.passengerEmail = passengerEmail;
        this.passengerPhone = passengerPhone;
        this.routeId = routeId;
        this.travelDate = travelDate;
        this.numberOfSeats = numberOfSeats;
        this.totalFare = totalFare;
        this.bookingStatus = bookingStatus;
        this.bookingDate = bookingDate;
        this.seatNumbers = seatNumbers;
    }
    
    // Getters and Setters
    public int getBookingId() { return bookingId; }
    public void setBookingId(int bookingId) { this.bookingId = bookingId; }
    
    public String getPassengerName() { return passengerName; }
    public void setPassengerName(String passengerName) { this.passengerName = passengerName; }
    
    public String getPassengerEmail() { return passengerEmail; }
    public void setPassengerEmail(String passengerEmail) { this.passengerEmail = passengerEmail; }
    
    public String getPassengerPhone() { return passengerPhone; }
    public void setPassengerPhone(String passengerPhone) { this.passengerPhone = passengerPhone; }
    
    public int getRouteId() { return routeId; }
    public void setRouteId(int routeId) { this.routeId = routeId; }
    
    public LocalDate getTravelDate() { return travelDate; }
    public void setTravelDate(LocalDate travelDate) { this.travelDate = travelDate; }
    
    public int getNumberOfSeats() { return numberOfSeats; }
    public void setNumberOfSeats(int numberOfSeats) { this.numberOfSeats = numberOfSeats; }
    
    public double getTotalFare() { return totalFare; }
    public void setTotalFare(double totalFare) { this.totalFare = totalFare; }
    
    public String getBookingStatus() { return bookingStatus; }
    public void setBookingStatus(String bookingStatus) { this.bookingStatus = bookingStatus; }
    
    public LocalDateTime getBookingDate() { return bookingDate; }
    public void setBookingDate(LocalDateTime bookingDate) { this.bookingDate = bookingDate; }
    
    public String getSeatNumbers() { return seatNumbers; }
    public void setSeatNumbers(String seatNumbers) { this.seatNumbers = seatNumbers; }
}

