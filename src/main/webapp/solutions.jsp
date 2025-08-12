<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>TalentSync Solutions | Professional Network</title>
    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />
    <!-- FontAwesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f8f9fa;
            color: #333;
        }
        .navbar {
            background-color: #283e4a;
        }
        .navbar-brand, .nav-link {
            color: #fff !important;
        }
        .page-header {
            padding: 80px 0 50px;
            background: linear-gradient(90deg, #0a66c2 0%, #004182 100%);
            color: #fff;
            text-align: center;
            margin-bottom: 40px;
        }
        .page-header h1 {
            font-weight: 700;
            font-size: 3rem;
            margin-bottom: 10px;
        }
        .page-header p {
            font-size: 1.2rem;
            font-weight: 300;
            letter-spacing: 0.05em;
        }
        .card {
            border: none;
            border-radius: 12px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            box-shadow: 0 2px 8px rgb(0 0 0 / 0.1);
        }
        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 10px 20px rgb(0 0 0 / 0.15);
        }
        .card-img-top {
            border-radius: 12px 12px 0 0;
            height: 200px;
            object-fit: cover;
        }
        .card-body h5 {
            font-weight: 600;
            font-size: 1.25rem;
            color: #0a66c2;
        }
        .card-body p {
            color: #555;
            font-size: 0.95rem;
        }
        .btn-primary {
            background-color: #0a66c2;
            border: none;
            font-weight: 600;
            padding: 10px 25px;
            border-radius: 50px;
            transition: background-color 0.3s ease;
        }
        .btn-primary:hover {
            background-color: #004182;
        }
        footer {
            background: #283e4a;
            color: #ccc;
            padding: 25px 0;
            text-align: center;
            margin-top: 60px;
            font-size: 0.9rem;
        }
        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 2rem;
            }
            .card-img-top {
                height: 150px;
            }
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="#">TalentSync</a>
        <button class="navbar-toggler" type="button" data-toggle="collapse"
            data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false"
            aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"><i class="fas fa-bars" style="color:#fff;"></i></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ml-auto">
                <li class="nav-item"><a class="nav-link" href="#">Home</a></li>
                <li class="nav-item active"><a class="nav-link" href="#">Solutions</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Messages</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Profile</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Header Section -->
<section class="page-header">
    <div class="container">
        <h1>Innovative Solutions for Your Career Growth</h1>
        <p>Empower your professional journey with TalentSync's smart tools and services</p>
    </div>
</section>

<!-- Solutions Section -->
<section class="container">
    <div class="row">
        <!-- Solution 1 -->
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm">
                <img
                    src="https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=600&q=80"
                    class="card-img-top" alt="Job Matching">
                <div class="card-body">
                    <h5 class="card-title">Smart Job Matching</h5>
                    <p class="card-text">Leverage AI-powered algorithms to find the best job opportunities tailored to your skills and preferences.</p>
                    <a href="#" class="btn btn-primary">Explore Jobs</a>
                </div>
            </div>
        </div>
        <!-- Solution 2 -->
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm">
                <img
                    src="https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=600&q=80"
                    class="card-img-top" alt="Skill Development">
                <div class="card-body">
                    <h5 class="card-title">Skill Development</h5>
                    <p class="card-text">Access curated courses and certifications to upgrade your skills and stand out in the competitive job market.</p>
                    <a href="#" class="btn btn-primary">Start Learning</a>
                </div>
            </div>
        </div>
        <!-- Solution 3 -->
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm">
                <img
                    src="https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&w=600&q=80"
                    class="card-img-top" alt="Networking Opportunities">
                <div class="card-body">
                    <h5 class="card-title">Networking Opportunities</h5>
                    <p class="card-text">Connect with professionals and industry leaders to expand your network and uncover new career paths.</p>
                    <a href="#" class="btn btn-primary">Connect Now</a>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <!-- Solution 4 -->
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm">
                <img
                    src="https://images.unsplash.com/photo-1532619675605-9a3b5d232d0a?auto=format&fit=crop&w=600&q=80"
                    class="card-img-top" alt="Interview Preparation">
                <div class="card-body">
                    <h5 class="card-title">Interview Preparation</h5>
                    <p class="card-text">Prepare with mock interviews, tips, and personalized feedback to boost your confidence and success rate.</p>
                    <a href="#" class="btn btn-primary">Get Ready</a>
                </div>
            </div>
        </div>
        <!-- Solution 5 -->
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm">
                <img
                    src="https://images.unsplash.com/photo-1498075702571-ecb018f3752e?auto=format&fit=crop&w=600&q=80"
                    class="card-img-top" alt="Career Insights">
                <div class="card-body">
                    <h5 class="card-title">Career Insights</h5>
                    <p class="card-text">Get access to the latest market trends, salary reports, and career advice from industry experts.</p>
                    <a href="#" class="btn btn-primary">Learn More</a>
                </div>
            </div>
        </div>
        <!-- Solution 6 -->
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm">
                <img
                    src="https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=600&q=80"
                    class="card-img-top" alt="Resume Builder">
                <div class="card-body">
                    <h5 class="card-title">Resume Builder</h5>
                    <p class="card-text">Create professional resumes with ease using customizable templates and expert tips.</p>
                    <a href="#" class="btn btn-primary">Build Resume</a>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer>
    &copy; 2025 TalentSync | Crafted with <i class="fas fa-heart" style="color:#e25555;"></i> by Your Team
</footer>

<!-- Bootstrap JS and dependencies -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
