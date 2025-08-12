
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apply for Job</title>
     <!-- Ensure this path is correct -->
<style type="text/css">
    #applyforjob {
    background-color: #ffffff;
    font-family: Arial, sans-serif;
    padding: 40px;
    color: #333;
}

h2.applyforjobpage {
    text-align: center;
    color: #007bff;
}

form.apply-for {
    max-width: 500px;
    margin: auto;
    background: #f4f4f4;
    padding: 20px;
    border-radius: 10px;
}

input[type="text"],
input[type="email"],
input[type="file"] {
    width: 100%;
    padding: 10px;
    margin: 10px 0 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

input[type="submit"] {
    background-color: #007bff;
    color: #fff;
    border: none;
    padding: 12px;
    width: 100%;
    font-size: 16px;
    border-radius: 5px;
    cursor: pointer;
}

input[type="submit"]:hover {
    background-color: #0056b3;
}

.message {
    text-align: center;
    color: green;
    margin-top: 20px;
}
</style>
</head>
<body id="applyforjob">

    <h2 class="applyforjobpage">Apply for Job</h2>
    <form action="UserController" method="post" enctype="multipart/form-data" class="apply-for">
        <label class="apply-for-job" for="fullname">Full Name:</label>
        <input class="apply-for-job" type="text" name="fullname" required>

        <label class="apply-for-job" for="email">Email:</label>
        <input class="apply-for-job" type="email" name="email" required>

        <label class="apply-for-job" for="resume">Upload Resume:</label>
        <input class="apply-for-job" type="file" name="resume" accept=".pdf,.doc,.docx" required>

        <input class="apply-for-job" type="hidden" name="action" value="applyjob">
        <input class="apply-for-job" type="submit" value="Apply">
    </form>

</body>
</html>
