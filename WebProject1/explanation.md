# Comprehensive Code Base Explanation

This document provides a detailed, line-by-line explanation of every source code file in the Course Management System project.

---

## 1. Models (Data Structures)

Models differ from other classes because they represent the data "objects" used in the system. They typically mirror database tables.

### 1.1 `src/main/java/com/cms/model/User.java`

This class represents a user in the system (Admin, Teacher, or Student).

```java
1: package com.cms.model;
2: 
3: public class User {
4:     private int id;
5:     private String username;
6:     private String role;
7: 
8:     public User(int id, String username, String role) {
9:         this.id = id;
10:         this.username = username;
11:         this.role = role;
12:     }
13:     public int getId() { return id; }
14:     public String getUsername() { return username; }
15:     public String getRole() { return role; }
16: }
```

**Line-by-Line Explanation:**
- **Ln 1**: Declares the package `com.cms.model`, grouping this class with other models.
- **Ln 3**: Defines the public class `User`.
- **Ln 4**: `private int id;` - Field to store the unique ID of the user (from the database).
- **Ln 5**: `private String username;` - Field to store the user's login name.
- **Ln 6**: `private String role;` - Field to store the user's role ("admin", "teacher", "student").
- **Ln 8-12**: **Constructor**. This method is called when creating a new `User` object. It takes `id`, `username`, and `role` as arguments and assigns them to the class fields using `this`.
- **Ln 13**: `getId()` - Getter method to retrieve the user ID.
- **Ln 14**: `getUsername()` - Getter method to retrieve the username.
- **Ln 15**: `getRole()` - Getter method to retrieve the user's role.

---

### 1.2 `src/main/java/com/cms/model/Course.java`

This class represents a course.

```java
1: package com.cms.model;
2: 
3: public class Course {
4:     private int id;
5:     private String courseName;
6:     private Integer teacherId;
7:     private String syllabusPath;
8: 
9:     public Course(int id, String courseName, Integer teacherId, String syllabusPath) {
10:         this.id = id;
11:         this.courseName = courseName;
12:         this.teacherId = teacherId;
13:         this.syllabusPath = syllabusPath;
14:     }
15:     public int getId() { return id; }
16:     public String getCourseName() { return courseName; }
17:     public Integer getTeacherId() { return teacherId; }
18:     public String getSyllabusPath() { return syllabusPath; }
19: }
```

**Line-by-Line Explanation:**
- **Ln 1**: Package declaration.
- **Ln 3**: Class definition for `Course`.
- **Ln 4**: `private int id;` - Unique ID for the course.
- **Ln 5**: `private String courseName;` - Name of the course (e.g., "Web Engineering").
- **Ln 6**: `private Integer teacherId;` - ID of the assigned teacher. **Note:** Uses `Integer` (wrapper class) instead of `int` so it can be `null` if no teacher is assigned.
- **Ln 7**: `private String syllabusPath;` - File path or link to the syllabus.
- **Ln 9-14**: **Constructor**. Initializes the course object with all its fields.
- **Ln 15-18**: **Getters**. Methods to access the private fields from outside the class.

---

### 1.3 `src/main/java/com/cms/model/Enrollment.java`

This class links a student to a course.

```java
1: package com.cms.model;
...
3: public class Enrollment {
4:     private int id;
5:     private int studentId;
6:     private int courseId;
...
```

**Line-by-Line Explanation:**
- **Ln 4**: `id` - Unique ID for the enrollment record.
- **Ln 5**: `studentId` - The ID of the student enrolling.
- **Ln 6**: `courseId` - The ID of the course they are joining.
- **Ln 8-12**: Constructor to initialize these values.
- **Ln 13-15**: Getters to retrieve values.

---

## 2. Database Layer (DAO & Connection)

These files handle communication with the MySQL database.

### 2.1 `src/main/java/com/cms/util/DBConnection.java`

Manages the connection to the database.

```java
6:     private static final String URL = "jdbc:mysql://127.0.0.1:3306/cmsdb?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
7:     private static final String USER = "projectuser";
8:     private static final String PASS = "StrongPassword123";
...
10:     static {
11:         try {
12:             Class.forName("com.mysql.cj.jdbc.Driver");
...
18:     public static Connection getConnection() throws SQLException {
19:         return DriverManager.getConnection(URL, USER, PASS);
20:     }
```

