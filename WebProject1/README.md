# Course Management System (CMS)

## 📚 Project Overview
A comprehensive course management system built using **Servlet and JSP** technology. This web application simulates the functionalities of an online course management system with role-based access control for Admins, Teachers, and Students.

## ✨ Features

### 🔐 Authentication & Authorization
- **User Registration**: Students and teachers can create accounts
- **Secure Login**: Role-based login (Admin, Teacher, Student)
- **Session Management**: Secure session handling with logout functionality

### 👨‍💼 Admin Features (R-3)
- ➕ Add new courses to the system
- 👨‍🏫 Assign teachers to courses
- 🗑️ Delete courses from the system
- 📊 View all courses and teacher assignments
- 📋 View list of all teachers

### 🎓 Student Features (R-4)
- 📖 Browse all available courses
- ✅ Enroll in courses
- 📝 View enrolled courses
- 🚀 Quick enrollment using Course ID

### 👨‍🏫 Teacher Features (R-5)
- 📚 View assigned courses
- 👥 View students enrolled in each course
- 📊 View quick statistics

## 🛠️ Technology Stack

### Backend
- **Java Servlets**: For handling HTTP requests and business logic
- **JSP (JavaServer Pages)**: For dynamic page rendering
- **JDBC**: For database connectivity
- **MySQL**: Relational database management

### Frontend
- **HTML5**: Page structure
- **CSS3**: Custom styling with gradients and animations
- **Bootstrap 5.3.3**: Responsive UI framework
- **JavaScript**: For client-side interactions

## 📁 Project Structure

```
WebProject1/
├── src/main/
│   ├── java/com/cms/
│   │   ├── controller/
│   │   │   ├── AdminServlet.java       # Admin operations
│   │   │   ├── StudentServlet.java     # Student operations
│   │   │   ├── TeacherServlet.java     # Teacher operations
│   │   │   ├── LoginServlet.java       # Authentication
│   │   │   ├── RegisterServlet.java    # User registration
│   │   │   └── LogoutServlet.java      # Session termination
│   │   ├── dao/
│   │   │   ├── UserDAO.java            # User database operations
│   │   │   ├── CourseDAO.java          # Course database operations
│   │   │   └── EnrollmentDAO.java      # Enrollment operations
│   │   ├── model/
│   │   │   ├── User.java               # User entity
│   │   │   ├── Course.java             # Course entity
│   │   │   └── Enrollment.java         # Enrollment entity
│   │   └── util/
│   │       └── DBConnection.java       # Database connection utility
│   └── webapp/
│       ├── WEB-INF/
│       │   └── web.xml                 # Servlet mappings
│       ├── admin/
│       │   └── dashboard.jsp           # Admin dashboard
│       ├── student/
│       │   └── dashboard.jsp           # Student dashboard
│       ├── teacher/
│       │   └── dashboard.jsp           # Teacher dashboard
│       ├── index.jsp                   # Landing page
│       ├── login.jsp                   # Login page
│       └── register.jsp                # Registration page
```

## 🗄️ Database Schema

### Users Table
```sql
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL
);
```

### Courses Table
```sql
CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    syllabus_path VARCHAR(255),
    FOREIGN KEY (teacher_id) REFERENCES users(id) ON DELETE SET NULL
);
```

### Enrollments Table
```sql
CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    UNIQUE KEY unique_enrollment (student_id, course_id)
);
```

## 🚀 Setup Instructions

### Prerequisites
- JDK 8 or higher
- Apache Tomcat 9.0 or higher
- MySQL 8.0 or higher
- Eclipse IDE or IntelliJ IDEA (optional)

### Database Setup

1. **Create Database**:
```sql
CREATE DATABASE cmsdb;
USE cmsdb;
```

2. **Create Tables**: Execute the SQL schema provided above

3. **Insert Sample Admin User**:
```sql
INSERT INTO users (username, password, role) VALUES ('admin', 'admin123', 'admin');
```

### Application Configuration

1. **Update Database Connection** in `DBConnection.java`:
```java
private static final String URL = "jdbc:mysql://127.0.0.1:3306/cmsdb?useSSL=false&serverTimezone=UTC";
private static final String USER = "your_db_username";
private static final String PASS = "your_db_password";
```

2. **Add MySQL Connector JAR**:
   - Download `mysql-connector-java.jar`
   - Place in `WebProject1/src/main/webapp/WEB-INF/lib/`

3. **Add Servlet API JAR** (if not using Maven/Gradle):
   - Add `servlet-api.jar` to build path

### Deployment

#### Using Eclipse:
1. Right-click project → Run As → Run on Server
2. Select your Tomcat server
3. Access application at `http://localhost:8080/WebProject1/`

#### Manual Deployment:
1. Build WAR file: `jar -cvf WebProject1.war *`
2. Copy WAR to Tomcat's `webapps` directory
3. Start Tomcat server
4. Access at `http://localhost:8080/WebProject1/`

## 👤 Default Credentials

### Admin:
- **Username**: admin
- **Password**: admin123
- **Role**: admin

### Test Accounts:
Create additional users via the registration page or insert manually:
```sql
INSERT INTO users (username, password, role) VALUES 
    ('teacher1', 'pass123', 'teacher'),
    ('student1', 'pass123', 'student');
```

## 🎯 Usage Guide

### For Admins:
1. Login with admin credentials
2. Add courses using "Add New Course" form
3. Assign teachers to courses
4. View and manage all courses

### For Teachers:
1. Register as a teacher or use existing credentials
2. View assigned courses (admin must assign first)
3. Click on a course to see enrolled students
4. Track student enrollments

### For Students:
1. Register as a student
2. Browse available courses
3. Click "Enroll Now" to join a course
4. View enrolled courses in the sidebar

## 🎨 Design Highlights

- **Modern UI**: Gradient backgrounds and smooth transitions
- **Responsive Design**: Works on desktop, tablet, and mobile
- **Color-Coded Roles**: 
  - Admin: Purple gradient
  - Student: Orange/Peach gradient
  - Teacher: Blue/Pink gradient
- **Intuitive Navigation**: Clear role-based dashboards
- **Visual Feedback**: Alerts, badges, and hover effects

## 📋 Project Requirements Met

✅ **R-1**: Three user types (Admin, Teacher, Student) implemented
✅ **R-2**: Authentication with username/password and registration
✅ **R-3**: Admin can add courses and assign teachers
✅ **R-4**: Students can register for and view courses
✅ **R-5**: Teachers can view courses and enrolled students

## 🔧 Troubleshooting

### Common Issues:

**Database Connection Error**:
- Verify MySQL is running
- Check database credentials in `DBConnection.java`
- Ensure database `cmsdb` exists

**Servlet Not Found (404)**:
- Check `web.xml` servlet mappings
- Verify servlet-api.jar is in build path
- Clean and rebuild project

**Session Issues**:
- Clear browser cookies
- Check session timeout in `web.xml`

## 📝 Code Documentation

All servlets and DAO classes include:
- JavaDoc comments explaining purpose
- Inline comments for complex logic
- Clear method naming conventions
- Proper exception handling

## 🚧 Future Enhancements

- Password encryption (BCrypt)
- Email notifications
- Course materials upload
- Student grades management
- Attendance tracking
- Search and filter functionality
- Profile management
- Password reset feature

## 👥 Contributors

This project was developed as part of the CSE-446 Web Engineering Lab course.

## 📄 License

This project is for educational purposes only.

---

**Course**: CSE-446 Web Engineering Lab  
**Institution**: [Your University Name]  
**Semester**: [Semester/Year]
