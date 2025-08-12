<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>JobFinder - Welcome</title>
    <link rel="stylesheet" href="css/style.css"><!-- if needed, else you can remove -->

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body, html {
            height: 100%;
            font-family: 'Arial', sans-serif;
            background-color: #f4f4f4;
        }

        #welcome-container {
            position: relative;
            height: 100%;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
            background: #0A66C2; /* LinkedIn blue */
            color: white;
        }

        #overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.3);
            animation: fadeInOverlay 2s ease-in-out;
        }

        #welcome-content {
            position: relative;
            text-align: center;
            z-index: 1;
            opacity: 0;
            animation: fadeInText 2s ease-in-out forwards;
        }

        .app-title {
            font-size: 3em;
            font-weight: bold;
            margin-bottom: 10px;
            animation: scaleText 2s ease-out forwards;
        }

        .tagline {
            font-size: 1.5em;
            margin-bottom: 30px;
            font-weight: 300;
            animation: fadeInText 2.5s ease-out forwards;
        }

        @keyframes fadeInOverlay {
            0% {
                opacity: 0;
            }
            100% {
                opacity: 1;
            }
        }

        @keyframes fadeInText {
            0% {
                opacity: 0;
                transform: translateY(20px);
            }
            100% {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes scaleText {
            0% {
                transform: scale(0.8);
                opacity: 0;
            }
            100% {
                transform: scale(1);
                opacity: 1;
            }
        }
    </style>
</head>
<body>

    <div id="welcome-container">
        <div id="overlay"></div>
        <div id="welcome-content">
            <h1 class="app-title">TalentSync</h1>
            <p class="tagline">Connecting you with your next opportunity</p>
        </div>
    </div>

    <script>
        // Redirect to Home.jsp after 4 seconds
        setTimeout(function () {
            window.location.href = 'Login.jsp';
        }, 4000);
    </script>

</body>
</html>
