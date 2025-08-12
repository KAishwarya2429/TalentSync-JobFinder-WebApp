<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Interview Schedule Confirmation</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f9f9f9;
            padding: 30px;
        }

        .container {
            max-width: 600px;
            margin: auto;
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #2e8b57;
        }

        .message {
            font-size: 18px;
            padding: 10px;
            background-color: #e6f9e6;
            color: #2d702d;
            border: 1px solid #c1f0c1;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .error {
            background-color: #ffe6e6;
            color: #b30000;
            border: 1px solid #ffcccc;
        }

        .btn {
            display: inline-block;
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            margin-top: 20px;
        }

        .btn:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>

    <div class="container">
        <h2>Interview Scheduling Result</h2>

        <c:choose>
            <c:when test="${message != null}">
                <div class="message ${message.startsWith('❌') || message.startsWith('⚠️') ? 'error' : ''}">
                    ${message}
                </div>
            </c:when>
            <c:otherwise>
                <div class="message error">No message available.</div>
            </c:otherwise>
        </c:choose>

        <a href="scheduleform.jsp" class="btn">🔙 Back to Schedule Form</a>
    </div>

</body>
</html>
