<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>LinkedIn India: Login</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Segoe+UI:wght@400;600&display=swap" rel="stylesheet">

    <!-- Animate.css for subtle animations -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #fff;
            color: #333;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .navbar {
            width: 100%;
            padding: 20px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: white;
            position: fixed;
            top: 0;
            left: 0;
            border-bottom: 1px solid #eee;
        }

        .navbar .logo {
            font-size: 26px;
            font-weight: bold;
            color: #0073b1;
        }

        .navbar .actions a {
            margin-left: 20px;
            text-decoration: none;
            font-weight: 600;
            color: #0073b1;
        }

        .container {
            margin-top: 120px;
            text-align: center;
            max-width: 500px;
            width: 90%;
            padding: 20px;
        }

        .container h1 {
            font-size: 28px;
            margin-bottom: 30px;
            line-height: 1.4;
        }

        .btn {
            width: 100%;
            padding: 12px;
            border-radius: 5px;
            margin: 10px 0;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
        }

        .btn-google {
            border: 1px solid #ccc;
            background-color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .btn-google img {
            width: 20px;
            margin-right: 10px;
        }

        .btn-google:hover {
            background-color: #f5f5f5;
        }

        .btn-email {
            background-color: white;
            border: 1px solid #000;
        }

        .btn-email:hover {
            background-color: #f5f5f5;
        }

        .policy {
            font-size: 12px;
            color: #666;
            margin-top: 20px;
            line-height: 1.6;
        }

        .policy a {
            color: #0073b1;
            text-decoration: none;
        }

        .new-user {
            margin-top: 25px;
            font-size: 14px;
        }

        .new-user a {
            font-weight: bold;
            color: #0073b1;
            text-decoration: none;
        }

        .illustration {
            margin-top: 40px;
            animation: fadeIn 2s;
        }

        .illustration img {
            max-width: 100%;
            height: auto;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>

<!-- Top Navigation -->
<div class="navbar">
    <div class="logo">TalentSync<span style="color: #0073b1;"></span></div>
    <div class="actions">
        <a href="#">Join now</a>
        <a href="#">Sign in</a>
    </div>
</div>

<!-- Main Content -->
<div class="container animate__animated animate__fadeIn">
    <h1>Welcome to your<br>professional community</h1>

    <button class="btn btn-google">
        <img src="https://cdn-icons-png.flaticon.com/512/300/300221.png" alt="Google Logo">
        Continue with Google
    </button>

    <button class="btn btn-email">Sign in with email</button>

    <div class="policy">
        By clicking Continue to join or sign in, you agree to LinkedIn’s
        <a href="#">User Agreement</a>, 
        <a href="#">Privacy Policy</a>, and 
        <a href="#">Cookie Policy</a>.
    </div>

    <div class="new-user">
        New to TalentSync? <a href="#">Join now</a>
    </div>

    <div class="illustration">
        <img src="https://cdn.dribbble.com/users/329207/screenshots/11310276/media/3b158df46b6f20e0ab4a9f0cdbd21b0d.png" alt="Illustration">
    </div>
</div>

</body>
</html>
