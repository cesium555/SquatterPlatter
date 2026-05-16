package com.squatterplatter.dao;

import com.squatterplatter.model.FoodRequest;
import com.squatterplatter.util.DBConfig;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RequestDAO {
    
    public boolean createRequest(FoodRequest request) throws SQLException {
        String sql = "INSERT INTO requests (recipient_id, item_id, quantity_requested, status, admin_notes) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, request.getRecipientId());
            stmt.setInt(2, request.getItemId());
            stmt.setInt(3, request.getQuantityRequested());
            stmt.setString(4, request.getStatus());
            stmt.setString(5, request.getAdminNotes());
            return stmt.executeUpdate() > 0;
        }
    }
    
    public List<FoodRequest> getRequestsByUser(int userId) throws SQLException {
        List<FoodRequest> requests = new ArrayList<>();
        String sql = "SELECT r.*, i.item_name, u.full_name as recipient_name FROM requests r " +
                    "JOIN inventory i ON r.item_id = i.item_id " +
                    "JOIN users u ON r.recipient_id = u.user_id " +
                    "WHERE r.recipient_id = ? ORDER BY r.request_date DESC";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) requests.add(extractRequest(rs));
        }
        return requests;
    }
    
    public List<FoodRequest> getAllPendingRequests() throws SQLException {
        List<FoodRequest> requests = new ArrayList<>();
        String sql = "SELECT r.*, i.item_name, u.full_name as recipient_name FROM requests r " +
                    "JOIN inventory i ON r.item_id = i.item_id " +
                    "JOIN users u ON r.recipient_id = u.user_id " +
                    "WHERE r.status = 'PENDING' ORDER BY r.request_date ASC";
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) requests.add(extractRequest(rs));
        }
        return requests;
    }
    
    /**
     * Approve request AND reduce inventory quantity
     */
    public boolean approveRequest(int requestId, int processedBy) throws SQLException {
        Connection conn = null;
        try {
            conn = DBConfig.getConnection();
            conn.setAutoCommit(false); // Start transaction
            
            // 1. Get request details
            String getReqSql = "SELECT item_id, quantity_requested FROM requests WHERE request_id = ?";
            int itemId = 0;
            int qtyRequested = 0;
            
            try (PreparedStatement stmt = conn.prepareStatement(getReqSql)) {
                stmt.setInt(1, requestId);
                ResultSet rs = stmt.executeQuery();
                if (rs.next()) {
                    itemId = rs.getInt("item_id");
                    qtyRequested = rs.getInt("quantity_requested");
                }
            }
            
            // 2. Check if enough stock
            String checkStockSql = "SELECT quantity FROM inventory WHERE item_id = ?";
            try (PreparedStatement stmt = conn.prepareStatement(checkStockSql)) {
                stmt.setInt(1, itemId);
                ResultSet rs = stmt.executeQuery();
                if (rs.next()) {
                    int currentQty = rs.getInt("quantity");
                    if (currentQty < qtyRequested) {
                        conn.rollback();
                        return false; // Not enough stock
                    }
                }
            }
            
            // 3. Update request status to APPROVED
            String updateReqSql = "UPDATE requests SET status = 'APPROVED', processed_by = ?, processed_date = NOW() WHERE request_id = ?";
            try (PreparedStatement stmt = conn.prepareStatement(updateReqSql)) {
                stmt.setInt(1, processedBy);
                stmt.setInt(2, requestId);
                stmt.executeUpdate();
            }
            
            // 4. Reduce inventory quantity
            String updateInvSql = "UPDATE inventory SET quantity = quantity - ?, " +
                                 "status = CASE WHEN quantity - ? <= 0 THEN 'DEPLETED' " +
                                 "WHEN quantity - ? < 10 THEN 'LOW_STOCK' ELSE 'AVAILABLE' END, " +
                                 "updated_at = NOW() WHERE item_id = ?";
            try (PreparedStatement stmt = conn.prepareStatement(updateInvSql)) {
                stmt.setInt(1, qtyRequested);
                stmt.setInt(2, qtyRequested);
                stmt.setInt(3, qtyRequested);
                stmt.setInt(4, itemId);
                stmt.executeUpdate();
            }
            
            conn.commit(); // Commit transaction
            System.out.println("✓ Request #" + requestId + " approved. " + qtyRequested + " units deducted from item #" + itemId);
            return true;
            
        } catch (SQLException e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            throw e;
        } finally {
            if (conn != null) {
                try { conn.setAutoCommit(true); conn.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        }
    }
    
    /**
     * Reject request (no inventory change)
     */
    public boolean rejectRequest(int requestId, int processedBy, String reason) throws SQLException {
        String sql = "UPDATE requests SET status = 'REJECTED', processed_by = ?, admin_notes = ?, processed_date = NOW() WHERE request_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, processedBy);
            stmt.setString(2, reason);
            stmt.setInt(3, requestId);
            return stmt.executeUpdate() > 0;
        }
    }
    
    private FoodRequest extractRequest(ResultSet rs) throws SQLException {
        FoodRequest req = new FoodRequest();
        req.setRequestId(rs.getInt("request_id"));
        req.setRecipientId(rs.getInt("recipient_id"));
        req.setRecipientName(rs.getString("recipient_name"));
        req.setItemId(rs.getInt("item_id"));
        req.setItemName(rs.getString("item_name"));
        req.setQuantityRequested(rs.getInt("quantity_requested"));
        req.setRequestDate(rs.getTimestamp("request_date"));
        req.setStatus(rs.getString("status"));
        req.setAdminNotes(rs.getString("admin_notes"));
        req.setProcessedBy(rs.getInt("processed_by"));
        req.setProcessedDate(rs.getTimestamp("processed_date"));
        return req;
    }
}