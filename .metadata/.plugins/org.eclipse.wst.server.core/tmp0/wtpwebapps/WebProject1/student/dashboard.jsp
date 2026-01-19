<%@ page import="java.util.List, com.cms.model.Course, com.cms.model.User" %>
    <% List<Course> enrolledCourses = (List<Course>) request.getAttribute("enrolledCourses");
            List<Course> allCourses = (List<Course>) request.getAttribute("allCourses");
                    String message = (String) request.getAttribute("message");
                    String error = (String) request.getAttribute("error");
                    User currentUser = (User) session.getAttribute("user");

                    if(currentUser == null || !"student".equals(currentUser.getRole())) {
                    response.sendRedirect(request.getContextPath() + "/login.jsp");
                    return;
                    }
                    %>
                    <!DOCTYPE html>
                    <html>

                    <head>
                        <title>Student Dashboard - CMS</title>
                        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                            rel="stylesheet">
                        <<style>
    :root {
        --primary: #ff416c;
        --secondary: #ff4b2b;
        --accent: #845ec2;
        --success: #00c853;
        --info: #00c6ff;
        --glass: rgba(255, 255, 255, 0.9);
    }

    body {
        font-family: 'Poppins', 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #ffecd2, #fcb69f);
        min-height: 100vh;
        font-size: 18px;
    }

    /* Navbar */
    .navbar {
        background: linear-gradient(135deg, var(--primary), var(--secondary)) !important;
        box-shadow: 0 12px 30px rgba(0, 0, 0, 0.25);
        padding: 14px 24px;
    }

    .navbar-brand {
        font-size: 26px;
        letter-spacing: 1px;
    }

    /* Layout */
    .dashboard-container {
        max-width: 1250px;
        margin: 40px auto;
    }

    /* Welcome */
    .welcome-card {
        background: var(--glass);
        backdrop-filter: blur(10px);
        border-radius: 22px;
        padding: 35px;
        margin-bottom: 35px;
        box-shadow: 0 15px 40px rgba(0, 0, 0, 0.2);
        text-align: center;
    }

    .welcome-card h2 {
        font-size: 36px;
        font-weight: 700;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .welcome-card p {
        font-size: 18px;
        margin-top: 10px;
    }

    /* Cards */
    .card {
        border: none;
        border-radius: 20px;
        background: var(--glass);
        backdrop-filter: blur(10px);
        box-shadow: 0 14px 40px rgba(0, 0, 0, 0.18);
        transition: all 0.3s ease;
    }

    .card:hover {
        transform: translateY(-6px) scale(1.01);
        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.25);
    }

    .card + .card {
        margin-top: 30px;
    }

    .card-header {
        font-size: 22px;
        font-weight: 600;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        color: white;
        padding: 18px 25px;
        border-radius: 20px 20px 0 0;
    }

    .card-body {
        padding: 30px;
    }

    /* Alerts */
    .alert {
        border-radius: 14px;
        font-size: 18px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
    }

    /* Tables */
    .table {
        font-size: 18px;
        background: white;
        border-radius: 14px;
        overflow: hidden;
    }

    .table thead {
        background: linear-gradient(135deg, #f8f9fa, #e9ecef);
        font-size: 19px;
    }

    .table th,
    .table td {
        padding: 16px;
        vertical-align: middle;
    }

    .table-hover tbody tr:hover {
        background-color: rgba(255, 65, 108, 0.08);
    }

    /* Buttons */
    .btn {
        font-size: 18px;
        padding: 10px 16px;
        border-radius: 14px;
        font-weight: 600;
        transition: all 0.25s ease;
    }

    .btn-success {
        background: linear-gradient(135deg, #11998e, #38ef7d);
        border: none;
    }

    .btn-success:hover {
        transform: scale(1.05);
        box-shadow: 0 10px 25px rgba(56, 239, 125, 0.4);
    }

    .btn-primary {
        background: linear-gradient(135deg, #667eea, #764ba2);
        border: none;
    }

    .btn-primary:hover {
        transform: translateY(-2px);
        box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
    }

    /* List group (Enrolled courses) */
    .list-group-item {
        border: none;
        border-left: 6px solid var(--primary);
        margin-bottom: 12px;
        border-radius: 14px !important;
        padding: 16px 20px;
        font-size: 18px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
    }

    /* Badges */
    .badge {
        font-size: 16px;
        padding: 8px 14px;
        border-radius: 20px;
    }

    .bg-success {
        background: linear-gradient(135deg, #00c853, #64dd17) !important;
    }

    .bg-secondary {
        background: linear-gradient(135deg, #6c757d, #495057) !important;
    }

    /* Quick Enroll */
    .form-control {
        font-size: 18px;
        padding: 12px 14px;
        border-radius: 12px;
    }

    .form-control:focus {
        box-shadow: 0 0 0 4px rgba(255, 65, 108, 0.25);
        border-color: var(--primary);
    }
</style>

                    </head>

                    <body>

                        <!-- Navbar -->
                        <nav class="navbar navbar-expand-lg navbar-dark">
                            <div class="container-fluid">
                                <a class="navbar-brand fw-bold" href="#">Course Management System</a>
                                <div class="ms-auto">
                                    <span class="text-white me-3">Welcome, <strong>
                                            <%=currentUser.getUsername()%>
                                        </strong></span>
                                    <a href="<%=request.getContextPath()%>/logout"
                                        class="btn btn-outline-light btn-sm">Logout</a>
                                </div>
                            </div>
                        </nav>

                        <div class="container dashboard-container">
                            <!-- Welcome Section -->
                            <div class="welcome-card">
                                <h2>Student Dashboard</h2>
                                <p class="text-muted mb-0">Browse and enroll in courses to enhance your learning journey
                                </p>
                            </div>

                            <!-- Messages -->
                            <% if (message !=null) { %>
                                <div class="alert alert-success alert-dismissible fade show" role="alert">
                                    <strong></strong>
                                    <%=message%>
                                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                                <% } %>
                                    <% if (error !=null) { %>
                                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                            <strong></strong>
                                            <%=error%>
                                                <button type="button" class="btn-close"
                                                    data-bs-dismiss="alert"></button>
                                        </div>
                                        <% } %>

                                            <div class="row">
                                                <!-- Available Courses for Enrollment -->
                                                <div class="col-lg-7">
                                                    <div class="card">
                                                        <div class="card-header">
                                                            Available Courses
                                                        </div>
                                                        <div class="card-body">
                                                            <% if (allCourses !=null && !allCourses.isEmpty()) {
                                                                java.util.Set<Integer> enrolledIds = new
                                                                java.util.HashSet<>();
                                                                    if(enrolledCourses != null) {
                                                                    for(Course ec : enrolledCourses) {
                                                                    enrolledIds.add(ec.getId());
                                                                    }
                                                                    }

                                                                    boolean hasAvailableCourses = false;
                                                                    for(Course c : allCourses) {
                                                                    if(!enrolledIds.contains(c.getId())) {
                                                                    hasAvailableCourses = true;
                                                                    break;
                                                                    }
                                                                    }

                                                                    if(hasAvailableCourses) {
                                                                    %>
                                                                    <div class="table-responsive">
                                                                        <table class="table table-hover">
                                                                            <thead>
                                                                                <tr>
                                                                                    <th>Course ID</th>
                                                                                    <th>Course Name</th>
                                                                                    <th>Action</th>
                                                                                </tr>
                                                                            </thead>
                                                                            <tbody>
                                                                                <% for (Course c : allCourses) {
                                                                                    if(!enrolledIds.contains(c.getId()))
                                                                                    { %>
                                                                                    <tr>
                                                                                        <td><span
                                                                                                class="badge bg-secondary">
                                                                                                <%=c.getId()%>
                                                                                            </span></td>
                                                                                        <td><strong>
                                                                                                <%=c.getCourseName()%>
                                                                                            </strong></td>
                                                                                        <td>
                                                                                            <form
                                                                                                action="<%=request.getContextPath()%>/student"
                                                                                                method="post"
                                                                                                style="display:inline;">
                                                                                                <input type="hidden"
                                                                                                    name="courseId"
                                                                                                    value="<%=c.getId()%>">
                                                                                                <button type="submit"
                                                                                                    class="btn btn-success btn-sm">
                                                                                                    Enroll Now
                                                                                                </button>
                                                                                            </form>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <% } } %>
                                                                            </tbody>
                                                                        </table>
                                                                    </div>
                                                                    <% } else { %>
                                                                        <p class="text-center text-muted mb-0">You are
                                                                            enrolled in all available courses! </p>
                                                                        <% } } else { %>
                                                                            <p class="text-center text-muted mb-0">No
                                                                                courses available at the moment.</p>
                                                                            <% } %>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- My Enrolled Courses -->
                                                <div class="col-lg-5">
                                                    <div class="card">
                                                        <div class="card-header">
                                                             My Enrolled Courses
                                                        </div>
                                                        <div class="card-body">
                                                            <% if (enrolledCourses !=null && !enrolledCourses.isEmpty())
                                                                { %>
                                                                <ul class="list-group">
                                                                    <% for (Course c : enrolledCourses) { %>
                                                                        <li
                                                                            class="list-group-item d-flex justify-content-between align-items-center">
                                                                            <div>
                                                                                <strong>
                                                                                    <%=c.getCourseName()%>
                                                                                </strong>
                                                                                <br>
                                                                                <small class="text-muted">Course ID:
                                                                                    <%=c.getId()%>
                                                                                </small>
                                                                            </div>
                                                                            <span
                                                                                class="badge bg-success course-badge">Enrolled</span>
                                                                        </li>
                                                                        <% } %>
                                                                </ul>
                                                                <div class="mt-3 text-center">
                                                                    <p class="mb-0"><small class="text-muted">Total
                                                                            Courses: <strong>
                                                                                <%=enrolledCourses.size()%>
                                                                            </strong></small></p>
                                                                </div>
                                                                <% } else { %>
                                                                    <div class="text-center text-muted">
                                                                        <p>You haven't enrolled in any courses yet.</p>
                                                                        <p class="mb-0"><small>Browse available courses
                                                                                and enroll to get started!</small></p>
                                                                    </div>
                                                                    <% } %>
                                                        </div>
                                                    </div>

                                                    <!-- Quick Enroll Card -->
                                                    <div class="card">
                                                        <div class="card-header">
                                                             Quick Enroll
                                                        </div>
                                                        <div class="card-body">
                                                            <p class="mb-2"><small>Know the Course ID? Enroll
                                                                    directly:</small></p>
                                                            <form action="<%=request.getContextPath()%>/student"
                                                                method="post" class="row g-2">
                                                                <div class="col-8">
                                                                    <input type="number" name="courseId"
                                                                        class="form-control"
                                                                        placeholder="Enter Course ID" required min="1">
                                                                </div>
                                                                <div class="col-4">
                                                                    <button type="submit"
                                                                        class="btn btn-primary w-100">Enroll</button>
                                                                </div>
                                                            </form>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                        </div>

                        <script
                            src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                    </body>

                    </html>