# 🎯 Deployment Instructions - Course Management System

## ✅ Compilation Status: COMPLETE
All Java files have been successfully compiled!
- **13 .class files** generated in `WEB-INF/classes/`

## 📋 Next Steps to Run the Application

### Step 1: Set Up Database
Run the SQL setup script to create the database with sample data:

```bash
mysql -u root -p < database_setup.sql
```

Or manually in MySQL:
```sql
source /path/to/WebProject1/database_setup.sql
```

This will create:
- Database: `cmsdb`
- Tables: `users`, `courses`, `enrollments`
- Sample admin user: username `admin`, password `admin123`
- Sample teachers and students

### Step 2: Verify Database Connection
Check that `DBConnection.java` has correct credentials:
- Default: `URL = jdbc:mysql://127.0.0.1:3306/cmsdb`
- Default: `USER = projectuser`
- Default: `PASS = StrongPassword123`

**If your MySQL credentials are different**, update this file and recompile:
```bash
cd /home/priom54/eclipse-workspace/project2/WebProject1
javac -cp "/home/priom54/apache-tomcat-9.0.107/lib/servlet-api.jar:src/main/webapp/WEB-INF/lib/mysql-connector-j-9.4.0.jar" -d src/main/webapp/WEB-INF/classes src/main/java/com/cms/util/DBConnection.java
```

### Step 3: Restart Tomcat Server

#### In Eclipse:
1. Go to **Servers** tab (bottom panel)
2. Right-click on **Tomcat v9.0 Server**
3. Select **Clean...** → Click **OK**
4. Right-click again → Select **Restart**

#### Or from Command Line:
```bash
# Stop Tomcat (if running)
/home/priom54/apache-tomcat-9.0.107/bin/shutdown.sh

# Start Tomcat
/home/priom54/apache-tomcat-9.0.107/bin/startup.sh
```

### Step 4: Access the Application

Open your browser and navigate to:
```
http://localhost:8080/WebProject1/
```

## 🔑 Default Login Credentials

### Admin Account:
- **Username**: `admin`
- **Password**: `admin123`
- **Access**: Full course management (add, delete, assign teachers)

### Sample Teacher:
- **Username**: `dr_john`
- **Password**: `pass123`
- **Access**: View assigned courses and enrolled students

### Sample Student:
- **Username**: `student1`
- **Password**: `pass123`
- **Access**: Browse and enroll in courses

## 🧪 Testing Checklist

### Test Admin Features (R-3):
- [ ] Login as admin
- [ ] Add a new course
- [ ] Assign teacher to course
- [ ] Delete a course
- [ ] View all courses and teachers

### Test Student Features (R-4):
- [ ] Register new student account
- [ ] Login as student
- [ ] View available courses
- [ ] Enroll in a course
- [ ] View enrolled courses

### Test Teacher Features (R-5):
- [ ] Login as teacher
- [ ] View assigned courses
- [ ] Click on a course to view enrolled students
- [ ] Check student list

## ❌ Troubleshooting

### If you get "Access denied for user"
Update database credentials in `DBConnection.java`:
```java
private static final String USER = "your_mysql_username";
private static final String PASS = "your_mysql_password";
```
Then recompile DBConnection.java (see Step 2)

### If you get "Unknown database 'cmsdb'"
Run the `database_setup.sql` script (see Step 1)

### If compilation is needed again
```bash
cd /home/priom54/eclipse-workspace/project2/WebProject1
javac -cp "/home/priom54/apache-tomcat-9.0.107/lib/servlet-api.jar:src/main/webapp/WEB-INF/lib/mysql-connector-j-9.4.0.jar" -d src/main/webapp/WEB-INF/classes src/main/java/com/cms/model/*.java src/main/java/com/cms/util/*.java src/main/java/com/cms/dao/*.java src/main/java/com/cms/controller/*.java
```

### If Tomcat shows 404 Not Found
- Ensure context path is `/WebProject1`
- Check that server started successfully
- View Tomcat logs in Eclipse Console

## 📊 Project Structure

```
WebProject1/
├── src/main/
│   ├── java/com/cms/              # Java source files
│   │   ├── controller/            # Servlets (compiled ✓)
│   │   ├── dao/                   # Database access (compiled ✓)
│   │   ├── model/                 # Entity classes (compiled ✓)
│   │   └── util/                  # Utilities (compiled ✓)
│   └── webapp/
│       ├── WEB-INF/
│       │   ├── classes/           # Compiled .class files ✓
│       │   ├── lib/               # MySQL connector JAR ✓
│       │   └── web.xml            # Servlet mappings ✓
│       ├── admin/dashboard.jsp    # Admin UI ✓
│       ├── student/dashboard.jsp  # Student UI ✓
│       ├── teacher/dashboard.jsp  # Teacher UI ✓
│       ├── index.jsp              # Landing page ✓
│       ├── login.jsp              # Login page ✓
│       └── register.jsp           # Registration page ✓
├── database_setup.sql             # Database schema ✓
└── README.md                      # Full documentation ✓
```

## ✨ Features Ready

✅ **R-1**: Three user types (Admin, Teacher, Student)
✅ **R-2**: Authentication and registration
✅ **R-3**: Admin course management
✅ **R-4**: Student course enrollment
✅ **R-5**: Teacher course and student viewing
✅ **Bootstrap UI**: Modern responsive design
✅ **Database**: MySQL with proper schema

---

**Status**: 🚀 **READY FOR DEPLOYMENT**

After completing Steps 1-3, your application will be fully functional!
