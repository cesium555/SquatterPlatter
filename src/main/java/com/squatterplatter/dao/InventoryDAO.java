package com.squatterplatter.dao;

import com.squatterplatter.model.InventoryItem;
import com.squatterplatter.util.DBConfig;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class InventoryDAO {
    
    /**
     * Adds a new item to inventory
     * The determineStatus() method is called to set the initial status
     */
    public boolean addItem(InventoryItem item) throws SQLException {
        String sql = "INSERT INTO inventory (category_id, item_name, quantity, unit, " +
                    "expiration_date, status) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, item.getCategoryId());
            stmt.setString(2, item.getItemName());
            stmt.setInt(3, item.getQuantity());
            stmt.setString(4, item.getUnit());
            stmt.setDate(5, item.getExpirationDate());
            stmt.setString(6, item.determineStatus());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    /**
     * Updates an existing inventory item
     * Recalculates status after update
     */
    public boolean updateItem(InventoryItem item) throws SQLException {
        String sql = "UPDATE inventory SET category_id=?, item_name=?, quantity=?, " +
                    "unit=?, expiration_date=?, status=? WHERE item_id=?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, item.getCategoryId());
            stmt.setString(2, item.getItemName());
            stmt.setInt(3, item.getQuantity());
            stmt.setString(4, item.getUnit());
            stmt.setDate(5, item.getExpirationDate());
            // Recalculate status after update
            stmt.setString(6, item.determineStatus());
            stmt.setInt(7, item.getItemId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    /**
     * Gets all inventory items
     */
    public List<InventoryItem> getAllItems() throws SQLException {
        List<InventoryItem> items = new ArrayList<>();
        String sql = "SELECT i.*, c.category_name FROM inventory i " +
                    "LEFT JOIN food_categories c ON i.category_id = c.category_id " +
                    "ORDER BY i.item_name";
        
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                items.add(extractItemFromResultSet(rs));
            }
        }
        return items;
    }
    
    /**
     * Searches inventory by keyword
     */
    public List<InventoryItem> searchItems(String keyword) throws SQLException {
        List<InventoryItem> items = new ArrayList<>();
        String sql = "SELECT i.*, c.category_name FROM inventory i " +
                    "LEFT JOIN food_categories c ON i.category_id = c.category_id " +
                    "WHERE i.item_name LIKE ? OR c.category_name LIKE ? " +
                    "ORDER BY i.item_name";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + keyword + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    items.add(extractItemFromResultSet(rs));
                }
            }
        }
        return items;
    }
    
    /**
     * Gets a single item by ID
     */
    public InventoryItem getItemById(int itemId) throws SQLException {
        String sql = "SELECT i.*, c.category_name FROM inventory i " +
                    "LEFT JOIN food_categories c ON i.category_id = c.category_id " +
                    "WHERE i.item_id = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, itemId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return extractItemFromResultSet(rs);
                }
            }
        }
        return null;
    }
    
    /**
     * Gets items with low stock
     */
    public List<InventoryItem> getLowStockItems() throws SQLException {
        List<InventoryItem> items = new ArrayList<>();
        String sql = "SELECT i.*, c.category_name FROM inventory i " +
                    "LEFT JOIN food_categories c ON i.category_id = c.category_id " +
                    "WHERE i.quantity < 10 AND i.status != 'EXPIRED' " +
                    "ORDER BY i.quantity ASC";
        
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                items.add(extractItemFromResultSet(rs));
            }
        }
        return items;
    }
    
    /**
     * Deletes an item from inventory
     */
    public boolean deleteItem(int itemId) throws SQLException {
        String sql = "DELETE FROM inventory WHERE item_id = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, itemId);
            return stmt.executeUpdate() > 0;
        }
    }
    
    /**
     * Gets total meals count
     */
    public int getTotalMealsShared() throws SQLException {
        String sql = "SELECT COALESCE(SUM(quantity), 0) as total FROM inventory WHERE status IN ('AVAILABLE', 'LOW_STOCK')";
        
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
     * Gets total item count
     */
    public int getTotalItemCount() throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM inventory";
        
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
     * Gets low stock count
     */
    public int getLowStockCount() throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM inventory WHERE quantity < 10 AND status != 'EXPIRED'";
        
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
     * Extracts InventoryItem from ResultSet
     */
    private InventoryItem extractItemFromResultSet(ResultSet rs) throws SQLException {
        InventoryItem item = new InventoryItem();
        item.setItemId(rs.getInt("item_id"));
        item.setCategoryId(rs.getInt("category_id"));
        item.setCategoryName(rs.getString("category_name"));
        item.setItemName(rs.getString("item_name"));
        item.setQuantity(rs.getInt("quantity"));
        item.setUnit(rs.getString("unit"));
        item.setExpirationDate(rs.getDate("expiration_date"));
        item.setStatus(rs.getString("status"));
        item.setCreatedAt(rs.getTimestamp("created_at"));
        item.setUpdatedAt(rs.getTimestamp("updated_at"));
        return item;
    }
    
    
}