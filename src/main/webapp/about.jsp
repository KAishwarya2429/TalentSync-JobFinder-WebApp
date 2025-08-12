<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>About Us | TalentSync</title>
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f7fa;
            color: #343a40;
        }
        .hero {
            background: url('https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1470&q=80') center center/cover no-repeat;
            height: 50vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            text-align: center;
            padding: 0 1rem;
            box-shadow: inset 0 0 0 2000px rgba(0, 0, 0, 0.45);
        }
        .hero h1 {
            font-weight: 700;
            font-size: 3rem;
            text-shadow: 0 2px 6px rgba(0,0,0,0.7);
        }
        .container {
            margin-top: 3rem;
            margin-bottom: 3rem;
        }
        .section-title {
            font-weight: 600;
            margin-bottom: 1.5rem;
            position: relative;
            display: inline-block;
        }
        .section-title::after {
            content: "";
            display: block;
            width: 50px;
            height: 3px;
            background-color: #0a66c2;
            position: absolute;
            bottom: -8px;
            left: 0;
            border-radius: 2px;
        }
        .feature-icon {
            font-size: 2.5rem;
            color: #0a66c2;
            margin-bottom: 1rem;
        }
        .feature {
            background-color: white;
            border-radius: 12px;
            padding: 2rem 1.5rem;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            transition: transform 0.3s ease;
            height: 100%;
            text-align: center;
        }
        .feature:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(10, 102, 194, 0.2);
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
    <div class="container">
        <a class="navbar-brand fw-bold text-primary" href="home.jsp">TalentSync</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarContent">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                <li class="nav-item mx-2"><a class="nav-link" href="home.jsp">Home</a></li>
                <li class="nav-item mx-2"><a class="nav-link" href="careers.jsp">Careers</a></li>
                <li class="nav-item mx-2"><a class="nav-link active fw-bold" href="about.jsp">About Us</a></li>
                <li class="nav-item mx-2"><a class="nav-link" href="contact.jsp">Contact</a></li>
                <li class="nav-item mx-2"><a class="nav-link" href="profile.jsp">Profile</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero">
    <div>
        <h1>About TalentSync</h1>
        <p class="lead mt-3">Connecting Talent with Opportunity, Seamlessly</p>
    </div>
</section>

<!-- About Content -->
<div class="container">
    <div class="row mb-5">
        <div class="col-lg-6 d-flex align-items-center">
            <img src="https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=800&q=80" alt="Team Collaboration" class="img-fluid rounded shadow-sm" />
        </div>
        <div class="col-lg-6">
            <h2 class="section-title">Our Mission</h2>
            <p>
                At TalentSync, our mission is to empower job seekers and recruiters by providing a smart, intuitive, and
                trustworthy platform that simplifies the hiring process. We believe everyone deserves the right opportunity,
                and our technology bridges the gap between talent and companies worldwide.
            </p>
            <p>
                From personalized job recommendations to advanced networking tools, we equip users to build meaningful
                career paths and find their best professional fit.
            </p>
        </div>
    </div>

    <div class="row mb-5">
        <div class="col-lg-6 order-lg-2 d-flex align-items-center">
            <img src="https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=800&q=80" alt="Professional Growth" class="img-fluid rounded shadow-sm" />
        </div>
        <div class="col-lg-6 order-lg-1">
            <h2 class="section-title">Our Vision</h2>
            <p>
                We envision a world where career growth is accessible to all, driven by technology that understands and
                nurtures potential. TalentSync aims to be the most reliable platform where professionals and organizations
                come together to innovate, grow, and succeed.
            </p>
            <p>
                By focusing on continuous improvement and user experience, we strive to make job searching less stressful,
                more efficient, and ultimately more successful.
            </p>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-md-4">
            <div class="feature">
                <i class="bi bi-search feature-icon"></i>
                <h5>Smart Job Matching</h5>
                <p>Advanced algorithms connect you with jobs tailored to your skills and goals, maximizing your chances of success.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="feature">
                <i class="bi bi-people feature-icon"></i>
                <h5>Networking Made Easy</h5>
                <p>Build valuable connections with professionals and recruiters to unlock new career opportunities.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="feature">
                <i class="bi bi-graph-up-arrow feature-icon"></i>
                <h5>Career Growth Insights</h5>
                <p>Access expert advice, learning resources, and trends that help you grow professionally and stay ahead.</p>
            </div>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="bg-light text-center py-4 mt-5">
    <div class="container">
        <p class="mb-0">&copy; 2025 TalentSync. All rights reserved.</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
