<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Course Management System</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            font-size: 20px; /* base text bigger */
        }

        /* Navbar */
        .navbar-brand {
            font-size: 2rem;
        }
        .nav-link {
            font-size: 1.2rem;
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            color: white;
            padding: 180px 0; /* full-page height */
            min-height: 100vh;
            text-align: center;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .hero h1 {
            font-size: 5rem; /* huge heading */
            font-weight: bold;
            margin-bottom: 30px;
        }
        .hero p {
            font-size: 2rem; /* big description */
            margin-bottom: 50px;
        }
        .hero .btn {
            font-size: 1.8rem; /* very large buttons */
            padding: 20px 40px;
            margin: 10px;
            border-radius: 10px;
        }

        /* Features Section */
        .feature-card {
            transition: transform 0.3s, box-shadow 0.3s;
            font-size: 1.4rem; /* bigger card text */
            padding: 30px;
        }
        .feature-card:hover {
            transform: scale(1.1);
            box-shadow: 0 12px 40px rgba(0,0,0,0.2);
        }
        .feature-card h5 {
            font-size: 1.8rem; /* bigger card titles */
            margin-bottom: 15px;
        }

        /* Footer */
        footer {
            background-color: #1f1f1f;
            color: #fff;
            font-size: 1.3rem;
            padding: 25px 0;
        }

        /* Buttons */
        a.btn-primary {
            background-color: #ff6b6b;
            border: none;
        }
        a.btn-primary:hover {
            background-color: #ff4757;
        }
        a.btn-outline-secondary {
            color: #fff;
            border-color: #fff;
        }
        a.btn-outline-secondary:hover {
            background-color: #fff;
            color: #2575fc;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm py-3">
    <div class="container">
        <a class="navbar-brand fw-bold" href="<%=request.getContextPath()%>/index.jsp">CMS</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="<%=request.getContextPath()%>/login.jsp">Login</a></li>
                <li class="nav-item"><a class="nav-link" href="<%=request.getContextPath()%>/register.jsp">Register</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero">
    <div class="container">
        <h1>Welcome to Course Management System</h1>
        <p>Organize courses, track students, and manage enrollments with ease!</p>
        <div>
            <a href="<%=request.getContextPath()%>/login.jsp" class="btn btn-primary btn-lg px-5">Login</a>
            <a href="<%=request.getContextPath()%>/register.jsp" class="btn btn-outline-secondary btn-lg px-5">Register</a>
        </div>
    </div>
</section>

<!-- Features Section -->
<section class="container my-5">
    <h2 class="text-center mb-5" style="color: #2575fc; font-size: 3rem;">Features</h2>
    <div class="row g-4">
        <div class="col-md-4">
            <div class="card feature-card text-center shadow-sm p-4">
                <div class="card-body">
                    <h5 class="card-title text-primary">Manage Courses</h5>
                    <p class="card-text">Add, edit, and assign courses to teachers with just a few clicks.</p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card feature-card text-center shadow-sm p-4">
                <div class="card-body">
                    <h5 class="card-title text-success">Track Students</h5>
                    <p class="card-text">View enrolled students, their progress, and manage enrollments easily.</p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card feature-card text-center shadow-sm p-4">
                <div class="card-body">
                    <h5 class="card-title text-warning">User Friendly</h5>
                    <p class="card-text">Responsive, clean, and intuitive interface for admins, teachers, and students.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer class="text-center">
    <p>&copy; <%= java.time.Year.now() %> Course Management System. All rights reserved.</p>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
