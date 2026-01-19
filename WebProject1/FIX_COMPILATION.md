# Quick Fix for ClassNotFoundException

## Problem
Tomcat cannot find the servlet classes because they haven't been compiled yet.

## Solution - Compile in Eclipse

### Method 1: Automatic Build (Recommended)
1. In Eclipse, go to **Project** menu
2. Make sure **"Build Automatically"** is checked ✓
3. Right-click on **WebProject1** project
4. Select **Clean...** 
5. Click **Clean**
6. Eclipse will automatically rebuild

### Method 2: Manual Build
1. In Eclipse, right-click on **WebProject1** project
2. Select **Build Project**

### Method 3: Clean and Rebuild
1. Go to **Project** → **Clean...**
2. Select **WebProject1**
3. Click **Clean**
4. Eclipse will rebuild automatically

## Verification
After building, check that `.class` files exist:
- Location: `src/main/webapp/WEB-INF/classes/com/cms/controller/`
- Expected files:
  - `LoginServlet.class`
  - `RegisterServlet.class`
  - `AdminServlet.class`
  - `StudentServlet.class`
  - `TeacherServlet.class`
  - `LogoutServlet.class`

## Then Restart Tomcat
1. In Eclipse **Servers** tab (bottom panel)
2. Right-click on **Tomcat v9.0 Server**
3. Select **Clean...** and **OK**
4. Right-click again → **Restart**

## Test
- Access: http://localhost:8080/WebProject1/
- Login with: username `admin`, password `admin123`

---

**If still getting errors**, check:
1. MySQL is running
2. Database `cmsdb` exists (run `database_setup.sql`)
3. Database credentials in `DBConnection.java` are correct
