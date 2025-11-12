<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Bug Tracker</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 1200px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { color: #333; }
        .stats { display: flex; gap: 20px; margin-bottom: 20px; }
        .stat { background: #e8f5e8; padding: 15px; border-radius: 4px; flex: 1; text-align: center; }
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

        <h2>Admin Dashboard</h2>

        <% if (request.getParameter("message") != null) { %>
            <p style="color: green;"><%= request.getParameter("message") %></p>
        <% } %>

        <div class="stats">
            <div class="stat">
                <h3>Total Bugs</h3>
                <p>${totalBugs}</p>
            </div>
            <div class="stat">
                <h3>Open Bugs</h3>
                <p>${openBugs}</p>
            </div>
            <div class="stat">
                <h3>Resolved Bugs</h3>
                <p>${resolvedBugs}</p>
            </div>
        </div>

        <h3>Bug Management</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Description</th>
                <th>Status</th>
                <th>Reporter</th>
                <th>Assigned To</th>
                <th>Actions</th>
            </tr>
            <c:forEach var="bug" items="${bugs}">
                <tr>
                    <td>${bug.id}</td>
                    <td>${bug.title}</td>
                    <td>${bug.description}</td>
                    <td>${bug.status}</td>
                    <td>${bug.email}</td>
                    <td>${bug.assignedTo}</td>
                    <td>
                        <form action="assign-developer" method="post" style="display: inline;">
                            <input type="hidden" name="bugId" value="${bug.id}">
                            <select name="developerEmail" required>
                                <c:forEach var="dev" items="${developers}">
                                    <option value="${dev.email}">${dev.email}</option>
                                </c:forEach>
                            </select>
                            <button type="submit">Assign</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</body>
</html>