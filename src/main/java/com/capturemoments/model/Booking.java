package com.capturemoments.model;

import java.sql.Date;
import java.sql.Timestamp;

public class Booking {
    private int bookingId;
    private int userId;
    private String shootType;
    private String packageType;
    private Date bookingDate;
    private String location;
    private String message;
    private Timestamp createdAt;
    private String status;
    
    // Constructors
    public Booking() {}
    
    public Booking(int userId, String shootType, String packageType, Date bookingDate, String location, String message) {
        this.userId = userId;
        this.shootType = shootType;
        this.packageType = packageType;
        this.bookingDate = bookingDate;
        this.location = location;
        this.message = message;
    }
    
    // Getters and Setters
    public int getBookingId() { return bookingId; }
    public void setBookingId(int bookingId) { this.bookingId = bookingId; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public String getShootType() { return shootType; }
    public void setShootType(String shootType) { this.shootType = shootType; }
    
    public String getPackageType() { return packageType; }
    public void setPackageType(String packageType) { this.packageType = packageType; }
    
    public Date getBookingDate() { return bookingDate; }
    public void setBookingDate(Date bookingDate) { this.bookingDate = bookingDate; }
    
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    
    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
    
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
