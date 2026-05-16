package com.squatterplatter.dao;

import com.squatterplatter.model.BranchCommittee;
import com.squatterplatter.model.CommitteeMember;
import com.squatterplatter.util.DBConfig;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CommitteeDAO {
    
    /**
     * Get all active branches with member counts
     */
    public List<BranchCommittee> getAllBranches() throws SQLException {
        List<BranchCommittee> branches = new ArrayList<>();
        String sql = "SELECT * FROM branch_committees WHERE status = 'ACTIVE' ORDER BY branch_name";
        
        // Use separate connection for this query
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                BranchCommittee branch = new BranchCommittee();
                branch.setCommitteeId(rs.getInt("committee_id"));
                branch.setBranchName(rs.getString("branch_name"));
                branch.setLocation(rs.getString("location"));
                branch.setContactPerson(rs.getString("contact_person"));
                branch.setContactEmail(rs.getString("contact_email"));
                branch.setContactPhone(rs.getString("contact_phone"));
                branch.setStatus(rs.getString("status"));
                branch.setCreatedAt(rs.getTimestamp("created_at"));
                
                branches.add(branch);
            }
        }
        
        // Get member counts in separate queries to avoid ResultSet conflicts
        for (BranchCommittee branch : branches) {
            int count = getMemberCount(branch.getCommitteeId());
            branch.setMemberCount(count);
            branch.setMembers(getMembersByBranch(branch.getCommitteeId()));
        }
        
        return branches;
    }
    
    /**
     * Get member count for a branch - uses its own connection
     */
    public int getMemberCount(int committeeId) throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM committee_members WHERE committee_id = ? AND status = 'ACTIVE'";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, committeeId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count");
                }
            }
        }
        return 0;
    }
    
    /**
     * Get members for a specific branch - uses its own connection
     */
    public List<CommitteeMember> getMembersByBranch(int committeeId) throws SQLException {
        List<CommitteeMember> members = new ArrayList<>();
        String sql = "SELECT cm.*, u.full_name, u.email FROM committee_members cm " +
                    "JOIN users u ON cm.user_id = u.user_id " +
                    "WHERE cm.committee_id = ? AND cm.status = 'ACTIVE'";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, committeeId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    CommitteeMember member = new CommitteeMember();
                    member.setMemberId(rs.getInt("member_id"));
                    member.setCommitteeId(rs.getInt("committee_id"));
                    member.setUserId(rs.getInt("user_id"));
                    member.setUserName(rs.getString("full_name"));
                    member.setRole(rs.getString("role"));
                    member.setJoinedDate(rs.getTimestamp("joined_date"));
                    member.setStatus(rs.getString("status"));
                    members.add(member);
                }
            }
        }
        return members;
    }
    
    /**
     * Add a new branch
     */
    public boolean addBranch(BranchCommittee branch) throws SQLException {
        String sql = "INSERT INTO branch_committees (branch_name, location, contact_person, " +
                    "contact_email, contact_phone) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, branch.getBranchName());
            stmt.setString(2, branch.getLocation());
            stmt.setString(3, branch.getContactPerson());
            stmt.setString(4, branch.getContactEmail());
            stmt.setString(5, branch.getContactPhone());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    /**
     * Add a member to a branch committee
     */
    public boolean addMember(CommitteeMember member) throws SQLException {
        String sql = "INSERT INTO committee_members (committee_id, user_id, role) VALUES (?, ?, ?)";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, member.getCommitteeId());
            stmt.setInt(2, member.getUserId());
            stmt.setString(3, member.getRole());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    /**
     * Remove a member from a branch committee
     */
    public boolean removeMember(int memberId) throws SQLException {
        String sql = "UPDATE committee_members SET status = 'INACTIVE' WHERE member_id = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, memberId);
            return stmt.executeUpdate() > 0;
        }
    }
    
    /**
     * Update branch information
     */
    public boolean updateBranch(BranchCommittee branch) throws SQLException {
        String sql = "UPDATE branch_committees SET branch_name=?, location=?, contact_person=?, " +
                    "contact_email=?, contact_phone=?, status=? WHERE committee_id=?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, branch.getBranchName());
            stmt.setString(2, branch.getLocation());
            stmt.setString(3, branch.getContactPerson());
            stmt.setString(4, branch.getContactEmail());
            stmt.setString(5, branch.getContactPhone());
            stmt.setString(6, branch.getStatus());
            stmt.setInt(7, branch.getCommitteeId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    /**
     * Delete a branch (set as inactive)
     */
    public boolean deleteBranch(int committeeId) throws SQLException {
        String sql = "UPDATE branch_committees SET status = 'INACTIVE' WHERE committee_id = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, committeeId);
            return stmt.executeUpdate() > 0;
        }
    }
}