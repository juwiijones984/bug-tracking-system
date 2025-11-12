<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Developer Dashboard - Bug Tracker</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 1000px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { color: #333; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #f2f2f2; }
        .logout { text-align: right; margin-bottom: 20px; }
        form { display: inline; }
        select { padding: 5px; }
        button { background-color: #4CAF50; color: white; padding: 5px 10px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logout">
            <a href="logout">Logout</a>
        </div>

        <h2>Developer Dashboard</h2>
        <p>Welcome, ${sessionScope.email}</p>

        <% if (request.getParameter("message") != null) { %>
            <p style="color: green;"><%= request.getParameter("message") %></p>
        <% } %>

        <h3>My Assigned Bugs</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Description</th>
                <th>Reporter</th>
                <th>Status</th>
                <th>Update Status</th>
            </tr>
            <c:forEach var="bug" items="${assignedBugs}">
                <tr>
                    <td>${bug.id}</td>
                    <td>${bug.title}</td>
                    <td>${bug.description}</td>
                    <td>${bug.email}</td>
                    <td>${bug.status}</td>
                    <td>
                        <form action="update-status" method="post" style="display: inline;">
                            <input type="hidden" name="bugId" value="${bug.id}">
                            <select name="status" required>
                                <option value="Open" ${bug.status == 'Open' ? 'selected' : ''}>Open</option>
                                <option value="In Progress" ${bug.status == 'In Progress' ? 'selected' : ''}>In Progress</option>
                                <option value="Resolved" ${bug.status == 'Resolved' ? 'selected' : ''}>Resolved</option>
                            </select>
                            <button type="submit">Update</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</body>
</html>