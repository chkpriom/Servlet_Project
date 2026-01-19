# Database Implementation Explanation

This document provides a detailed overview of the database implementation in the Course Management System (CMS) project.

## 1. Overview
The project uses **JDBC (Java Database Connectivity)** to interact with a **MySQL** database.
- **Database Name**: `cmsdb`
- **Driver**: `com.mysql.cj.jdbc.Driver` (MySQL Connector/J)
- **Architecture**: DAO (Data Access Object) pattern is used to separate database logic from business logic.

## 2. Database Schema
The schema is defined in `database_setup.sql` and consists of three main tables:

### `users` Table
Stores authentication and role information.
- **Columns**:
  - `id` (INT, PK, Auto Increment): Unique user ID.
  - `username` (VARCHAR): Unique username.
  - `password` (VARCHAR): User password (stored as plain text in this implementation, though hashing is recommended for production).
  - `role` (VARCHAR): User role, restricted to `admin`, `teacher`, or `student`.

### `courses` Table
Stores course details.
- **Columns**:
  - `id` (INT, PK, Auto Increment): Unique course ID.
  - `course_name` (VARCHAR): Name of the course.
  - `teacher_id` (INT, FK): References `users.id` (must be a teacher).
  - `syllabus_path` (VARCHAR): Path to the syllabus file.
  - `created_at` (TIMESTAMP): Creation timestamp.

### `enrollments` Table
Manages user enrollments in courses.
- **Columns**:
  - `id` (INT, PK, Auto Increment): Unique enrollment ID.
  - `student_id` (INT, FK): References `users.id`.
  - `course_id` (INT, FK): References `courses.id`.
  - `enrollment_date` (TIMESTAMP): Date of enrollment.
- **Constraints**:
  - `unique_enrollment`: A student cannot enroll in the same course twice.
  - Includes cascading deletes (if a user or course is deleted, related enrollments are removed).

## 3. Java Implementation Details

### Connection Handling (`DBConnection.java`)
Located in `com.cms.util`.
- **Purpose**: Provides a central utility to obtain database connections.
- **Mechanism**:
  - Loads the driver: `Class.forName("com.mysql.cj.jdbc.Driver")`.
  - Establishes connection: `DriverManager.getConnection(URL, USER, PASS)`.
- **Configuration**:
  - URL: `jdbc:mysql://127.0.0.1:3306/cmsdb?useSSL=false&allowPublicKeyRetrieval=true`
  - Credentials are currently hardcoded in the class.

### Data Access Objects (DAOs)
Located in `com.cms.dao`. Each DAO class manages operations for a specific entity.

#### `UserDAO`
- **Responsibilities**: User validation (login), registration, and retrieving user lists (e.g., getting all teachers).
- **Key Methods**:
  - `validateUser(username, password, role)`: Checks credentials against the database.
  - `registerUser(username, password, role)`: Inserts a new user if the username doesn't exist.
  - `usernameExists(username)`: Helper to prevent duplicates.

#### `CourseDAO` (Inferred)
- **Responsibilities**: CRUD operations for courses.
- **Likely Methods**: Add course, get courses by ID or teacher, delete course.

#### `EnrollmentDAO` (Inferred)
- **Responsibilities**: Manage student course enrollments.
- **Likely Methods**: Enroll student, get courses for a student, remove enrollment.

## 4. Best Practices Observed
- **PreparedStatement**: The code uses `PreparedStatement` (e.g., `ps.setString(1, username)`) instead of string concatenation. This is crucial for preventing **SQL Injection** attacks.
- **Resource Management**: Uses `try-with-resources` blocks (e.g., `try (Connection con = ...; PreparedStatement ps = ...)`) to automatically close connections and statements, preventing memory leaks.

## 5. Potential Improvements
- **Security**: Passwords should be hashed (e.g., using BCrypt) before storage, not stored as plain text.
- **Configuration**: Database credentials should be moved to a properties file (e.g., `application.properties`) instead of being hardcoded in `DBConnection.java`.
- **Connection Pooling**: For higher load, implementing a connection pool (like HikariCP) would be more efficient than creating a new connection for every request.
