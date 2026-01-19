<%@ page import="java.util.List, com.cms.model.User, com.cms.model.Course" %>
    <% List<User> teachers = (List<User>) request.getAttribute("teachers");
            List<Course> courses = (List<Course>) request.getAttribute("courses");
                    User currentUser = (User) session.getAttribute("user");

                    if(currentUser == null || !"admin".equals(currentUser.getRole())) {
                    response.sendRedirect(request.getContextPath() + "/login.jsp");
                    return;
                    }
                    %>
                    <!DOCTYPE html>
                    <html>

                    <head>
                        <title>Admin Dashboard - CMS</title>
                        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                            rel="stylesheet">
                        <style>
    :root {
        --primary: #6a11cb;
        --secondary: #2575fc;
        --accent: #ff8a00;
        --danger: #ff416c;
        --success: #00c853;
        --glass: rgba(255, 255, 255, 0.85);
    }

    body {
        font-family: 'Poppins', 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #667eea, #764ba2);
        min-height: 100vh;
        font-size: 18px;
    }

    /* Navbar */
    .navbar {
        background: linear-gradient(135deg, var(--primary), var(--secondary)) !important;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.25);
        padding: 15px 25px;
    }

    .navbar-brand {
        font-size: 26px;
        letter-spacing: 1px;
    }

    /* Layout */
    .dashboard-container {
        max-width: 1300px;
        margin: 40px auto;
    }

    /* Welcome Card */
    .welcome-card {
        background: var(--glass);
        backdrop-filter: blur(10px);
        border-radius: 20px;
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
        border-radius: 18px;
        overflow: hidden;
        background: var(--glass);
        backdrop-filter: blur(10px);
        box-shadow: 0 15px 40px rgba(0, 0, 0, 0.18);
        transition: all 0.3s ease;
    }

    .card:hover {
        transform: translateY(-6px) scale(1.01);
        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.25);
    }

    .card-header {
        font-size: 22px;
        font-weight: 600;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        color: white;
        padding: 18px 25px;
    }

    .card-body {
        padding: 30px;
    }

    /* Forms */
    .form-label {
        font-weight: 600;
        font-size: 18px;
    }

    .form-control,
    .form-select {
        font-size: 18px;
        padding: 12px 15px;
        border-radius: 12px;
        border: 2px solid #e0e0e0;
        transition: all 0.2s ease;
    }

    .form-control:focus,
    .form-select:focus {
        border-color: var(--secondary);
        box-shadow: 0 0 0 4px rgba(37, 117, 252, 0.2);
    }

    /* Buttons */
    .btn {
        font-size: 18px;
        padding: 12px;
        border-radius: 14px;
        font-weight: 600;
        transition: all 0.25s ease;
    }

    .btn-primary {
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        border: none;
    }

    .btn-primary:hover {
        transform: translateY(-2px) scale(1.02);
        box-shadow: 0 10px 25px rgba(37, 117, 252, 0.4);
    }

    .btn-danger {
        background: linear-gradient(135deg, var(--danger), #ff4b2b);
        border: none;
    }

    .btn-danger:hover {
        transform: scale(1.05);
        box-shadow: 0 10px 25px rgba(255, 65, 108, 0.4);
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

    .table th {
        padding: 16px;
    }

    .table td {
        padding: 14px;
        vertical-align: middle;
    }

    .table-hover tbody tr:hover {
        background-color: rgba(106, 17, 203, 0.08);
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

    .bg-warning {
        background: linear-gradient(135deg, #ffb347, #ffcc33) !important;
    }

    .bg-info {
        background: linear-gradient(135deg, #00c6ff, #0072ff) !important;
    }

    /* Footer spacing */
    .card + .card {
        margin-top: 35px;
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
                                <h2>Admin Dashboard</h2>
                                <p class="text-muted mb-0">Manage courses, assign teachers, and oversee the course
                                    management system</p>
                            </div>

                            <div class="row">
                                <!-- Add New Course Section -->
                                <div class="col-lg-6">
                                    <div class="card">
                                        <div class="card-header">
                                            Add New Course
                                        </div>
                                        <div class="card-body">
                                            <form method="post" action="admin">
                                                <input type="hidden" name="action" value="addCourse">
                                                <div class="mb-3">
                                                    <label class="form-label">Course Name:</label>
                                                    <input type="text" name="courseName" class="form-control"
                                                        placeholder="e.g., Web Engineering" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Syllabus Path (Optional):</label>
                                                    <input type="text" name="syllabusPath" class="form-control"
                                                        placeholder="e.g., /syllabus/web-eng.pdf">
                                                </div>
                                                <button type="submit" class="btn btn-primary w-100">
                                                    Add Course
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                </div>

                                <!-- Assign Teacher to Course Section -->
                                <div class="col-lg-6">
                                    <div class="card">
                                        <div class="card-header">
                                            Assign Teacher to Course
                                        </div>
                                        <div class="card-body">
                                            <form method="post" action="admin">
                                                <input type="hidden" name="action" value="assignTeacher">
                                                <div class="mb-3">
                                                    <label class="form-label">Select Course:</label>
                                                    <select class="form-select" name="courseId" required>
                                                        <option value="">-- Select Course --</option>
                                                        <% if(courses !=null) { for(Course c : courses) { %>
                                                            <option value="<%=c.getId()%>">
                                                                <%=c.getCourseName()%> (ID: <%=c.getId()%>)
                                                            </option>
                                                            <% } } %>
                                                    </select>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Select Teacher:</label>
                                                    <select class="form-select" name="teacherId" required>
                                                        <option value="">-- Select Teacher --</option>
                                                        <% if(teachers !=null) { for(User t : teachers) { %>
                                                            <option value="<%=t.getId()%>">
                                                                <%=t.getUsername()%> (ID: <%=t.getId()%>)
                                                            </option>
                                                            <% } } %>
                                                    </select>
                                                </div>
                                                <button type="submit" class="btn btn-primary w-100">
                                                    Assign Teacher
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- All Courses Table -->
                            <div class="card">
                                <div class="card-header">
                                   All Courses
                                </div>
                                <div class="card-body">
                                    <% if(courses !=null && !courses.isEmpty()) { %>
                                        <div class="table-responsive">
                                            <table class="table table-hover">
                                                <thead>
                                                    <tr>
                                                        <th>ID</th>
                                                        <th>Course Name</th>
                                                        <th>Assigned Teacher</th>
                                                        <th>Syllabus</th>
                                                        <th>Actions</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% for(Course c : courses) { Integer teacherId=c.getTeacherId();
                                                        String teacherName="Not Assigned" ; if(teacherId !=null &&
                                                        teachers !=null) { for(User t : teachers) {
                                                        if(t.getId()==teacherId) { teacherName=t.getUsername(); break; }
                                                        } } %>
                                                        <tr>
                                                            <td>
                                                                <%=c.getId()%>
                                                            </td>
                                                            <td><strong>
                                                                    <%=c.getCourseName()%>
                                                                </strong></td>
                                                            <td>
                                                                <% if(teacherId !=null) { %>
                                                                    <span class="badge bg-success">
                                                                        <%=teacherName%>
                                                                    </span>
                                                                    <% } else { %>
                                                                        <span class="badge bg-warning text-dark">Not
                                                                            Assigned</span>
                                                                        <% } %>
                                                            </td>
                                                            <td>
                                                                <% if(c.getSyllabusPath() !=null &&
                                                                    !c.getSyllabusPath().isEmpty()) { %>
                                                                    <%=c.getSyllabusPath()%>
                                                                        <% } else { %>
                                                                            <span class="text-muted">-</span>
                                                                            <% } %>
                                                            </td>
                                                            <td>
                                                                <form method="post" action="admin"
                                                                    style="display:inline;">
                                                                    <input type="hidden" name="action"
                                                                        value="deleteCourse">
                                                                    <input type="hidden" name="courseId"
                                                                        value="<%=c.getId()%>">
                                                                    <button type="submit" class="btn btn-danger btn-sm"
                                                                        onclick="return confirm('Are you sure you want to delete this course?')">
                                                                        Delete
                                                                    </button>
                                                                </form>
                                                            </td>
                                                        </tr>
                                                        <% } %>
                                                </tbody>
                                            </table>
                                        </div>
                                        <% } else { %>
                                            <p class="text-muted text-center mb-0">No courses available. Add a new
                                                course to get started.</p>
                                            <% } %>
                                </div>
                            </div>

                            <!-- Teachers List -->
                            <div class="card">
                                <div class="card-header">
                                   All Teachers
                                </div>
                                <div class="card-body">
                                    <% if(teachers !=null && !teachers.isEmpty()) { %>
                                        <div class="table-responsive">
                                            <table class="table table-striped">
                                                <thead>
                                                    <tr>
                                                        <th>ID</th>
                                                        <th>Username</th>
                                                        <th>Assigned Courses</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% for(User t : teachers) { int assignedCourses=0; if(courses
                                                        !=null) { for(Course c : courses) { if(c.getTeacherId() !=null
                                                        && c.getTeacherId()==t.getId()) { assignedCourses++; } } } %>
                                                        <tr>
                                                            <td>
                                                                <%=t.getId()%>
                                                            </td>
                                                            <td><strong>
                                                                    <%=t.getUsername()%>
                                                                </strong></td>
                                                            <td><span class="badge bg-info">
                                                                    <%=assignedCourses%> course(s)
                                                                </span></td>
                                                        </tr>
                                                        <% } %>
                                                </tbody>
                                            </table>
                                        </div>
                                        <% } else { %>
                                            <p class="text-muted text-center mb-0">No teachers registered yet.</p>
                                            <% } %>
                                </div>
                            </div>
                        </div>

                        <script
                            src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                    </body>

                    </html>