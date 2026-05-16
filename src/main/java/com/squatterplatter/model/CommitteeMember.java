package com.squatterplatter.model;

import java.sql.Timestamp;

public class CommitteeMember {
    private int memberId;
    private int committeeId;
    private int userId;
    private String userName;
    private String role;
    private Timestamp joinedDate;
    private String status;

    public CommitteeMember() {}

    // Getters and Setters
    public int getMemberId() { return memberId; }
    public void setMemberId(int memberId) { this.memberId = memberId; }

    public int getCommitteeId() { return committeeId; }
    public void setCommitteeId(int committeeId) { this.committeeId = committeeId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public Timestamp getJoinedDate() { return joinedDate; }
    public void setJoinedDate(Timestamp joinedDate) { this.joinedDate = joinedDate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}