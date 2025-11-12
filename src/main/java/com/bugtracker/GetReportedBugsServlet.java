package com.bugtracker;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class GetReportedBugsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<BugReport> bugs = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM bug_reports ORDER BY reported_at DESC";
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                BugReport bug = new BugReport();
                bug.setId(rs.getInt("id"));
                bug.setTitle(rs.getString("title"));
                bug.setDescription(rs.getString("description"));
                bug.setStatus(rs.getString("status"));
                bug.setEmail(rs.getString("email"));
                bug.setReportedAt(rs.getTimestamp("reported_at"));
                bugs.add(bug);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        request.setAttribute("bugs", bugs);
        request.getRequestDispatcher("buglist.jsp").forward(request, response);
    }

    public static class BugReport {
        private int id;
        private String title;
        private String description;
        private String status;
        private String email;
        private java.sql.Timestamp reportedAt;

        // Getters and setters
        public int getId() { return id; }
        public void setId(int id) { this.id = id; }
        public String getTitle() { return title; }
        public void setTitle(String title) { this.title = title; }
        public String getDescription() { return description; }
        public void setDescription(String description) { this.description = description; }
        public String getStatus() { return status; }
        public void setStatus(String status) { this.status = status; }
        public String getEmail() { return email; }
        public void setEmail(String email) { this.email = email; }
        public java.sql.Timestamp getReportedAt() { return reportedAt; }
        public void setReportedAt(java.sql.Timestamp reportedAt) { this.reportedAt = reportedAt; }
    }
}