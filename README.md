# Smart Study Planner and Task Management System

> B.Tech CSE Project — Built with Java 21, Spring Boot, MySQL 8, and Bootstrap 5

## Features

- **Student Authentication** — Register, login, logout with BCrypt password hashing
- **Dashboard** — Live statistics, progress bars, priority breakdown, today's schedule, upcoming deadlines
- **Subject Management** — Add, edit, delete academic subjects with color coding
- **Task Management** — Full CRUD with priority (High/Medium/Low), status (Pending/In Progress/Completed), deadlines
- **Smart Daily Study Planner** — Rule-based scheduling algorithm that prioritizes tasks by urgency, deadline, and priority
- **Search & Filters** — Filter tasks by subject, priority, status, deadline, and keyword search
- **Profile Management** — Update profile details and change password
- **Responsive Design** — Mobile-friendly sidebar navigation with blue/purple theme

## Prerequisites

1. **Java 21** or later — [Download from Adoptium](https://adoptium.net/)
2. **MySQL 8** — [Download from MySQL](https://dev.mysql.com/downloads/installer/)

> Maven is NOT required separately. The project includes Maven Wrapper (`mvnw.cmd`).

## Quick Setup (Windows)

### Step 1: Create the Database

Open MySQL command line or MySQL Workbench and run:

```sql
CREATE DATABASE IF NOT EXISTS study_planner
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
```

Or run the full init script:

```
mysql -u root -p < database\init.sql
```

### Step 2: Configure Database Password

Edit the `start.bat` file or set the environment variable before running:

```
set DB_PASSWORD=your_mysql_password
```

The default configuration uses:
- **Host:** localhost
- **Port:** 3306
- **Database:** study_planner
- **Username:** root
- **Password:** (empty by default — set via `DB_PASSWORD` environment variable)

### Step 3: Start the Application

```
start.bat
```

Or manually:

```
set DB_PASSWORD=your_mysql_password
mvnw.cmd spring-boot:run
```

### Step 4: Open in Browser

Navigate to: **http://localhost:8080**

1. Click **Register** to create a new student account
2. Log in with your email and password
3. Start adding subjects and tasks!

## Project Structure

```
SMART STUDY/
├── database/
│   └── init.sql                  # MySQL schema
├── src/main/java/com/smartstudy/planner/
│   ├── SmartStudyPlannerApplication.java
│   ├── config/                   # Security, UserDetails
│   ├── controller/               # REST API controllers
│   ├── dto/                      # Request/Response DTOs
│   ├── exception/                # Global error handling
│   ├── model/                    # JPA entities (User, Subject, StudyTask, etc.)
│   ├── repository/               # Spring Data JPA repositories
│   └── service/                  # Business logic and scheduling algorithm
├── src/main/resources/
│   ├── application.properties    # App configuration
│   └── static/                   # HTML, CSS, JS frontend
│       ├── login.html
│       ├── register.html
│       ├── dashboard.html
│       ├── subjects.html
│       ├── tasks.html
│       ├── study-plan.html
│       ├── profile.html
│       ├── css/style.css
│       └── js/app.js
├── pom.xml                       # Maven dependencies
├── mvnw / mvnw.cmd               # Maven Wrapper
├── setup.bat                     # Windows setup script
├── start.bat                     # Windows start script
└── README.md                     # This file
```

## Technology Stack

| Layer       | Technology                      |
|-------------|--------------------------------|
| Backend     | Java 21, Spring Boot 3.3       |
| Security    | Spring Security + BCrypt       |
| Database    | MySQL 8 + Spring Data JPA      |
| Frontend    | HTML5, CSS3, Bootstrap 5, JS   |
| Build       | Maven (with Wrapper)           |

## OOP Principles Used

- **Encapsulation** — Private fields with getters/setters in all entities
- **Inheritance** — `BaseEntity` → `UserOwnedEntity` → `Subject`, `StudyTask`, `DailyStudyPlan`
- **Abstraction** — `StudyPlanScheduler` interface for scheduling strategy
- **Polymorphism** — `RuleBasedStudyPlanScheduler` implements `StudyPlanScheduler`
- **Collections** — Extensive use of `List`, `Map`, `ArrayList`, `HashMap`
- **Exception Handling** — Custom exceptions with global `@RestControllerAdvice`
- **Enums** — `TaskPriority`, `TaskStatus` with business logic methods

## Scheduling Algorithm

The Smart Daily Study Planner uses a **rule-based scoring system**:

1. **Priority Weight**: HIGH = 100, MEDIUM = 60, LOW = 30
2. **Deadline Urgency**: Overdue = +150-180, Due Today = +120, 1-2 Days = +90, 3-5 Days = +60
3. **In-Progress Bonus**: +15 for tasks already started
4. Tasks are sorted by score (descending) and assigned chronological time slots
5. Completed tasks are automatically excluded

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `Access denied for user 'root'` | Set the correct password: `set DB_PASSWORD=yourpassword` |
| `Unknown database 'study_planner'` | Run: `mysql -u root -p < database\init.sql` |
| `mvnw.cmd is not recognized` | Make sure you're in the project root directory |
| Port 8080 already in use | Kill the process: `netstat -ano \| findstr :8080` then `taskkill /PID <pid> /F` |

## Author

B.Tech CSE Student — Smart Study Planner Project
