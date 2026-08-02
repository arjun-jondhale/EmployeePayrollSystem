# Employee Payroll Management System

A standard, plain **Eclipse Dynamic Web Project** (non-Maven) designed for Java 8. It uses **Java Servlets, JSP, JSTL, JDBC**, and **MySQL** for backend database management.

---

## 📁 Project Directory Structure

```text
EmployeePayroll/
 ├── src/
 │    ├── com/payroll/
 │    │    ├── controller/        # Servlet Controllers (GET/POST handlers - No annotations)
 │    │    ├── dao/               # JDBC Data Access Objects
 │    │    ├── filter/            # Session Authentication Filters (No annotations)
 │    │    ├── model/             # Entity JavaBeans
 │    │    ├── service/           # Service layer placeholder
 │    │    └── util/              # Database connection helper (DBConnection.java)
 │    └── schema.sql              # MySQL schema & seed script
 ├── WebContent/                  # Dynamic web resources & templates
 │    ├── admin/                  # Admin module JSP templates
 │    ├── employee/               # Employee module JSP templates
 │    ├── css/                    # Stylesheets (style.css)
 │    ├── js/                     # JavaScript routines (script.js)
 │    ├── images/                 # Dynamic image assets
 │    └── WEB-INF/
 │         ├── web.xml            # XML deployment descriptor (mappings & multipart config)
 │         └── lib/               # Manual JAR dependencies folder (MySQL, JSTL, etc.)
 ├── build/                       # Compiled class files destination
 ├── .project                     # Eclipse Project Nature specification
 ├── .classpath                   # Eclipse Java Source Folder & Libraries mapping
 └── .settings/                   # JDT compiler, Facets, and Web Component mappings
```

---

## 🛠️ Step-by-Step Setup Instructions

### 1. Database Configuration
1. Open your MySQL Command Line Client, MySQL Workbench, or any database client.
2. Run the database initializer script located at `src/schema.sql` to initialize the `payroll_db` database and seed default testing accounts.
3. Open `src/com/payroll/util/DBConnection.java` and adjust the database credentials to match your local MySQL configuration:
   ```java
   private static final String USER = "root";
   private static final String PASSWORD = "root"; // Update this password if needed
   ```

### 2. Manual Libraries/JARs Placement
Since this is a plain Dynamic Web Project (non-Maven), external libraries must be downloaded and placed inside `WebContent/WEB-INF/lib/` manually:

1. **MySQL JDBC Driver**: Download `mysql-connector-j-8.0.33.jar` (or equivalent MySQL Connector/J 8.x jar) from the [MySQL Downloads Portal](https://dev.mysql.com/downloads/connector/j/) or Maven Central.
2. **JSTL (JavaServer Pages Standard Tag Library)**: Download `jstl-1.2.jar` from Maven Central.
3. **Gson Library (JSON Parser)**: Download `gson-2.10.1.jar` from Maven Central.
4. **Place all three JARs** directly inside `WebContent/WEB-INF/lib/` inside your project folder. Eclipse will automatically detect them and add them to the Web App Libraries build path.

### 3. Import Project into Eclipse IDE
1. Open **Eclipse IDE for Enterprise Java and Web Developers** (Enterprise Edition).
2. Go to **File -> Import...**
3. Select **General -> Existing Projects into Workspace** and click **Next**.
4. Browse to this project's root folder (`Employee Payroll System`) as the Root Directory.
5. Make sure the project `EmployeePayroll` is checked and click **Finish**.
6. Eclipse will automatically read the `.project`, `.classpath`, and `.settings/` files, configuring the source folder as `src` and output compiled classes destination as `build/classes`.

### 4. Run on Apache Tomcat Server
1. Make sure you have configured Apache Tomcat (Tomcat 9 is recommended for Java 8 compatibility) in Eclipse (under **Window -> Preferences -> Server -> Runtime Environments**).
2. Right-click on the project in the Eclipse Project Explorer.
3. Select **Run As -> Run on Server**.
4. Select **Apache -> Tomcat v9.0 Server** (or your preferred Tomcat instance) and click **Finish**.
5. The application will deploy and automatically redirect you to the Admin Login screen: `http://localhost:8080/EmployeePayroll/`.

---

## 🔑 Default Login Credentials

*   **HR Admin Account**:
    *   Username: `admin`
    *   Password: `admin123`
*   **Employee Portal Account**:
    *   Employee ID: `EMP101`
    *   Password: `emp123`
