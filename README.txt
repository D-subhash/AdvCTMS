CRICKET TOURNAMENT MANAGEMENT SYSTEM (CTMS)
===========================================

PROJECT LAYERS
--------------
com.model   : Java classes that hold project data.
com.dao     : JDBC code that communicates with MySQL.
com.service : Servlets that receive browser requests and call DAO methods.
JSP files   : User interface pages.
assets      : CSS styling.

IMPORT INTO ECLIPSE
-------------------
1. Extract this ZIP file.
2. In Eclipse, select File > Import > General > Existing Projects into Workspace.
3. Browse to the extracted CricketTournamentManagementSystem folder.
4. Select the project and click Finish.
5. Configure Apache Tomcat 8.5 or 9 with a Java EE / javax.servlet runtime.

DATABASE SETUP
--------------
1. Open MySQL Workbench.
2. Open database/ctms.sql and execute the complete script.
3. Open src/main/java/com/dao/ConnectionManager.java.
4. Update the MySQL username and password to match your computer.
   The current example uses username root and password root.

RUN THE PROJECT
---------------
1. Right-click the project and choose Run As > Run on Server.
2. Select your configured Tomcat server.
3. Open http://localhost:8080/CricketTournamentManagementSystem/

DEMO ADMIN ACCOUNT
------------------
Email: admin@ctms.com
Password: admin123

SERVLET URLS
------------
/login, /register, /logout, /dashboard, /players, /teams, /tournaments, /matches

IMPLEMENTED FEATURES
--------------------
- User registration and login.
- Dashboard counts.
- Add, list and delete players, teams, tournaments and matches.
- Match validation prevents selecting the same team twice.
- Login role is read from the users table instead of inferred from the email.

IMPORTANT
---------
- Passwords in this academic starter project are still stored as plain text.
  Do not use this authentication design for a public or production website.
- Change the sample database credentials before running the project.
- This project has been Java-compiled against the Servlet 3.1 API. JSP rendering,
  MySQL connectivity and browser behavior still need to be tested in your local
  Eclipse/Tomcat/MySQL setup.
- Edit/update flows and live scoring are not included.
