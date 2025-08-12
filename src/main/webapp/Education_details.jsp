<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Education Details Form</title>
    <link href="css/style.css" rel="stylesheet">
    <style type="text/css">
    body#education-page {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .education-container {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 500px;
        }

        .education-header {
            text-align: center;
            margin-bottom: 30px;
            color: #00796b;
            font-size: 24px;
            font-weight: 600;
        }

        .education-form-edn {
            display: flex;
            flex-direction: column;
        }

        .form-label-edn {
            margin-bottom: 8px;
            font-weight: 500;
            color: #333;
        }

        .form-input-edn {
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }

        .form-input:focus {
            border-color: #00796b;
            outline: none;
            box-shadow: 0 0 5px rgba(0, 121, 107, 0.5);
        }

        .submit-btn-edn {
            padding: 12px;
            background-color: #00796b;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .submit-btn:hover {
            background-color: #004d40;
        }
    </style>
</head>
<body id="education-page">
    <div class="education-container">
        <h2 class="education-header">Education Details Form</h2>

        <form action="UserController" method="POST" class="education-form-edn">
            
            <label for="degree" class="form-label-edn">Degree:</label>
            <input type="text" id="degree" name="degree" class="form-input-edn" required placeholder="e.g., B.Tech in Computer Science">

            <label for="percentage" class="form-label-edn">Percentage / CGPA:</label>
            <input type="number" id="percentage" name="percentage" class="form-input-edn" step="0.01" min="0" max="100" required placeholder="e.g., 87.5" aria-describedby="percentageHelp">
            <small id="percentageHelp" class="form-help">Enter percentage or CGPA</small>

            <label for="institution" class="form-label-edn">University / Institution:</label>
            <input type="text" id="institution" name="institution" class="form-input-edn" required placeholder="e.g., XYZ University">

            <label for="year_of_passing" class="form-label-edn">Year of Passing:</label>
            <input type="number" id="year_of_passing" name="year_of_passing" class="form-input-edn" min="1950" max="2099" required placeholder="e.g., 2024">

            <input type="hidden" name="action" value="applyEducation">    
             <input type="hidden" name="profileId" value="1" />  

            <input type="submit" value="Submit Education Details" class="submit-btn-edn">
        </form>
    </div>
</body>
</html>
