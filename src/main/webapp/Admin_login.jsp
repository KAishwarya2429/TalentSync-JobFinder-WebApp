<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: #f3f2ef; /* LinkedIn's light background */
        height: 100vh;
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    form {
        background-color: #fff;
        padding: 30px 40px;
        border-radius: 8px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        width: 320px;
        text-align: center;
    }
    h2 {
        margin-bottom: 20px;
        color: #283e4a; /* LinkedIn dark text */
    }
    input[type="text"], input[type="password"] {
        width: 100%;
        padding: 10px;
        margin: 8px 0;
        border: 1px solid #ccc;
        border-radius: 4px;
        outline: none;
        font-size: 14px;
        transition: border 0.3s;
    }
    input[type="text"]:focus, input[type="password"]:focus {
        border-color: #0a66c2; /* LinkedIn blue */
    }
    button {
        background-color: #0a66c2; /* LinkedIn primary blue */
        color: #fff;
        border: none;
        padding: 10px;
        width: 100%;
        border-radius: 20px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: background 0.3s;
    }
    button:hover {
        background-color: #004182; /* LinkedIn dark blue hover */
    }
</style>
</head>
<body>
    <form action="AdminLoginServlet" method="post">
        <h2>Admin Login</h2>
        <input type="text" name="username" placeholder="Username" required><br>
        <input type="password" name="password" placeholder="Password" required><br>
        <button type="submit">Sign in</button>
    </form>
</body>
</html>
