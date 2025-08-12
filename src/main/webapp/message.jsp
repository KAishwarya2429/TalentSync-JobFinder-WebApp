<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Contact Us</title>
    <style>
        body {
            font-family: Arial;
            padding: 30px;
        }
        form {
            width: 400px;
            margin: auto;
        }
        input, textarea, select {
            width: 100%;
            margin-bottom: 15px;
            padding: 8px;
        }
        input[type=submit] {
            background-color: #007bff;
            color: white;
            border: none;
        }
    </style>
</head>
<body>
<h2>Contact Us</h2>
<form action="RecruiterController?action=saveMessage" method="post">
    <label>Name:</label>
    <input type="text" name="name" required />

    <label>Email:</label>
    <input type="email" name="email" required />

    <label>Subject:</label>
    <input type="text" name="subject" required />

    <label>Message:</label>
    <textarea name="message" rows="5" required></textarea>

    <input type="submit" value="Send Message" />
</form>
</body>
</html>
