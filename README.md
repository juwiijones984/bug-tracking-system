# 🐛 Bug Tracker System - Java Web Application

A complete enterprise-grade bug tracking system built with Java servlets, JSP, and MySQL. This system enables teams to efficiently manage software bugs from reporting to resolution with role-based access control.

## 🎯 Overview

This is a **three-tier web application** that transforms bug tracking into a streamlined workflow:
- **Users** report bugs through an intuitive interface
- **Admins** assign bugs to developers and monitor progress
- **Developers** update bug status as they work toward resolution

The system features a complete MVC architecture with session management, database persistence, and responsive web interfaces.

---

## ✨ Key Features

### 🔐 **Authentication & Authorization**
- User registration and login system
- Role-based access control (Admin/Developer/User)
- Secure session management
- Password-based authentication

### 🐛 **Bug Lifecycle Management**
- **Report**: Users can submit detailed bug reports with titles and descriptions
- **Assign**: Admins assign bugs to available developers
- **Track**: Developers update bug status (Open → In Progress → Resolved)
- **Monitor**: Real-time status tracking across all bugs

### 📊 **Dashboard Views**
- **User Dashboard**: Personal bug reporting and tracking
- **Developer Dashboard**: Assigned bugs with status update capabilities
- **Admin Dashboard**: System overview with bug assignment controls
- **Public Bug List**: View all reported bugs (read-only)

### 🗄️ **Database Integration**
- MySQL database with normalized schema
- Automatic database initialization on startup
- Sample data for immediate testing
- Proper foreign key relationships

---

## 🏗️ Architecture

### **Three-Tier Design**
```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Presentation  │    │   Business Logic │    │     Data        │
│     Layer       │◄──►│      Layer       │◄──►│     Layer       │
│   (JSP Pages)   │    │  (Servlets)      │    │   (MySQL DB)    │
└─────────────────┘    └──────────────────┘    └─────────────────┘
```

### **Technology Stack**
- **Backend**: Jakarta Servlet API 5.0, Java 11+
- **Frontend**: JSP, JSTL, HTML5, CSS3
- **Database**: MySQL 8.0+ with JDBC
- **Build Tool**: Maven 3.x
- **Server**: Embedded Tomcat (via Maven plugin)
- **Architecture**: MVC Pattern

---

## 🚀 Quick Start

### Prerequisites
- **Java 11+** (JDK)
- **Maven 3.6+**
- **MySQL 8.0+** (running locally)
- **Git** (for cloning)

### Installation & Setup

1. **Clone the Repository**
   ```bash
   git clone <your-repository-url>
   cd bug-tracker-system
   ```

2. **Setup Database**
   ```sql
   CREATE DATABASE signup;
   ```
   *Note: Database tables are created automatically on first run*

3. **Build and Run**
   ```bash
   # Clean and build the project
   mvn clean package

   # Run with embedded Tomcat
   mvn tomcat7:run
   ```

4. **Access the Application**
   - Open browser: `http://localhost:8080/login.jsp`
   - Register a new account or use sample accounts below

---

## 👥 User Roles & Sample Accounts

### **Available Roles**
- **Admin**: Full system access, bug assignment, user management
- **Developer**: Bug status updates, assigned bug tracking
- **User**: Bug reporting, personal bug monitoring

### **Sample Test Accounts**
| Role | Email | Password |
|------|-------|----------|
| Admin | admin@example.com | admin123 |
| Developer | dev@example.com | dev123 |
| User | user@example.com | user123 |

---

## 📋 System Workflow

### **For Users:**
1. **Register/Login** → Access user dashboard
2. **Report Bug** → Fill title and description
3. **View Status** → Monitor reported bugs
4. **Logout** → Secure session termination

### **For Developers:**
1. **Login** → Access developer dashboard
2. **View Assigned Bugs** → See assigned tasks
3. **Update Status** → Change from Open → In Progress → Resolved
4. **Track Progress** → Monitor completion status

### **For Admins:**
1. **Login** → Access admin dashboard
2. **View Statistics** → Total, open, resolved bugs
3. **Assign Developers** → Match bugs to available developers
4. **Monitor System** → Oversee all bug activities

