package com.squatterplatter.dao;

import com.squatterplatter.model.Donation;
import com.squatterplatter.util.DBConfig;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DonationDAO {
    
    /**
     * Creates a new donation record in the database
     * 
     * @param donation - Donation object with donor info, item details, and quantity
     * @return boolean - true if donation was successfully recorded
     * @throws SQLException if database error occurs
     */
    public boolean createDonation(Donation donation) throws SQLException {
        String sql = "INSERT INTO donations (donor_id, item_id, quantity, status, notes) " +
                    "VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, donation.getDonorId());
            stmt.setInt(2, donation.getItemId());
            stmt.setInt(3, donation.getQuantity());
            stmt.setString(4, donation.getStatus() != null ? donation.getStatus() : "PENDING");
            stmt.setString(5, donation.getNotes());
            
            int rowsAffected = stmt.executeUpdate();
            
            // If donation recorded, update inventory quantity
            if (rowsAffected > 0) {
                updateInventoryAfterDonation(donation.getItemId(), donation.getQuantity());
            }
            
            return rowsAffected > 0;
        }
    }
    
    /**
     * Retrieves a donation by its ID
     * 
     * @param donationId - The unique donation ID
     * @return Donation object if found, null otherwise
     * @throws SQLException if database error occurs
     */
    public Donation getDonationById(int donationId) throws SQLException {
        String sql = "SELECT d.*, u.full_name as donor_name, i.item_name " +
                    "FROM donations d " +
                    "JOIN users u ON d.donor_id = u.user_id " +
                    "JOIN inventory i ON d.item_id = i.item_id " +
                    "WHERE d.donation_id = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, donationId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return extractDonationFromResultSet(rs);
                }
            }
        }
        return null;
    }
    
    /**
     * Retrieves all donations from the database
     * 
     * @return List of all Donation objects
     * @throws SQLException if database error occurs
     */
    public List<Donation> getAllDonations() throws SQLException {
        List<Donation> donations = new ArrayList<>();
        String sql = "SELECT d.*, u.full_name as donor_name, i.item_name " +
                    "FROM donations d " +
                    "JOIN users u ON d.donor_id = u.user_id " +
                    "JOIN inventory i ON d.item_id = i.item_id " +
                    "ORDER BY d.donation_date DESC";
        
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                donations.add(extractDonationFromResultSet(rs));
            }
        }
        return donations;
    }
    
    /**
     * Retrieves all donations made by a specific donor
     * 
     * @param donorId - The donor's user ID
     * @return List of Donation objects for that donor
     * @throws SQLException if database error occurs
     */
    public List<Donation> getDonationsByDonor(int donorId) throws SQLException {
        List<Donation> donations = new ArrayList<>();
        String sql = "SELECT d.*, u.full_name as donor_name, i.item_name " +
                    "FROM donations d " +
                    "JOIN users u ON d.donor_id = u.user_id " +
                    "JOIN inventory i ON d.item_id = i.item_id " +
                    "WHERE d.donor_id = ? " +
                    "ORDER BY d.donation_date DESC";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, donorId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    donations.add(extractDonationFromResultSet(rs));
                }
            }
        }
        return donations;
    }
    
    /**
     * Retrieves donations filtered by status
     * 
     * @param status - PENDING, RECEIVED, or DISTRIBUTED
     * @return List of Donation objects with specified status
     * @throws SQLException if database error occurs
     */
    public List<Donation> getDonationsByStatus(String status) throws SQLException {
        List<Donation> donations = new ArrayList<>();
        String sql = "SELECT d.*, u.full_name as donor_name, i.item_name " +
                    "FROM donations d " +
                    "JOIN users u ON d.donor_id = u.user_id " +
                    "JOIN inventory i ON d.item_id = i.item_id " +
                    "WHERE d.status = ? " +
                    "ORDER BY d.donation_date DESC";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    donations.add(extractDonationFromResultSet(rs));
                }
            }
        }
        return donations;
    }
    
    /**
     * Updates the status of a donation
     * 
     * @param donationId - The donation ID to update
     * @param status - New status (PENDING, RECEIVED, DISTRIBUTED)
     * @return boolean - true if update was successful
     * @throws SQLException if database error occurs
     */
    public boolean updateDonationStatus(int donationId, String status) throws SQLException {
        String sql = "UPDATE donations SET status = ? WHERE donation_id = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            stmt.setInt(2, donationId);
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    /**
     * Updates donation details (notes and status)
     * 
     * @param donation - Donation object with updated values
     * @return boolean - true if update was successful
     * @throws SQLException if database error occurs
     */
    public boolean updateDonation(Donation donation) throws SQLException {
        String sql = "UPDATE donations SET quantity = ?, status = ?, notes = ? WHERE donation_id = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, donation.getQuantity());
            stmt.setString(2, donation.getStatus());
            stmt.setString(3, donation.getNotes());
            stmt.setInt(4, donation.getDonationId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    /**
     * Deletes a donation record
     * 
     * @param donationId - The donation ID to delete
     * @return boolean - true if deletion was successful
     * @throws SQLException if database error occurs
     */
    public boolean deleteDonation(int donationId) throws SQLException {
        String sql = "DELETE FROM donations WHERE donation_id = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, donationId);
            return stmt.executeUpdate() > 0;
        }
    }
    
    /**
     * Gets total count of all donations
     * 
     * @return int - Total number of donations
     * @throws SQLException if database error occurs
     */
    public int getTotalDonationCount() throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM donations";
        
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt("count");
            }
        }
        return 0;
    }
    
    /**
     * Gets total quantity of items donated
     * 
     * @return int - Total items donated
     * @throws SQLException if database error occurs
     */
    public int getTotalItemsDonated() throws SQLException {
        String sql = "SELECT COALESCE(SUM(quantity), 0) as total FROM donations";
        
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt("total");
            }
        }
        return 0;
    }
    
    /**
     * Gets donation count for a specific user
     * 
     * @param userId - The user ID to count donations for
     * @return int - Number of donations by that user
     * @throws SQLException if database error occurs
     */
    public int getDonationCountByUser(int userId) throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM donations WHERE donor_id = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count");
                }
            }
        }
        return 0;
    }
    
    /**
     * Gets total quantity donated by a specific user
     * 
     * @param userId - The user ID
     * @return int - Total items donated by that user
     * @throws SQLException if database error occurs
     */
    public int getTotalDonatedByUser(int userId) throws SQLException {
        String sql = "SELECT COALESCE(SUM(quantity), 0) as total FROM donations WHERE donor_id = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("total");
                }
            }
        }
        return 0;
    }
    
    /**
     * Gets recent donations (last 10)
     * 
     * @return List of recent Donation objects
     * @throws SQLException if database error occurs
     */
    public List<Donation> getRecentDonations() throws SQLException {
        List<Donation> donations = new ArrayList<>();
        String sql = "SELECT d.*, u.full_name as donor_name, i.item_name " +
                    "FROM donations d " +
                    "JOIN users u ON d.donor_id = u.user_id " +
                    "JOIN inventory i ON d.item_id = i.item_id " +
                    "ORDER BY d.donation_date DESC LIMIT 10";
        
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                donations.add(extractDonationFromResultSet(rs));
            }
        }
        return donations;
    }
    
    /**
     * Gets donations within a date range
     * 
     * @param startDate - Start date for filtering
     * @param endDate - End date for filtering
     * @return List of Donation objects within the date range
     * @throws SQLException if database error occurs
     */
    public List<Donation> getDonationsByDateRange(Date startDate, Date endDate) throws SQLException {
        List<Donation> donations = new ArrayList<>();
        String sql = "SELECT d.*, u.full_name as donor_name, i.item_name " +
                    "FROM donations d " +
                    "JOIN users u ON d.donor_id = u.user_id " +
                    "JOIN inventory i ON d.item_id = i.item_id " +
                    "WHERE d.donation_date BETWEEN ? AND ? " +
                    "ORDER BY d.donation_date DESC";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setDate(1, startDate);
            stmt.setDate(2, endDate);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    donations.add(extractDonationFromResultSet(rs));
                }
            }
        }
        return donations;
    }
    
    /**
     * Gets donation statistics grouped by status
     * 
     * @return String with statistics summary
     * @throws SQLException if database error occurs
     */
    public String getDonationStats() throws SQLException {
        StringBuilder stats = new StringBuilder();
        String sql = "SELECT status, COUNT(*) as count, SUM(quantity) as total_qty " +
                    "FROM donations GROUP BY status";
        
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            stats.append("Donation Statistics:\n");
            stats.append("--------------------\n");
            
            while (rs.next()) {
                stats.append(String.format("%s: %d donations (%d items)\n",
                    rs.getString("status"),
                    rs.getInt("count"),
                    rs.getInt("total_qty")));
            }
        }
        return stats.toString();
    }
    
    /**
     * Private helper method to update inventory after a donation
     * Increases the quantity of the donated item in inventory
     * 
     * @param itemId - The inventory item ID
     * @param quantity - Quantity to add to inventory
     * @throws SQLException if database error occurs
     */
    private void updateInventoryAfterDonation(int itemId, int quantity) throws SQLException {
        String sql = "UPDATE inventory SET quantity = quantity + ?, " +
                    "status = CASE " +
                    "  WHEN quantity + ? <= 0 THEN 'DEPLETED' " +
                    "  WHEN quantity + ? < 10 THEN 'LOW_STOCK' " +
                    "  ELSE 'AVAILABLE' " +
                    "END " +
                    "WHERE item_id = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, quantity);
            stmt.setInt(2, quantity);
            stmt.setInt(3, quantity);
            stmt.setInt(4, itemId);
            
            stmt.executeUpdate();
        }
    }
    
    /**
     * Extracts a Donation object from a ResultSet
     * 
     * @param rs - ResultSet containing donation data
     * @return Donation object
     * @throws SQLException if database error occurs
     */
    private Donation extractDonationFromResultSet(ResultSet rs) throws SQLException {
        Donation donation = new Donation();
        donation.setDonationId(rs.getInt("donation_id"));
        donation.setDonorId(rs.getInt("donor_id"));
        donation.setDonorName(rs.getString("donor_name"));
        donation.setItemId(rs.getInt("item_id"));
        donation.setItemName(rs.getString("item_name"));
        donation.setQuantity(rs.getInt("quantity"));
        donation.setDonationDate(rs.getTimestamp("donation_date"));
        donation.setStatus(rs.getString("status"));
        donation.setNotes(rs.getString("notes"));
        return donation;
    }
}