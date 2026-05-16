package com.squatterplatter.model;

import java.sql.Timestamp;

public class Donation {
    private int donationId;
    private int donorId;
    private String donorName;
    private int itemId;
    private String itemName;
    private int quantity;
    private Timestamp donationDate;
    private String status;
    private String notes;

    // Default constructor
    public Donation() {
        this.status = "PENDING";
        this.donationDate = new Timestamp(System.currentTimeMillis());
    }

    // Parameterized constructor
    public Donation(int donorId, int itemId, int quantity, String notes) {
        this.donorId = donorId;
        this.itemId = itemId;
        this.quantity = quantity;
        this.notes = notes;
        this.status = "PENDING";
        this.donationDate = new Timestamp(System.currentTimeMillis());
    }

    // Getters and Setters
    public int getDonationId() { return donationId; }
    public void setDonationId(int donationId) { this.donationId = donationId; }

    public int getDonorId() { return donorId; }
    public void setDonorId(int donorId) { this.donorId = donorId; }

    public String getDonorName() { return donorName; }
    public void setDonorName(String donorName) { this.donorName = donorName; }

    public int getItemId() { return itemId; }
    public void setItemId(int itemId) { this.itemId = itemId; }

    public String getItemName() { return itemName; }
    public void setItemName(String itemName) { this.itemName = itemName; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public Timestamp getDonationDate() { return donationDate; }
    public void setDonationDate(Timestamp donationDate) { this.donationDate = donationDate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    @Override
    public String toString() {
        return String.format("Donation [ID=%d, Donor=%s, Item=%s, Qty=%d, Status=%s]",
                donationId, donorName, itemName, quantity, status);
    }
}