**Line-by-Line Explanation:**
- **Ln 6**: `URL` - The connection string. Points to localhost port 3306, database `cmsdb`. Includes configuration for SSL (off), Timezone (UTC), and public key retrieval (fix for some connector issues).
- **Ln 7-8**: Database credentials (`projectuser`, `StrongPassword123`).
- **Ln 10-16**: **Static Block**. Runs once when the class is loaded.
- **Ln 12**: `Class.forName(...)` - Loads the MySQL JDBC Driver class into memory so it registers itself with `DriverManager`.
- **Ln 18-20**: `getConnection()` - A static method that returns a strictly typed `Connection` object using the credentials and URL defined above.

### 2.2 `src/main/java/com/cms/dao/UserDAO.java`

Handles database operations for Users (Login, Registration, Fetching Teachers).

**Method: `validateUser` (Login)**
```java
12:     public User validateUser(String username, String password, String role) {
13:         String sql = "SELECT * FROM users WHERE username=? AND password=? AND LOWER(role)=LOWER(?)";
14:         try (Connection con = DBConnection.getConnection();
15:                 PreparedStatement ps = con.prepareStatement(sql)) {
```
- **Ln 13**: SQL query to find a user matching the provided username, password, and role. Uses `LOWER()` to make role check case-insensitive.
- **Ln 14**: **Try-with-resources**. Opens a connection. Automatically closes it when done.
- **Ln 17-19**: Sets the `?` placeholders in the SQL with actual values.
- **Ln 21**: Executes the query.
- **Ln 23-29**: If a result is found (`rs.next()`), creates and returns a new `User` object.

**Method: `registerUser`**
```java
59:     public boolean registerUser(String username, String password, String role) {
60:         if (usernameExists(username)) { ... }
...
65:         String sql = "INSERT INTO users (username, password, role) VALUES (?, ?, ?)";
```
- **Ln 60**: First checks if the username is already taken.
- **Ln 65**: SQL INSERT statement to add a new user.
- **Ln 71**: Converts role to lowercase before saving for consistency.
- **Ln 73**: `executeUpdate()` returns the number of rows affected. If > 0, insertion succeeded.

### 2.3 `src/main/java/com/cms/dao/CourseDAO.java`

Handles Course operations (Add, Delete, Assign Teacher, List).

```java
12:     public void addCourse(String courseName) { ... }
23:     public void addCourseWithSyllabus(String courseName, String syllabusPath) { ... }
```
- **addCourseWithSyllabus**: Inserts a new course with an optional syllabus path.

**Method: `getAllCourses`**
```java
58:     public List<Course> getAllCourses() {
...
60:         String sql = "SELECT * FROM courses";
...
65:                 Integer tId = rs.getObject("teacher_id") == null ? null : rs.getInt("teacher_id");
```
- **Ln 65**: Handles nullable integer. `rs.getInt` returns 0 for nulls in some contexts, so `rs.getObject` checks for true null.

### 2.4 `src/main/java/com/cms/dao/EnrollmentDAO.java`

Handles student enrollments.

```java
23:     public List<Course> getCoursesByStudent(int studentId){
25:         String sql = "SELECT c.* FROM courses c JOIN enrollments e ON c.id=e.course_id WHERE e.student_id=?";
```
- **Ln 25**: Uses a **JOIN** between `courses` and `enrollments` table to directly fetch Course objects that a specific student is enrolled in.

---

## 3. Controllers (Servlets)

Servlets handle HTTP requests from the browser, process logic (via DAOs), and decide which page to show next.

### 3.1 `src/main/java/com/cms/controller/LoginServlet.java`

```java
9: public class LoginServlet extends HttpServlet {
...
13:     protected void doPost(HttpServletRequest req, HttpServletResponse res) ... {
16:         String role = req.getParameter("role");
21:         User user = userDAO.validateUser(username, password, role);
23:         if (user != null) {
24:             HttpSession session = req.getSession();
25:             session.setAttribute("user", user);
```
- **Ln 16-18**: Extracts form data (role, username, password) from the request.
- **Ln 21**: Calls DAO to verify credentials.
- **Ln 25**: Stores the `User` object in the **Session**. This marks the user as "logged in" across all pages.
- **Ln 28-41**: determining the redirect URL based on the user's role (`/admin`, `/teacher`, or `/student`).

