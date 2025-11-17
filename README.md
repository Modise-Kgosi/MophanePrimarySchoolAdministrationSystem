# Mophane Primary School Administration System

A comprehensive web-based application for managing school administration tasks including student records, teacher management, and parent interactions.

## ⚠️ Quick Setup Required

**BEFORE RUNNING THE APPLICATION**: You must update your MySQL database credentials in two files:
1. `src/main/webapp/META-INF/context.xml` - Update `username` and `password` attributes
2. `src/main/java/.../util/DatabaseUtil.java` - Update credentials in `initializeFallbackDataSource()` method

See the [Database Setup](#database-setup) section for detailed instructions.

## Project Overview

This system provides role-based access for three user types:
- **Admin**: Full system management capabilities including student/teacher registration, class management, and system administration
- **Teacher**: Student progress tracking, grade management, and class oversight
- **Parent**: View student progress, academic reports, and school communications

## Technology Stack

- **Backend**: Java Servlets, JSP
- **Frontend**: HTML, CSS, Bootstrap
- **Database**: MySQL
- **Build Tool**: Maven
- **Server**: Apache Tomcat
- **Additional Libraries**: 
  - BCrypt for password hashing
  - Commons DBCP2 for connection pooling
  - MySQL Connector/J for database connectivity
  - OpenPDF for report generation
  - JSTL for dynamic content display

## Prerequisites

- Java 11 or higher
- Apache Tomcat 10.x
- MySQL 8.0 or higher
- Maven 3.6+

## Database Setup

⚠️ **IMPORTANT: You must update database credentials in TWO locations before running the application**

### Step 1: Database Installation and Setup

1. **Install MySQL** and start the MySQL service
2. **Create Database**:
   ```sql
   CREATE DATABASE mophane_school_db;
   ```
3. **Run Database Script**:
   ```bash
   mysql -u root -p mophane_school_db < src/main/resources/sql/database-setup.sql
   ```
4. **Create Database User** (optional but recommended):
   ```sql
   CREATE USER 'school_admin'@'localhost' IDENTIFIED BY 'your_password';
   GRANT ALL PRIVILEGES ON mophane_school_db.* TO 'school_admin'@'localhost';
   FLUSH PRIVILEGES;
   ```

### Step 2: Update Database Credentials (REQUIRED)

**You MUST update your database credentials in both of these files:**

#### File 1: `src/main/webapp/META-INF/context.xml`
```xml
<Context>
    <Resource name="jdbc/MophaneSchoolDB"
              auth="Container"
              type="javax.sql.DataSource"
              maxTotal="20"
              maxIdle="5"
              maxWaitMillis="10000"
              username="YOUR_MYSQL_USERNAME"
              password="YOUR_MYSQL_PASSWORD"
              driverClassName="com.mysql.cj.jdbc.Driver"
              url="jdbc:mysql://localhost:3306/mophane_school_db?useSSL=false&amp;serverTimezone=UTC"/>
</Context>
```

#### File 2: `src/main/java/com/example/mophaneprimaryschooladministrationsystem/util/DatabaseUtil.java`
In the `initializeFallbackDataSource()` method, update these lines:
```java
basicDataSource.setUrl("jdbc:mysql://localhost:3306/mophane_school_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true");
basicDataSource.setUsername("YOUR_MYSQL_USERNAME");  // Change "root" to your username
basicDataSource.setPassword("YOUR_MYSQL_PASSWORD");  // Change "306914022" to your password
```

**Why Both Files?**
- `context.xml`: Primary JNDI datasource configuration for production
- `DatabaseUtil.java`: Fallback configuration for development when JNDI fails

**Default Values to Replace:**
- Current username: `root`
- Current password: `306914022`
- Database name: `mophane_school_db` (you can keep this or change it)
- Host: `localhost:3306` (change if using different host/port)

## Application Deployment

### Method 1: Using WAR File (Recommended)

1. **Build the Application**:
   ```bash
   mvn clean package
   ```

2. **Deploy to Tomcat**:
   - Copy `target/MophanePrimarySchoolAdministrationSystem-1.0-SNAPSHOT.war` to Tomcat's `webapps` directory
   - Rename to `mophane-school.war` for cleaner URL

3. **Start Tomcat**:
   ```bash
   # On macOS/Linux
   ./startup.sh
   
   # On Windows
   startup.bat
   ```

### Method 2: Development Mode

1. **Configure IDE** (IntelliJ IDEA):
   - Add Tomcat server configuration
   - Set deployment artifact to exploded WAR
   - Configure application context path: `/mophane-school`

2. **Run from IDE**:
   - Click Run/Debug configuration
   - Application will be available at `http://localhost:8080/mophane-school`

## Server Configuration

### Tomcat Configuration

1. **Update `conf/context.xml`** (or use the provided `META-INF/context.xml`):
   ```xml
   <Context>
       <Resource name="jdbc/MophaneSchoolDB"
                 auth="Container"
                 type="javax.sql.DataSource"
                 maxActive="100"
                 maxIdle="30"
                 maxWait="10000"
                 username="school_admin"
                 password="your_password"
                 driverClassName="com.mysql.cj.jdbc.Driver"
                 url="jdbc:mysql://localhost:3306/mophane_school_db"/>
   </Context>
   ```

2. **Add MySQL Connector** to Tomcat:
   - Copy `mysql-connector-j-9.4.0.jar` to `TOMCAT_HOME/lib/`

## Environment Variables

Set the following environment variables or update `context.xml`:

```bash
export DB_HOST=localhost
export DB_PORT=3306
export DB_NAME=mophane_school_db
export DB_USER=school_admin
export DB_PASSWORD=your_password
```

## Access Information

### Application URLs
- **Main Application**: `http://localhost:8080/mophane-school`
- **Login Page**: `http://localhost:8080/mophane-school/login.jsp`
- **Registration**: `http://localhost:8080/mophane-school/register.jsp`
- **Admin Dashboard**: `http://localhost:8080/mophane-school/admin-dashboard.jsp`
- **Teacher Dashboard**: `http://localhost:8080/mophane-school/teacher-dashboard.jsp`
- **Parent Dashboard**: `http://localhost:8080/mophane-school/parent-dashboard.jsp`

### Default Admin Credentials
```
Username: admin
Password: 1234567890
```

## Project Structure

```
MophanePrimarySchoolAdministrationSystem/
├── src/
│   ├── main/
│   │   ├── java/com/example/          # Java source code (Models, DAOs, Servlets)
│   │   ├── resources/sql/             # Database scripts
│   │   └── webapp/                    # Web content (JSP, CSS )
│   │       ├── *.jsp                  # Main application pages
│   │       ├── assets/                # Static resources
│   │       ├── common/                # Shared JSP components
│   │       ├── error/                 # Error pages
│   │       ├── META-INF/              # Application metadata
│   │       └── WEB-INF/               # Web application configuration
│   └── test/                          # Test files
├── documentation/                     # UML diagrams and documentation
│   └── PlantUmlDiagrams/             # PlantUML source files and generated images
└── target/                           # Compiled output and WAR file
```

## Core Functionalities

### Student Management
- Add new students with complete registration details
- Modify student information and class assignments
- Delete students and their class assignments
- Search students by various criteria (name, birth certificate, class)
- View detailed student profiles with academic progress

### Teacher Management
- Register new teachers with qualifications
- Assign teachers to classes and subjects
- Search teachers by qualifications and assignments
- Manage teacher-class-subject relationships

### Class and Subject Management
- Create and manage classes (Standard 1-7)
- Define subjects and assign to classes
- Enroll students to specific classes
- View class rosters and student lists

### User Authentication & Authorization
- Secure login system with role-based access
- Session management for maintaining user state
- Cookie-based "Remember Me" functionality
- Registration system for new parents

### Academic Progress Tracking
- Teacher grading system for student performance
- Automatic grade calculation and averaging
- Top 5 students per class ranking
- Progress reports and academic summaries

## Development Instructions

### Building from Source

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd MophanePrimarySchoolAdministrationSystem
   ```

2. **Build with Maven**:
   ```bash
   mvn clean compile
   mvn package
   ```

3. **Run Tests**:
   ```bash
   mvn test
   ```

### Making Changes

1. Java source files are in `src/main/java/com/example/`
2. JSP pages are in `src/main/webapp/`
3. Database changes should be added to `src/main/resources/sql/database-setup.sql`
4. After changes, rebuild with `mvn clean package`

## MVC Architecture Implementation

### Model Layer
- **Java Beans**: Represent core entities (Student, Teacher, Class, Subject)
- **Data Access Objects (DAO)**: Handle database operations with proper separation of concerns
- **Database Connection Pooling**: Uses Commons DBCP2 for efficient connection management

### View Layer
- **JSP Pages**: Render user interface with role-specific dashboards
- **JSTL Tags**: Used for dynamic content display and control flow
- **Bootstrap CSS**: Responsive and user-friendly interface design
- **Common Components**: Shared header and footer for consistent styling

### Controller Layer
- **Java Servlets**: Handle HTTP requests and coordinate between Model and View
- **Session Management**: Secure user authentication and state management
- **Request Routing**: Direct users to appropriate views based on roles and actions

### Data Flow Process
1. **Request**: User submits form data through JSP pages
2. **Controller**: Servlet receives request, validates input, and calls appropriate Model methods
3. **Model**: Performs database operations and returns data to Controller
4. **View**: Controller forwards processed data to appropriate JSP for rendering
5. **Response**: Generated HTML is sent back to the client

## Security Features
- Password hashing using BCrypt library
- Session-based authentication with timeout handling
- Role-based access control (Admin, Teacher, Parent)
- SQL injection prevention through prepared statements
- Input validation on both client and server sides

## Learning Experiences - Reflective Statement

### Development Tools Evaluation

**IntelliJ IDEA:**
- **Benefits**: Excellent Java debugging capabilities, seamless Maven integration, intelligent code completion, and robust refactoring tools
- **Challenges**: Initial complexity in setting up web application configurations and Tomcat integration
- **Outcome**: Significantly improved development productivity once properly configured

**Apache Tomcat Server:**
- **Benefits**: Lightweight servlet container, easy WAR file deployment, excellent documentation
- **Drawbacks**: Configuration complexity for database connections and resource management
- **Solution**: Implemented connection pooling to optimize database performance and resource utilization

### Technologies and Techniques

**Java Servlets:**
- **Benefits**: Direct control over HTTP request/response cycle, powerful session management capabilities
- **Challenges**: Manual handling of state between requests, verbose code for simple operations
- **Solution**: Implemented comprehensive session-based authentication system with role management

**JSP (JavaServer Pages):**
- **Benefits**: Dynamic content generation with seamless Java integration, reusable components
- **Challenges**: Risk of mixing presentation logic with business logic, debugging complexity
- **Solution**: Strict adherence to MVC pattern to maintain clear separation of concerns

**MySQL Database:**
- **Benefits**: Reliable relational database with excellent Java integration, strong ACID compliance
- **Challenges**: Complex relationship management for school administration data, query optimization
- **Solution**: Designed normalized ERD to handle complex relationships efficiently

**JSTL and Expression Language:**
- **Benefits**: Clean separation of logic from presentation, enhanced code readability
- **Implementation**: Used across multiple JSPs for dynamic content rendering and control flow

### Implementation Challenges and Solutions

**Challenge 1: User Role Management**
- **Issue**: Different access levels required for Admin, Teacher, and Parent roles
- **Solution**: Implemented comprehensive role-based routing in servlets with session validation and access control filters

**Challenge 2: Database Connection Management**
- **Issue**: Connection leaks causing performance degradation and resource exhaustion
- **Solution**: Implemented connection pooling using Commons DBCP2 with proper connection lifecycle management

**Challenge 3: Data Validation and Security**
- **Issue**: Ensuring data integrity across different user inputs and preventing security vulnerabilities
- **Solution**: Comprehensive server-side validation in servlets with client-side JavaScript support and BCrypt password hashing

**Challenge 4: Session State Management**
- **Issue**: Maintaining user state across multiple requests while ensuring security
- **Solution**: Implemented secure session management with timeout handling and cookie-based "Remember Me" functionality

### Benefits of Java Web Technologies

**Dynamic Content Generation:**
- JSP enables real-time data display from database with conditional rendering
- Session-based personalization provides role-specific user experiences
- JSTL tags facilitate clean, maintainable template code

**Enterprise-Grade Scalability:**
- Servlet container efficiently handles multiple concurrent users
- Database connection pooling supports high user loads
- Modular MVC architecture allows easy feature additions and maintenance

**Security and Reliability:**
- Built-in session management provides secure user authentication
- Prepared statements prevent SQL injection attacks
- BCrypt hashing ensures password security

### Drawbacks and Limitations

**Development Complexity:**
- Steeper learning curve compared to modern frameworks like Spring Boot
- Manual session management requirements increase development time
- Verbose configuration files (web.xml) require careful maintenance

**Performance Considerations:**
- JSP compilation overhead impacts initial page load times
- Manual database query optimization requirements
- Session memory management becomes critical with increased user load

**Modern Framework Comparison:**
- More boilerplate code required compared to annotation-based frameworks
- Limited built-in support for REST APIs and modern web standards
- Manual dependency management complexity

### Methodological Insights

**MVC Architecture Implementation:**
- Early architectural decisions significantly impacted development efficiency
- Clear separation of concerns improved code maintainability and testing
- Consistent naming conventions enhanced team collaboration

**Database Design Approach:**
- Normalized database design prevented data redundancy and ensured consistency
- Proper indexing strategy improved query performance
- Foreign key constraints maintained data integrity

**Testing and Quality Assurance:**
- Regular testing of user workflows helped identify issues early in development
- Session management testing revealed critical security considerations
- Cross-browser testing ensured consistent user experience

### Lessons Learned

1. **Architecture Planning**: Thorough upfront design of MVC components prevented major refactoring later
2. **Security First Approach**: Implementing authentication and authorization early saved significant development time
3. **Performance Monitoring**: Regular testing with connection pooling revealed optimization opportunities
4. **Documentation Value**: Maintaining UML diagrams throughout development improved communication and future maintenance
5. **Technology Selection**: Understanding legacy technology advantages helps in enterprise environment integration

### Future Development Considerations

**Technology Evolution:**
- Modern frameworks provide better developer experience but require understanding of underlying concepts
- Microservices architecture could improve scalability for larger school systems
- API-first design would enable mobile application development

**Professional Development:**
- Experience with traditional Java web technologies provides strong foundation for modern frameworks
- Understanding of session management and security principles applies across technologies
- Database design skills remain relevant regardless of framework choice

This project successfully demonstrates enterprise Java web development principles while providing practical experience with technologies still widely used in educational and enterprise environments. The comprehensive understanding of MVC architecture, security implementation, and database integration provides a solid foundation for advanced web development projects.

## Troubleshooting

### Common Issues

1. **Database Connection Failed**:
   - ⚠️ **MOST COMMON ISSUE**: Verify you updated database credentials in BOTH files:
     - `src/main/webapp/META-INF/context.xml`
     - `src/main/java/.../util/DatabaseUtil.java` (in `initializeFallbackDataSource()` method)
   - Verify MySQL is running: `brew services start mysql` (macOS) or `service mysql start` (Linux)
   - Check that your MySQL username and password are correct
   - Ensure the database `mophane_school_db` exists
   - Check if MySQL is running on port 3306: `netstat -an | grep 3306`

2. **404 Error on Application Access**:
   - Check WAR file deployment in `webapps` directory
   - Verify Tomcat is running: `ps aux | grep tomcat`
   - Check application context path configuration

3. **Login Issues**:
   - Verify database tables are created using the setup script
   - Check default admin credentials
   - Review server logs for authentication errors

4. **Build Issues**:
   - Ensure Java 11+ is installed: `java -version`
   - Check Maven installation: `mvn -version`
   - Clear Maven cache: `mvn clean`

### Database Connection Checklist

If you're having database issues, verify:
- [ ] MySQL service is running
- [ ] Database `mophane_school_db` exists
- [ ] Updated username in `context.xml`
- [ ] Updated password in `context.xml`
- [ ] Updated username in `DatabaseUtil.java`
- [ ] Updated password in `DatabaseUtil.java`
- [ ] Rebuilt the application after changes: `mvn clean package`

### Log Files
- Tomcat logs: `TOMCAT_HOME/logs/catalina.out`
- Application logs: Check Tomcat console output
- Maven build logs: Available in terminal during build process

## Documentation

Complete project documentation including UML diagrams is available in the `documentation/PlantUmlDiagrams/` directory:

### UML Diagrams
- **Use Case Diagram**: Shows interactions between user roles (Admin, Teacher, Parent) and system
- **Class Diagram**: Illustrates relationships between key entities (Student, Teacher, Class, Subject)
- **Sequence Diagram**: Details the user login process and student progress viewing workflow
- **Entity-Relationship Diagram (ERD)**: Represents database structure with tables, relationships, and constraints

### Generated Images
All diagrams are available as PNG images in `documentation/PlantUmlDiagrams/images/` for easy viewing and inclusion in reports.

## Testing

### Manual Testing Procedures
1. **User Authentication**: Test login/logout for all user roles
2. **Student Management**: Verify CRUD operations for student records
3. **Grade Management**: Test teacher grading functionality and calculations
4. **Search Functionality**: Validate search across different entities
5. **Session Management**: Test session timeout and concurrent user access

### Browser Compatibility
- Tested on Chrome 90+, Firefox 88+, Safari 14+
- Responsive design works on desktop and mobile devices

## Performance Considerations

- **Database Connection Pooling**: Optimized for up to 100 concurrent connections
- **Session Management**: Efficient memory usage with session timeout
- **Static Resource Caching**: Images and CSS files cached for better performance
- **Query Optimization**: Indexed database tables for faster search operations

## Future Enhancements

- Email notification system for parents
- Mobile application development
- Advanced reporting with charts and graphs
- Integration with government education databases
- Online payment system for school fees

## Support

For technical support or questions about deployment:
- Check the troubleshooting section above
- Review log files for error details
- Refer to the comprehensive documentation in the `documentation/` directory
- Contact the development team for assistance

---