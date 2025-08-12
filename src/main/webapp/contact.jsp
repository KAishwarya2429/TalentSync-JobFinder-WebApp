<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Contact Us - JobFinder</title>
  <!-- Bootstrap CSS -->
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
  <!-- Animate.css -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
  <style>
    body {
      background: #f4f7fa;
      font-family: 'Segoe UI', sans-serif;
    }
    .contact-section {
      padding: 60px 0;
    }
    .form-container {
      background: #ffffff;
      border-radius: 12px;
      padding: 40px;
      box-shadow: 0 0 15px rgba(0,0,0,0.1);
    }
    .form-title {
      font-size: 2rem;
      font-weight: 600;
      color: #333;
    }
    .btn-custom {
      background-color: #007bff;
      border: none;
    }
    .btn-custom:hover {
      background-color: #0056b3;
    }
    .img-fluid {
      max-height: 300px;
    }
  </style>
</head>
<body>
<div class="container contact-section">
  <div class="row align-items-center">
    <div class="col-md-6 animate__animated animate__fadeInLeft">
      <div class="form-container">
        <h2 class="form-title mb-4">Contact Us</h2>
        <form action="UserController" method="post">
        <input type="hidden" name="action" value="contact" />
          <div class="form-group">
            <label for="name">Full Name</label>
            <input type="text" name="name" id="name" class="form-control" required />
          </div>
          <div class="form-group">
            <label for="email">Email Address</label>
            <input type="email" name="email" id="email" class="form-control" required />
          </div>
          <div class="form-group">
            <label for="message">Your Message</label>
            <textarea name="message" id="message" rows="4" class="form-control" required></textarea>
          </div>
          <button type="submit" class="btn btn-custom text-white mt-3">Send Message</button>
        </form>
      </div>
    </div>
    <div class="col-md-6 text-center animate__animated animate__fadeInRight">
    <img
        src="https://cdn-icons-png.flaticon.com/512/2620/2620611.png"
        alt="Team Support"
        class="img-fluid rounded animate__animated animate__fadeInRight"
        loading="lazy"
        width="320"
        height="320"
     />
    </div>
  </div>
</div>
</body>
</html>
