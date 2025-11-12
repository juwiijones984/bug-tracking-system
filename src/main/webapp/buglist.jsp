<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Bugs - Bug Tracker</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 1000px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { color: #333; }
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

        <h2>All Reported Bugs</h2>
        <table>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Description</th>
                <th>Status</th>
                <th>Reporter</th>
                <th>Reported At</th>
            </tr>
            <c:forEach var="bug" items="${bugs}">
                <tr>
                    <td>${bug.id}</td>
                    <td>${bug.title}</td>
                    <td>${bug.description}</td>
                    <td>${bug.status}</td>
                    <td>${bug.email}</td>
                    <td>${bug.reportedAt}</td>
                </tr>
            </c:forEach>
        </table>

        <p><a href="user.jsp">Back to Dashboard</a></p>
    </div>
</body>
</html>