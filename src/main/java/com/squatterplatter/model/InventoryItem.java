package com.squatterplatter.model;

import java.sql.Date;
import java.sql.Timestamp;
import java.time.LocalDate;

public class InventoryItem {
    private int itemId;
    private int categoryId;
    private String categoryName;
    private String itemName;
    private int quantity;
    private String unit;
    private Date expirationDate;
    private String status;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    // Default constructor
    public InventoryItem() {
        this.status = "AVAILABLE";
    }

    // Parameterized constructor
    public InventoryItem(int itemId, int categoryId, String itemName, 
                        int quantity, String unit, Date expirationDate) {
        this.itemId = itemId;
        this.categoryId = categoryId;
        this.itemName = itemName;
        this.quantity = quantity;
        this.unit = unit;
        this.expirationDate = expirationDate;
        this.status = determineStatus();
    }

    /**
     * IMPORTANT METHOD: determineStatus()
     * 
     * Determines the current status of the inventory item based on:
     * - Expiration date (EXPIRED, EXPIRING_SOON)
     * - Quantity level (DEPLETED, LOW_STOCK, AVAILABLE)
     * 
     * Business Rules:
     * 1. If expired → "EXPIRED"
     * 2. If expires within 7 days → "EXPIRING_SOON"  
     * 3. If quantity is 0 → "DEPLETED"
     * 4. If quantity < 10 → "LOW_STOCK"
     * 5. Otherwise → "AVAILABLE"
     * 
     * @return String status value
     */
    public String determineStatus() {
        if (expirationDate != null) {
            LocalDate today = LocalDate.now();
            LocalDate expDate = expirationDate.toLocalDate();
            
            // Check if item is expired
            if (expDate.isBefore(today)) {
                return "EXPIRED";
            }
            
            // Check if item will expire within 7 days
            if (expDate.isBefore(today.plusDays(7))) {
                return "EXPIRING_SOON";
            }
        }
        
        // Check stock levels
        if (quantity <= 0) {
            return "DEPLETED";
        } else if (quantity < 10) {
            return "LOW_STOCK";
        } else {
            return "AVAILABLE";
        }
    }

    /**
     * Checks if item is available for distribution
     */
    public boolean isAvailableForDistribution() {
        return quantity > 0 && 
               !"EXPIRED".equals(status) && 
               !"DEPLETED".equals(status);
    }

    /**
     * Reduces stock quantity and updates status
     */
    public void reduceStock(int amount) {
        if (amount > this.quantity) {
            throw new IllegalArgumentException("Insufficient stock. Available: " + this.quantity + ", Requested: " + amount);
        }
        this.quantity -= amount;
        this.status = determineStatus();
    }

    /**
     * Increases stock quantity and updates status
     */
    public void addStock(int amount) {
        if (amount < 0) {
            throw new IllegalArgumentException("Amount must be positive");
        }
        this.quantity += amount;
        this.status = determineStatus();
    }

    // ==================== Getters and Setters ====================

    public int getItemId() { 
        return itemId; 
    }
    
    public void setItemId(int itemId) { 
        this.itemId = itemId; 
    }

    public int getCategoryId() { 
        return categoryId; 
    }
    
    public void setCategoryId(int categoryId) { 
        this.categoryId = categoryId; 
    }

    public String getCategoryName() { 
        return categoryName; 
    }
    
    public void setCategoryName(String categoryName) { 
        this.categoryName = categoryName; 
    }

    public String getItemName() { 
        return itemName; 
    }
    
    public void setItemName(String itemName) { 
        this.itemName = itemName; 
    }

    public int getQuantity() { 
        return quantity; 
    }
    
    public void setQuantity(int quantity) { 
        this.quantity = quantity;
        this.status = determineStatus(); // Auto-update status when quantity changes
    }

    public String getUnit() { 
        return unit; 
    }
    
    public void setUnit(String unit) { 
        this.unit = unit; 
    }

    public Date getExpirationDate() { 
        return expirationDate; 
    }
    
    public void setExpirationDate(Date expirationDate) { 
        this.expirationDate = expirationDate;
        this.status = determineStatus(); // Auto-update status when expiration changes
    }

    public String getStatus() { 
        return status; 
    }
    
    public void setStatus(String status) { 
        this.status = status; 
    }

    public Timestamp getCreatedAt() { 
        return createdAt; 
    }
    
    public void setCreatedAt(Timestamp createdAt) { 
        this.createdAt = createdAt; 
    }

    public Timestamp getUpdatedAt() { 
        return updatedAt; 
    }
    
    public void setUpdatedAt(Timestamp updatedAt) { 
        this.updatedAt = updatedAt; 
    }

    // ==================== Utility Methods ====================

    /**
     * Returns a formatted string representation of the item
     */
    @Override
    public String toString() {
        return String.format("InventoryItem [ID=%d, Name=%s, Category=%s, Qty=%d %s, Status=%s, Expires=%s]",
                itemId, itemName, categoryName, quantity, unit, status, expirationDate);
    }

    /**
     * Returns a summary suitable for display
     */
    public String getDisplaySummary() {
        return itemName + " (" + quantity + " " + unit + ")";
    }

    /**
     * Returns a CSS class based on status for UI styling
     */
    public String getStatusCssClass() {
        switch (status) {
            case "AVAILABLE": return "badge-available";
            case "LOW_STOCK": return "badge-low";
            case "EXPIRING_SOON": return "badge-warning";
            case "EXPIRED": return "badge-expired";
            case "DEPLETED": return "badge-depleted";
            default: return "badge-default";
        }
    }

    /**
     * Returns an icon based on status
     */
    public String getStatusIcon() {
        switch (status) {
            case "AVAILABLE": return "fa-check-circle";
            case "LOW_STOCK": return "fa-exclamation-triangle";
            case "EXPIRING_SOON": return "fa-clock";
            case "EXPIRED": return "fa-times-circle";
            case "DEPLETED": return "fa-ban";
            default: return "fa-question-circle";
        }
    }
}