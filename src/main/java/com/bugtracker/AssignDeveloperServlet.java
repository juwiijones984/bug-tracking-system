package com.bugtracker;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class AssignDeveloperServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int bugId = Integer.parseInt(request.getParameter("bugId"));
        String developerEmail = request.getParameter("developerEmail");

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO assignments (bug_id, developer_email) VALUES (?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, bugId);
            stmt.setString(2, developerEmail);
            stmt.executeUpdate();

            response.sendRedirect("admin_dashboard.jsp?message=Developer assigned successfully");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}