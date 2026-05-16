package com.squatterplatter.model;

import java.sql.Timestamp;
import java.util.List;

public class BranchCommittee {
    private int committeeId;
    private String branchName;
    private String location;
    private String contactPerson;
    private String contactEmail;
    private String contactPhone;
    private String status;
    private Timestamp createdAt;
    private int memberCount;
    private List<CommitteeMember> members;

    public BranchCommittee() {}

    // Getters and Setters
    public int getCommitteeId() { return committeeId; }
    public void setCommitteeId(int committeeId) { this.committeeId = committeeId; }

    public String getBranchName() { return branchName; }
    public void setBranchName(String branchName) { this.branchName = branchName; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getContactPerson() { return contactPerson; }
    public void setContactPerson(String contactPerson) { this.contactPerson = contactPerson; }

    public String getContactEmail() { return contactEmail; }
    public void setContactEmail(String contactEmail) { this.contactEmail = contactEmail; }

    public String getContactPhone() { return contactPhone; }
    public void setContactPhone(String contactPhone) { this.contactPhone = contactPhone; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public int getMemberCount() { return memberCount; }
    public void setMemberCount(int memberCount) { this.memberCount = memberCount; }

    public List<CommitteeMember> getMembers() { return members; }
    public void setMembers(List<CommitteeMember> members) { this.members = members; }
}