package com.busticket.model;

public class Bus {
    private int busId;
    private String busNumber;
    private String busName;
    private int totalSeats;
    private String busType;
    private boolean isActive;
    
    public Bus() {}
    
    public Bus(int busId, String busNumber, String busName, int totalSeats, String busType, boolean isActive) {
        this.busId = busId;
        this.busNumber = busNumber;
        this.busName = busName;
        this.totalSeats = totalSeats;
        this.busType = busType;
        this.isActive = isActive;
    }
    
    // Getters and Setters
    public int getBusId() { return busId; }
    public void setBusId(int busId) { this.busId = busId; }
    
    public String getBusNumber() { return busNumber; }
    public void setBusNumber(String busNumber) { this.busNumber = busNumber; }
    
    public String getBusName() { return busName; }
    public void setBusName(String busName) { this.busName = busName; }
    
    public int getTotalSeats() { return totalSeats; }
    public void setTotalSeats(int totalSeats) { this.totalSeats = totalSeats; }
    
    public String getBusType() { return busType; }
    public void setBusType(String busType) { this.busType = busType; }
    
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
}