### 3.2 `src/main/java/com/cms/controller/RegisterServlet.java`

```java
42:         if (!role.equalsIgnoreCase("student") && !role.equalsIgnoreCase("teacher")) {
43:             req.setAttribute("error", "Invalid role selected");
...
```
- **Ln 42**: Security check. Prevents users from registering as "admin" via this form. Only students and teachers allowed.

### 3.3 `src/main/java/com/cms/controller/AdminServlet.java`

Handles the Admin Dashboard logic.

```java
18:     protected void doGet(HttpServletRequest req, HttpServletResponse res) ... {
20:         List<User> teachers = userDAO.getAllTeachers();
21:         List<Course> courses = courseDAO.getAllCourses();
22:         req.setAttribute("teachers", teachers);
23:         req.setAttribute("courses", courses);
25:         req.getRequestDispatcher("/admin/dashboard.jsp").forward(req, res);
```
- **doGet**: Prepares data for the dashboard. Fetches lists of teachers and courses, attaches them to the request, and forwards to the JSP.
- **doPost**: Handles actions like `addCourse`, `assignTeacher`, `deleteCourse` based on an hidden "action" parameter in the form.

---

## 4. Views (JSP Files)

JavaServer Pages (JSP) are HTML files that can execute Java code to display dynamic content.

### 4.1 `src/main/webapp/index.jsp`
The landing page.
- **Ln 1**: Page directive setting content type.
- **Ln 93**: Navigation bar with links to Login and Register.
- **Ln 109**: Hero section ("Welcome to Course Management System").
- **Ln 121**: Features section displaying 3 cards (Manage Courses, Track Students, etc.).

### 4.2 `src/main/webapp/login.jsp`
Login form.
- **Ln 93**: `<select name="role">` dropdown for choosing Admin/Teacher/Student.
- **Ln 89**: Form submits to `<%=request.getContextPath()%>/LoginServlet`.

### 4.3 `src/main/webapp/student/dashboard.jsp`
The student's main view.

```jsp
260: <% if (allCourses !=null && !allCourses.isEmpty()) {
261:     java.util.Set<Integer> enrolledIds = new java.util.HashSet<>();
...
290:     if(!enrolledIds.contains(c.getId())) { %>
```
- **Logic**: It lists all courses but filters out the ones the student is *already* enrolled in.
- **Ln 301**: Each available course has a form with a "Enroll Now" button that POSTs to `StudentServlet`.

### 4.5 `src/main/webapp/admin/dashboard.jsp`
Complex dashboard for admins.
- **Ln 6**: Security check. If user is not admin, redirect to login.
- **Ln 273**: Loop to populate the "Select Course" dropdown.
- **Ln 319**: Loop (`for(Course c : courses)`) to generating the table of all courses.
- **Ln 350**: Delete button form. Uses a hidden input to send the course ID to delete.

---

## 5. Configuration

### 5.1 `src/main/webapp/WEB-INF/web.xml`
The Deployment Descriptor. Maps URLs to Servlets.

```xml
4:   <servlet>
5:     <servlet-name>LoginServlet</servlet-name>
6:     <servlet-class>com.cms.controller.LoginServlet</servlet-class>
7:   </servlet>
8:   <servlet-mapping>
9:     <servlet-name>LoginServlet</servlet-name>
10:     <url-pattern>/LoginServlet</url-pattern>
11:   </servlet-mapping>
...
28:   <servlet-mapping>
29:     <servlet-name>AdminServlet</servlet-name>
30:     <url-pattern>/admin</url-pattern>
31:   </servlet-mapping>
```
- **Servlet Tag**: Registers the Java class `com.cms.controller.LoginServlet` with the internal name `LoginServlet`.
- **Servlet Mapping**: Tells the server that any request to `/LoginServlet` should be handled by that class.
- **Ln 30**: Maps `AdminServlet` to the URL `/admin`. This makes URLs cleaner (e.g., `localhost:8080/WebProject1/admin`).

