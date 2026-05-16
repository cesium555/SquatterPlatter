package com.squatterplatter.controller.admin;

import com.squatterplatter.dao.CommitteeDAO;
import com.squatterplatter.dao.UserDAO;
import com.squatterplatter.model.BranchCommittee;
import com.squatterplatter.model.CommitteeMember;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/admin/branch-committee")
public class BranchCommitteeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        
        try {
            CommitteeDAO committeeDAO = new CommitteeDAO();
            UserDAO userDAO = new UserDAO();
            
            // Get all branches from database
            List<BranchCommittee> branches = committeeDAO.getAllBranches();
            
            // Get available users for assignment
            request.setAttribute("branches", branches);
            request.setAttribute("availableUsers", userDAO.getAllUsers());
            request.setAttribute("totalBranches", branches.size());
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading branch data: " + e.getMessage());
        }
        
        request.getRequestDispatcher("/WEB-INF/pages/admin/branch-committee.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            CommitteeDAO committeeDAO = new CommitteeDAO();
            
            if ("add".equals(action)) {
                BranchCommittee branch = new BranchCommittee();
                branch.setBranchName(request.getParameter("branchName"));
                branch.setLocation(request.getParameter("location"));
                branch.setContactPerson(request.getParameter("contactPerson"));
                branch.setContactEmail(request.getParameter("contactEmail"));
                branch.setContactPhone(request.getParameter("contactPhone"));
                
                if (committeeDAO.addBranch(branch)) {
                    request.setAttribute("success", "Branch added successfully!");
                } else {
                    request.setAttribute("error", "Failed to add branch");
                }
                
            } else if ("addMember".equals(action)) {
                CommitteeMember member = new CommitteeMember();
                member.setCommitteeId(Integer.parseInt(request.getParameter("committeeId")));
                member.setUserId(Integer.parseInt(request.getParameter("userId")));
                member.setRole(request.getParameter("role"));
                
                if (committeeDAO.addMember(member)) {
                    request.setAttribute("success", "Member assigned successfully!");
                } else {
                    request.setAttribute("error", "Failed to assign member");
                }
                
            } else if ("removeMember".equals(action)) {
                int memberId = Integer.parseInt(request.getParameter("memberId"));
                
                if (committeeDAO.removeMember(memberId)) {
                    request.setAttribute("success", "Member removed successfully!");
                } else {
                    request.setAttribute("error", "Failed to remove member");
                }
                
            } else if ("delete".equals(action)) {
                int committeeId = Integer.parseInt(request.getParameter("committeeId"));
                
                if (committeeDAO.deleteBranch(committeeId)) {
                    request.setAttribute("success", "Branch deleted successfully!");
                } else {
                    request.setAttribute("error", "Failed to delete branch");
                }
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid input format");
        }
        
        doGet(request, response);
    }
}