---

## 🗂️ Project Structure

```
bug-tracker-system/
├── src/main/
│   ├── java/com/bugtracker/          # Servlet classes
│   │   ├── LoginServlet.java         # Authentication
│   │   ├── RegisterServlet.java      # User registration
│   │   ├── ReportBugServlet.java     # Bug submission
│   │   ├── GetReportedBugsServlet.java # Bug listing
│   │   ├── AssignDeveloperServlet.java # Admin assignments
│   │   ├── UpdateBugStatusServlet.java # Status updates
│   │   ├── LogoutServlet.java        # Session termination
│   │   ├── DBConnection.java         # Database utilities
│   │   └── DatabaseInitializer.java  # Auto DB setup
│   ├── resources/                    # Static resources
│   └── webapp/                       # Web content
│       ├── WEB-INF/web.xml           # Servlet configuration
│       ├── login.jsp                 # Login page
│       ├── register.jsp              # Registration page
│       ├── user.jsp                  # User dashboard
│       ├── developer_dashboard.jsp   # Developer interface
│       ├── admin_dashboard.jsp       # Admin interface
│       └── buglist.jsp               # Public bug list
├── pom.xml                           # Maven configuration
└── README.md                         # This file
```

---

## 🔧 Configuration

### **Database Configuration** (`DBConnection.java`)
```java
private static final String URL = "jdbc:mysql://localhost:3306/signup";
private static final String USER = "root";        // Change as needed
private static final String PASSWORD = "password"; // Change as needed
```

### **Server Configuration** (`pom.xml`)
- **Port**: 8080 (configurable in tomcat plugin)
- **Context Path**: Root (/)
- **Packaging**: WAR file for deployment

---

## 🧪 Testing the Application

### **Manual Testing Steps:**

1. **User Registration & Login**
   - Register new account
   - Login with credentials
   - Verify role-based redirect

2. **Bug Reporting**
   - Submit bug with title and description
   - Verify bug appears in user dashboard

3. **Admin Assignment**
   - Login as admin
   - Assign bug to developer
   - Verify assignment in database

4. **Developer Updates**
   - Login as developer
   - Update bug status
   - Verify status change

5. **Public Bug List**
   - Access buglist.jsp
   - Verify all bugs are visible

### **Database Verification**
```sql
-- Check users
SELECT * FROM users;

-- Check bug reports
SELECT * FROM bug_reports;

-- Check assignments
SELECT * FROM assignments;
```

---

## 🚢 Deployment Options

### **Development (Embedded Tomcat)**
```bash
mvn tomcat7:run
```

### **Production (External Tomcat)**
1. Build WAR: `mvn clean package`
2. Deploy `target/bug-tracker-system-1.0-SNAPSHOT.war` to Tomcat
3. Access via: `http://your-server:8080/bug-tracker-system-1.0-SNAPSHOT/login.jsp`

### **Docker Deployment**
```dockerfile
FROM tomcat:9-jdk11
COPY target/*.war /usr/local/tomcat/webapps/
EXPOSE 8080
```

---

## 🤝 Contributing

1. Fork the repository
2. Create feature branch: `git checkout -b feature/new-feature`
3. Commit changes: `git commit -m 'Add new feature'`
4. Push to branch: `git push origin feature/new-feature`
5. Create Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 🆘 Troubleshooting

### **Database Connection Issues**
- Ensure MySQL is running on localhost:3306
- Verify database name is "signup"
- Check username/password in DBConnection.java

### **Port Conflicts**
- Change port in pom.xml tomcat plugin if 8080 is busy
- Alternative: `mvn tomcat7:run -Dmaven.tomcat.port=9090`

### **Build Issues**
- Ensure Java 11+ is installed
- Run `mvn clean` to clear cache
- Check Maven version: `mvn -v`

---

## 📞 Support

For issues or questions:
- Check the troubleshooting section above
- Review the code comments for implementation details
- Test with the provided sample accounts

---

**Happy Bug Tracking! 🐛✨**
"# bug-tracking-system"  
