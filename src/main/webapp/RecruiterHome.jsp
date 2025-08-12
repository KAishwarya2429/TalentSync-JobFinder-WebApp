<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>User Profile | TalentSync</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />

  <style>
    body {
      background-color: #fff;
      color: #333;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .profile-container {
      max-width: 700px;
      margin: 2rem 2rem;
      padding: 2rem;
      background-color: #f9f9f9;
      box-shadow: 0 0 15px rgba(0, 0, 0, 0.05);
      border-radius: 8px;
      text-align: left;
    }

    .profile-picture {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      border: 3px solid #0A66C2;
      margin-bottom: 1rem;
    }

    .navbar-brand {
      font-family: 'Montserrat', sans-serif;
      font-weight: 700;
      font-size: 32px;
      color: #0A66C2;
      letter-spacing: 1px;
      transition: color 0.3s ease;
      user-select: none;
    }

    .navbar-brand:hover {
      color: #084d9e;
      text-decoration: none;
    }

    .form-control:focus {
      box-shadow: 0 0 6px rgba(10, 102, 194, 0.5);
      border-color: #0A66C2;
      outline: none;
    }

    .nav-link {
      color: #444 !important;
      font-weight: 600;
      font-size: 0.9rem;
      transition: color 0.3s ease;
      user-select: none;
    }

    .nav-link:hover {
      color: #0A66C2 !important;
      text-decoration: none;
    }

    .nav-link i {
      font-size: 1.5rem;
      margin-bottom: 4px;
      line-height: 1;
    }

    .nav-link img {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      border: 2px solid #0A66C2;
      object-fit: cover;
      margin-bottom: 4px;
    }

    .dropdown-menu {
      min-width: 160px;
      font-size: 0.9rem;
      border-radius: 8px;
      padding: 0.5rem 0;
    }

    .dropdown-item {
      font-size: 14px;
      padding: 0.5rem 1rem;
      transition: background 0.2s ease;
    }

    .dropdown-item:hover {
      background-color: #f3f2ef;
    }

    .me-profile-pic {
      width: 30px;
      height: 30px;
      border-radius: 50%;
      object-fit: cover;
      border: 2px solid #0A66C2;
      margin-bottom: 2px;
    }

    .me-label {
      font-size: 12px;
      color: #444;
      font-weight: 500;
      margin-top: -4px;
    }
    
  </style>
</head>

<body>
  <nav class="navbar navbar-expand-lg sticky-top" style="background-color: #fff; box-shadow: 0 2px 4px rgb(0 0 0/ 0.1);">
    <div class="container-fluid">
      <a class="navbar-brand d-flex align-items-center" href="#">TalentSync</a>

      <form class="d-none d-md-flex flex-grow-1 mx-4" role="search" style="max-width: 600px;">
        <div class="input-group w-100">
          <span class="input-group-text bg-white border border-end-0" id="search-icon" style="color: #0A66C2;">
            <i class="bi bi-search" style="font-size: 1.2rem;"></i>
          </span>
          <input type="search" class="form-control border-start-0" placeholder="Search for jobs, people..."
            aria-label="Search" aria-describedby="search-icon"
            style="border-radius: 20px; height: 40px; font-size: 0.9rem;" />
        </div>
      </form>

      <ul class="navbar-nav ms-auto d-flex align-items-center gap-4" style="font-size: 0.9rem; font-weight: 600; color: #444;">
        <li class="nav-item text-center">
          <a class="nav-link d-flex flex-column align-items-center" href="Home.jsp">
            <i class="bi bi-house-door-fill"></i><span>Home</span>
          </a>
        </li>
        <li class="nav-item text-center">
          <a class="nav-link d-flex flex-column align-items-center" href="Mynetwork.jsp">
            <i class="bi bi-people-fill"></i><span>My Network</span>
          </a>
        </li>
        <li class="nav-item text-center">
          <a class="nav-link d-flex flex-column align-items-center" href="Myjobs.jsp">
            <i class="bi bi-briefcase-fill"></i><span>Jobs</span>
          </a>
        </li>
        <li class="nav-item text-center">
          <a class="nav-link d-flex flex-column align-items-center" href="Messaging.jsp">
            <i class="bi bi-chat-dots-fill"></i><span>Messaging</span>
          </a>
        </li>
        <li class="nav-item text-center">
          <a class="nav-link d-flex flex-column align-items-center" href="Notifications.jsp">
            <i class="bi bi-bell-fill"></i><span>Notifications</span>
          </a>
        </li>

        <!-- Recruiter Dropdown -->
   <li class="nav-item dropdown recruiter-menu">
  <a class="nav-link dropdown-toggle d-flex flex-column align-items-center"
     href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
    <i class="bi bi-person-badge-fill recruiter-icon"></i>
    <span class="me-label">Recruiter</span>
  </a>
  <ul class="dropdown-menu dropdown-menu-end text-center shadow-sm">
    <li><a class="dropdown-item" href="recruiter_dashboard.jsp">Dashboard</a></li>
    <li><a class="dropdown-item" href="RecruiterPost.jsp">Post a Job</a></li>
    <li><a class="dropdown-item" href="ManageJobs.jsp">Manage Jobs</a></li>
    <li><a class="dropdown-item" href="RecruiterProfile.jsp">Recruiter Profile</a></li>
  </ul>
</li>
   
       

        <!-- Me Dropdown -->
        <li class="nav-item dropdown me-menu">
          <a class="nav-link dropdown-toggle d-flex flex-column align-items-center" href="#" role="button"
            data-bs-toggle="dropdown" aria-expanded="false">
            <img src="uploads/aishuprofile1.jpg" alt="Me" class="me-profile-pic" />
            <span class="me-label">Me</span>
          </a>
          <ul class="dropdown-menu dropdown-menu-end text-center shadow-sm">
            <li><a class="dropdown-item" href="Profile.jsp">View Profile</a></li>
            <li><a class="dropdown-item" href="Settings.jsp">Settings</a></li>
            <li><hr class="dropdown-divider" /></li>
            <li><a class="dropdown-item text-danger" href="Logout.jsp">Logout</a></li>
          </ul>
        </li>
      </ul>
    </div>
  </nav>

  <!-- Add any body content here if needed -->
  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
