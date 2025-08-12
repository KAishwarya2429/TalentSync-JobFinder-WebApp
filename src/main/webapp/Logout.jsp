<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Invalidate the current session to logout the user
    session.invalidate();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Logging Out...</title>
    <meta http-equiv="refresh" content="3; URL=Settings.jsp" />
    <style>
        :root {
            --linkedin-blue: #0a66c2;
            --linkedin-bg: #f3f6f8;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            background-color: var(--linkedin-bg);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            animation: fadeIn 1.5s ease-in;
        }

        .message-box {
            background-color: white;
            padding: 40px 50px;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            text-align: center;
            position: relative;
        }

        .message-box p {
            margin: 12px 0;
            font-size: 18px;
            color: var(--linkedin-blue);
        }

        .loader {
            margin: 0 auto 15px;
            border: 6px solid #f3f3f3;
            border-top: 6px solid var(--linkedin-blue);
            border-radius: 50%;
            width: 50px;
            height: 50px;
            animation: spin 1.2s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg);}
            100% { transform: rotate(360deg);}
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.9);}
            to { opacity: 1; transform: scale(1);}
        }
    </style>
</head>
<body>
    <div class="message-box">
        <div class="loader"></div>
        <p>You have been logged out successfully.</p>
        <p>Redirecting to Settings...</p>
    </div>
</body>
</html>
