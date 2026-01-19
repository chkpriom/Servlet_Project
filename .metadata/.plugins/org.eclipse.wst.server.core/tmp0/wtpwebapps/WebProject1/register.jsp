<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - CMS</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
    body {
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        font-family: 'Segoe UI', sans-serif;
        font-size: 18px; /* overall text bigger */
        min-height: 100vh;
    }

    .register-card {
        max-width: 450px; /* unchanged */
        margin: auto;
        margin-top: 5%; /* unchanged */
        background: #fff;
        border-radius: 10px;
        padding: 40px; /* slightly bigger padding */
        box-shadow: 0px 10px 30px rgba(0,0,0,0.3);
    }

    .register-card h2 {
        font-size: 32px; /* bigger heading */
        font-weight: 700;
    }

    .form-label {
        font-weight: 600;
        font-size: 18px;
    }

    .form-control,
    .form-select {
        font-size: 18px;
        padding: 12px 14px;
        border-radius: 6px;
    }

    small.text-muted {
        font-size: 15px;
    }

    .btn {
        font-size: 20px;
        padding: 12px;
        border-radius: 6px;
    }

    .btn-register {
        background-color: #ff6b6b;
        color: #fff;
        border: none;
    }

    .btn-register:hover {
        background-color: #ff4757;
    }

    .error-message {
        color: red;
        font-weight: 600;
        font-size: 17px;
        margin-bottom: 18px;
        text-align: center;
    }

    .success-message {
        color: green;
        font-weight: 600;
        font-size: 17px;
        margin-bottom: 18px;
        text-align: center;
    }

    .register-card a {
        font-size: 16px;
    }
</style>

</head>
<body>

<div class="container">
    <div class="register-card">
        <h2 class="text-center mb-4">Create Account</h2>

        <!-- Display messages -->
        <% if(request.getAttribute("error") != null) { %>
            <div class="error-message">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>
        <% if(request.getAttribute("success") != null) { %>
            <div class="success-message">
                <%= request.getAttribute("success") %>
            </div>
        <% } %>

        <!-- Registration Form -->
        <form action="<%=request.getContextPath()%>/RegisterServlet" method="post">
            <!-- Role Selection -->
            <div class="mb-3">
                <label class="form-label">Select Role:<span class="text-danger">*</span></label>
                <select class="form-select" name="role" required>
                    <option value="">-- Select your role --</option>
                    <option value="student">Student</option>
                    <option value="teacher">Teacher</option>
                </select>
                <small class="text-muted">Admin accounts are created by the system administrator</small>
            </div>

            <div class="mb-3">
                <label class="form-label">Username:<span class="text-danger">*</span></label>
                <input type="text" name="username" class="form-control" 
                       pattern="[A-Za-z0-9_]{3,20}" 
                       title="Username must be 3-20 characters (letters, numbers, underscore only)"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password:<span class="text-danger">*</span></label>
                <input type="password" name="password" class="form-control" 
                       minlength="4"
                       title="Password must be at least 4 characters"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Confirm Password:<span class="text-danger">*</span></label>
                <input type="password" name="confirmPassword" class="form-control" 
                       minlength="4"
                       required>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-register btn-lg">Register</button>
            </div>
        </form>

        <div class="mt-3 text-center">
            <a href="<%=request.getContextPath()%>/login.jsp">Already have an account? Login</a>
        </div>
        <div class="mt-2 text-center">
            <a href="<%=request.getContextPath()%>/index.jsp">Back to Home</a>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
