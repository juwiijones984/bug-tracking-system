<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard - Bug Tracker</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 800px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { color: #333; }
        .user-info { background: #e8f5e8; padding: 10px; border-radius: 4px; margin-bottom: 20px; }
        form { margin-bottom: 20px; }
        input, textarea { width: 100%; padding: 10px; margin: 5px 0; border: 1px solid #ddd; border-radius: 4px; }
        button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #45a049; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #f2f2f2; }
        .logout { text-align: right; margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logout">
            <a href="logout">Logout</a>
        </div>

        <div class="user-info">
            <h3>Welcome, ${sessionScope.email}</h3>
            <p>Role: ${sessionScope.role}</p>
        </div>

        <% if (request.getParameter("message") != null) { %>
            <p style="color: green;"><%= request.getParameter("message") %></p>
        <% } %>

        <h2>Report a Bug</h2>
        <form action="report-bug" method="post">
            <input type="text" name="title" placeholder="Bug Title" required>
            <textarea name="description" placeholder="Bug Description" rows="4" required></textarea>
            <button type="submit">Report Bug</button>
        </form>

        <h2>My Reported Bugs</h2>
        <table>
            <tr>
                <th>Title</th>
                <th>Description</th>
                <th>Status</th>
                <th>Reported At</th>
            </tr>
            <c:forEach var="bug" items="${sessionScope.userBugs}">
                <tr>
                    <td>${bug.title}</td>
                    <td>${bug.description}</td>
                    <td>${bug.status}</td>
                    <td>${bug.reportedAt}</td>
                </tr>
            </c:forEach>
        </table>

        <p><a href="buglist">View All Bugs</a></p>
    </div>
</body>
</html>