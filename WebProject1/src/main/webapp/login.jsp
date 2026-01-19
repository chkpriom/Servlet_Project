<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - CMS</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
    body {
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        font-family: 'Segoe UI', sans-serif;
        font-size: 18px; /* overall text bigger */
    }

    .login-card {
        max-width: 400px;
        margin: auto;
        margin-top: 8%; /* unchanged */
        background: #fff;
        border-radius: 10px;
        padding: 35px; /* slightly bigger padding */
        box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
    }

    .login-card h2 {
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

    .btn {
        font-size: 20px;
        padding: 12px;
        border-radius: 6px;
    }

    .btn-login {
        background-color: #ff6b6b;
        color: #fff;
        border: none;
    }

    .btn-login:hover {
        background-color: #ff4757;
    }

    .role-select {
        margin-bottom: 22px;
    }

    .error-message {
        color: red;
        font-weight: 600;
        font-size: 17px;
        margin-bottom: 18px;
    }

    .login-card a {
        font-size: 16px;
    }
</style>

</head>
<body>

<div class="container">
    <div class="login-card">
        <h2 class="text-center mb-4">Login</h2>

        <!-- Display error if exists -->
        <% if(request.getAttribute("error") != null) { %>
            <div class="error-message text-center">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <!-- Login Form -->
        <form action="<%=request.getContextPath()%>/LoginServlet" method="post">
            <!-- Role Selection -->
            <div class="mb-3 role-select">
                <label class="form-label">Select Role:</label>
                <select class="form-select" name="role" required>
                    <option value="">-- Select your role --</option>
                    <option value="admin">Admin</option>
                    <option value="teacher">Teacher</option>
                    <option value="student">Student</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Username:</label>
                <input type="text" name="username" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password:</label>
                <input type="password" name="password" class="form-control" required>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-login btn-lg">Login</button>
            </div>
        </form>

        <div class="mt-3 text-center">
            <a href="<%=request.getContextPath()%>/register.jsp">Don't have an account? Register</a>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>