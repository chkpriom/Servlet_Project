<%@ page import="java.util.List, com.cms.model.Course, com.cms.model.User" %>
    <% List<Course> myCourses = (List<Course>) request.getAttribute("myCourses");
            List<User> students = (List<User>) request.getAttribute("students");
                    Course selected = (Course) request.getAttribute("selectedCourse");
                    String error = (String) request.getAttribute("error");
                    User currentUser = (User) session.getAttribute("user");

                    if(currentUser == null || !"teacher".equals(currentUser.getRole())) {
                    response.sendRedirect(request.getContextPath() + "/login.jsp");
                    return;
                    }
                    %>
                    <!DOCTYPE html>
                    <html>

                    <head>
                        <title>Teacher Dashboard - CMS</title>
                        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                            rel="stylesheet">
                        <style>
    :root {
        --primary: #6a11cb;
        --secondary: #2575fc;
        --accent: #00c6ff;
        --success: #00c853;
        --glass: rgba(255, 255, 255, 0.9);
    }

    body {
        font-family: 'Poppins', 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #a8edea, #fed6e3);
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

    /* Welcome Card */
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

    /* List Group (Courses) */
    .list-group-item {
        border: none;
        border-left: 6px solid var(--primary);
        margin-bottom: 12px;
        border-radius: 14px !important;
        padding: 16px 20px;
        font-size: 18px;
        transition: all 0.25s ease;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
    }

    .list-group-item:hover {
        background-color: rgba(106, 17, 203, 0.08);
        transform: translateX(5px);
    }

    .list-group-item a {
        text-decoration: none;
        color: #333;
        font-weight: 600;
    }

    .list-group-item a:hover {
        color: var(--primary);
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
        background-color: rgba(37, 117, 252, 0.08);
    }

    /* Badges */
    .badge {
        font-size: 16px;
        padding: 8px 14px;
        border-radius: 20px;
    }

    .bg-primary {
        background: linear-gradient(135deg, var(--primary), var(--secondary)) !important;
    }

    .bg-secondary {
        background: linear-gradient(135deg, #6c757d, #495057) !important;
    }

    /* Stats Section */
    h3 {
        font-size: 34px;
        font-weight: 700;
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
                                <h2> Teacher Dashboard</h2>
                                <p class="text-muted mb-0">View your assigned courses and manage student enrollments</p>
                            </div>

                            <!-- Error Message -->
                            <% if (error !=null) { %>
                                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                    <strong></strong>
                                    <%=error%>
                                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                                <% } %>

                                    <div class="row">
                                        <!-- My Courses -->
                                        <div class="col-lg-5">
                                            <div class="card">
                                                <div class="card-header">
                                                     My Assigned Courses
                                                </div>
                                                <div class="card-body">
                                                    <% if (myCourses !=null && !myCourses.isEmpty()) { %>
                                                        <ul class="list-group">
                                                            <% for (Course c : myCourses) { %>
                                                                <li
                                                                    class="list-group-item d-flex justify-content-between align-items-center">
                                                                    <a
                                                                        href="<%=request.getContextPath()%>/teacher?courseId=<%=c.getId()%>">
                                                                        <strong>
                                                                            <%=c.getCourseName()%>
                                                                        </strong>
                                                                        <br>
                                                                        <small class="text-muted">Course ID:
                                                                            <%=c.getId()%>
                                                                        </small>
                                                                    </a>
                                                                    <span class="badge bg-primary">View Students</span>
                                                                </li>
                                                                <% } %>
                                                        </ul>
                                                        <div class="mt-3 text-center">
                                                            <p class="mb-0"><small class="text-muted">Total Courses:
                                                                    <strong>
                                                                        <%=myCourses.size()%>
                                                                    </strong></small></p>
                                                        </div>
                                                        <% } else { %>
                                                            <div class="text-center text-muted">
                                                                <p>No courses assigned to you yet.</p>
                                                                <p class="mb-0"><small>Please contact the admin to get
                                                                        courses assigned.</small></p>
                                                            </div>
                                                            <% } %>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Students in Selected Course -->
                                        <div class="col-lg-7">
                                            <% if (selected !=null) { %>
                                                <div class="card">
                                                    <div class="card-header">
                                                         Students Enrolled in <strong>
                                                            <%=selected.getCourseName()%>
                                                        </strong>
                                                    </div>
                                                    <div class="card-body">
                                                        <% if (students !=null && !students.isEmpty()) { %>
                                                            <div class="table-responsive">
                                                                <table class="table table-hover">
                                                                    <thead>
                                                                        <tr>
                                                                            <th>#</th>
                                                                            <th>Student ID</th>
                                                                            <th>Username</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody>
                                                                        <% int count=1; for (User u : students) { %>
                                                                            <tr>
                                                                                <td>
                                                                                    <%=count++%>
                                                                                </td>
                                                                                <td><span class="badge bg-secondary">
                                                                                        <%=u.getId()%>
                                                                                    </span></td>
                                                                                <td><strong>
                                                                                        <%=u.getUsername()%>
                                                                                    </strong></td>
                                                                            </tr>
                                                                            <% } %>
                                                                    </tbody>
                                                                </table>
                                                            </div>
                                                            <div class="mt-2 text-center">
                                                                <p class="mb-0"><small class="text-muted">Total
                                                                        Students: <strong>
                                                                            <%=students.size()%>
                                                                        </strong></small></p>
                                                            </div>
                                                            <% } else { %>
                                                                <div class="text-center text-muted py-4">
                                                                    <p class="mb-0">No students enrolled in this course
                                                                        yet.</p>
                                                                </div>
                                                                <% } %>
                                                    </div>
                                                </div>
                                                <% } else { %>
                                                    <div class="card">
                                                        <div class="card-header">
                                                             Student List
                                                        </div>
                                                        <div class="card-body text-center text-muted py-5">
                                                            <h5>Select a course from the left panel</h5>
                                                            <p class="small mt-3">Click on any course name to view
                                                                enrolled students</p>
                                                            <!-- Debug info -->
                                                            <div class="mt-3 p-3 bg-light rounded">
                                                                <p class="mb-1"><strong>Debug Info:</strong></p>
                                                                <p class="mb-0 small">Selected Course: <%= selected
                                                                        !=null ? selected.getCourseName() : "None" %>
                                                                </p>
                                                                <p class="mb-0 small">Students List: <%= students !=null
                                                                        ? students.size() + " students" : "null" %>
                                                                </p>
                                                                <p class="mb-0 small">CourseId Param: <%=
                                                                        request.getParameter("courseId") !=null ?
                                                                        request.getParameter("courseId")
                                                                        : "Not provided" %>
                                                                </p>
                                                            </div>
                                                            <p class="mb-0">Click on any course to view enrolled
                                                                students</p>
                                                        </div>
                                                    </div>
                                                    <% } %>
                                        </div>
                                    </div>

                                    <!-- Course Statistics (Optional) -->
                                    <% if (myCourses !=null && !myCourses.isEmpty()) { %>
                                        <div class="card">
                                            <div class="card-header">
                                               Quick Statistics
                                            </div>
                                            <div class="card-body">
                                                <div class="row text-center">
                                                    <div class="col-md-4">
                                                        <h3 class="text-primary">
                                                            <%=myCourses.size()%>
                                                        </h3>
                                                        <p class="text-muted mb-0">Total Courses</p>
                                                    </div>
                                                    <div class="col-md-4">
                                                        <h3 class="text-success">
                                                            <%=students !=null ? students.size() : 0%>
                                                        </h3>
                                                        <p class="text-muted mb-0">Students <small>(in selected
                                                                course)</small></p>
                                                    </div>
                                                    <div class="col-md-4">
                                                        <h3 class="text-info">Active</h3>
                                                        <p class="text-muted mb-0">Status</p>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <% } %>
                        </div>

                        <script
                            src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                    </body>

                    </html>