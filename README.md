# 🎯 Job Portal - Complete Job Recruitment Platform

[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.5.0-brightgreen.svg)](https://spring.io/projects/spring-boot)
[![Java](https://img.shields.io/badge/Java-21-orange.svg)](https://www.oracle.com/java/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-18.0-blue.svg)](https://www.postgresql.org/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A modern, full-featured job portal web application built with Spring Boot 3.5, enabling seamless interaction between job seekers and recruiters. The platform provides comprehensive features for job posting, application management, profile management, and advanced search capabilities.

---

## 📋 Table of Contents

- [Features](#-features)
- [Technologies Used](#-technologies-used)
- [Architecture](#-architecture)
- [Prerequisites](#-prerequisites)
- [Installation & Setup](#-installation--setup)
- [Database Configuration](#-database-configuration)
- [Running the Application](#-running-the-application)
- [Project Structure](#-project-structure)
- [API Endpoints](#-api-endpoints)
- [Screenshots](#-screenshots)
- [Recent Updates](#-recent-updates)
- [Troubleshooting](#-troubleshooting)
- [Future Enhancements](#-future-enhancements)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🚀 Features

### For Job Seekers
- ✅ **User Registration & Authentication** - Secure signup and login with Spring Security
- ✅ **Profile Management** - Create and update detailed profiles with resume upload
- ✅ **Job Search & Filtering** - Advanced search by location, job type, salary, and remote options
- ✅ **Job Application** - Apply to jobs with cover letters and resume
- ✅ **Save Jobs** - Bookmark interesting job postings for later review
- ✅ **Application Tracking** - View all applied jobs and application status
- ✅ **Profile Picture Upload** - Personalized profile with photo upload
- ✅ **Dashboard** - Personalized dashboard showing saved and applied jobs

### For Recruiters
- ✅ **Recruiter Registration & Authentication** - Separate authentication for recruiters
- ✅ **Company Profile Management** - Maintain company information and profile
- ✅ **Job Posting** - Create detailed job postings with rich text editor (Summernote)
- ✅ **Job Management** - Edit and delete job postings
- ✅ **Candidate Management** - View applicants, download resumes, and review profiles
- ✅ **Application Statistics** - Track number of applications per job posting
- ✅ **Recruiter Dashboard** - View all posted jobs with candidate counts
- ✅ **Profile Picture Upload** - Professional recruiter profile with photo

### General Features
- ✅ **Role-Based Access Control** - Separate interfaces for job seekers and recruiters
- ✅ **Responsive Design** - Mobile-friendly interface using Bootstrap 5
- ✅ **File Upload Management** - Resume and profile picture upload functionality
- ✅ **Search Functionality** - Global search across all job postings
- ✅ **Date Filtering** - Filter jobs by posting date (today, last 7 days, last 30 days)
- ✅ **Type Filtering** - Filter by job type (Full-Time, Part-Time, Internship, Freelance)
- ✅ **Location-Based Search** - Search jobs by city, state, or country

---

## 🛠️ Technologies Used

### Backend
- **Java 21** - Latest LTS version with modern language features
- **Spring Boot 3.5.0** - Production-ready framework with auto-configuration
- **Spring MVC** - Model-View-Controller architecture
- **Spring Security** - Authentication and authorization
- **Spring Data JPA 3.5.0** - Data access layer with repository abstraction
- **Hibernate 6.6.15** - ORM framework for database operations
- **Lombok** - Reduces boilerplate code

### Frontend
- **Thymeleaf** - Server-side Java template engine
- **Bootstrap 5.3.3** - Responsive CSS framework
- **jQuery 3.7.1** - JavaScript library
- **Font Awesome 6.5.2** - Icon toolkit
- **Summernote** - WYSIWYG rich text editor for job descriptions

### Database
- **PostgreSQL 18.0** - Powerful open-source relational database
- **HikariCP** - High-performance JDBC connection pool

### Build Tools & DevOps
- **Maven** - Dependency management and build automation
- **Spring Boot DevTools** - Hot reload during development
- **Git** - Version control

---

## 🏗️ Architecture

The application follows a layered architecture pattern:

```
┌─────────────────────────────────────┐
│     Presentation Layer              │
│  (Thymeleaf Templates + Bootstrap)  │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│       Controller Layer               │
│   (Spring MVC Controllers)           │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│        Service Layer                 │
│   (Business Logic)                   │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│      Repository Layer                │
│   (Spring Data JPA)                  │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│         Database                     │
│        (PostgreSQL)                  │
└─────────────────────────────────────┘
```

### Key Components

- **Entities**: `Users`, `JobSeekerProfile`, `RecruiterProfile`, `JobPostActivity`, `JobSeekerApply`, `JobSeekerSave`, `JobLocation`, `JobCompany`
- **Repositories**: JPA repositories with custom queries for complex operations
- **Services**: Business logic layer handling data operations and validations
- **Controllers**: Handle HTTP requests and render views
- **Security**: Custom authentication with role-based access control

---

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

- **Java Development Kit (JDK) 21** or higher
  - Download from [Oracle](https://www.oracle.com/java/technologies/downloads/) or [OpenJDK](https://openjdk.org/)
  - Verify: `java -version`

- **Maven 3.8+** (or use included Maven Wrapper)
  - Download from [Apache Maven](https://maven.apache.org/download.cgi)
  - Verify: `mvn -version`

- **PostgreSQL 18.0** or higher
  - Download from [PostgreSQL Official](https://www.postgresql.org/download/)
  - Verify: `psql --version`

- **Git** (for cloning the repository)
  - Download from [Git](https://git-scm.com/downloads)
  - Verify: `git --version`

- **IDE** (Optional but recommended)
  - IntelliJ IDEA, Eclipse, or VS Code with Java extensions

---

## 📥 Installation & Setup

### 1. Clone the Repository

```bash
git clone https://github.com/hey-its-d2t2/Job-Portal.git
cd Job-Portal
```

### 2. Configure PostgreSQL Database

#### Create Database and User

```sql
-- Connect to PostgreSQL
psql -U postgres

-- Create database
CREATE DATABASE jobportal;

-- Create user (optional, or use existing postgres user)
CREATE USER jobportal_user WITH PASSWORD 'your_password';

-- Grant privileges
GRANT ALL PRIVILEGES ON DATABASE jobportal TO jobportal_user;

-- Connect to the database
\c jobportal

-- Grant schema privileges
GRANT ALL ON SCHEMA public TO jobportal_user;
```

#### Run Database Scripts

The project includes SQL scripts in the `DB_Scripts` folder:

```bash
# Navigate to DB_Scripts folder
cd DB_Scripts

# Run the scripts (Windows)
psql -h localhost -p 5433 -U postgres -d jobportal -f 00-create-user.sql
psql -h localhost -p 5433 -U postgres -d jobportal -f 01-jobportal.sql

# Run the scripts (Linux/Mac)
psql -h localhost -p 5432 -U postgres -d jobportal -f 00-create-user.sql
psql -h localhost -p 5432 -U postgres -d jobportal -f 01-jobportal.sql
```

### 3. Configure Application Properties

Edit `src/main/resources/application.properties`:

```properties
# Application Name
spring.application.name=Job Portal

# Database Configuration
spring.datasource.url=jdbc:postgresql://localhost:5433/jobportal
spring.datasource.username=postgres
spring.datasource.password=your_password

# JPA Configuration
spring.jpa.database=POSTGRESQL
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.PostgreSQLDialect
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.hbm2ddl.auto=update

# Server Configuration
server.port=8081
server.tomcat.max-part-count=50
```

**Important Notes:**
- Change `spring.datasource.password` to your PostgreSQL password
- If PostgreSQL is running on default port, change `5433` to `5432`
- The `hibernate.hbm2ddl.auto=update` will create tables automatically

### 4. Install Dependencies

```bash
# Using Maven
mvn clean install

# Or using Maven Wrapper (Windows)
mvnw.cmd clean install

# Or using Maven Wrapper (Linux/Mac)
./mvnw clean install
```

---

## 🗄️ Database Configuration

### Database Schema

The application uses the following main tables:

- `users` - Core user authentication and details
- `users_type` - User roles (Job Seeker, Recruiter)
- `job_seeker_profile` - Extended profile for job seekers
- `recruiter_profile` - Extended profile for recruiters
- `job_post_activity` - Job postings
- `job_location` - Job location details
- `job_company` - Company information
- `job_seeker_apply` - Job applications
- `job_seeker_save` - Saved/bookmarked jobs
- `skills` - Job seeker skills

### Entity Relationships

```
Users (1) ──── (1) JobSeekerProfile
Users (1) ──── (1) RecruiterProfile
Users (1) ──── (*) JobPostActivity

JobPostActivity (*) ──── (1) JobLocation
JobPostActivity (*) ──── (1) JobCompany
JobPostActivity (1) ──── (*) JobSeekerApply
JobPostActivity (1) ──── (*) JobSeekerSave

JobSeekerProfile (1) ──── (*) JobSeekerApply
JobSeekerProfile (1) ──── (*) JobSeekerSave
JobSeekerProfile (1) ──── (*) Skills
```

### Hibernate Auto-Configuration

The application uses `spring.jpa.properties.hibernate.hbm2ddl.auto=update`, which:
- Creates tables if they don't exist
- Updates existing table structure
- Preserves existing data

For production, consider using `validate` or managing schema with Flyway/Liquibase.

---

## ▶️ Running the Application

### Option 1: Using Maven

```bash
# Run the application
mvn spring-boot:run

# Or with Maven Wrapper (Windows)
mvnw.cmd spring-boot:run

# Or with Maven Wrapper (Linux/Mac)
./mvnw spring-boot:run
```

### Option 2: Using JAR File

```bash
# Build the JAR
mvn clean package -DskipTests

# Run the JAR
java -jar target/jobportal-0.0.1-SNAPSHOT.jar
```

### Option 3: Using IDE

1. Import the project as a Maven project
2. Locate `JobPortalApplication.java` in `src/main/java/com/jobportal/`
3. Right-click and select "Run" or "Debug"

### Access the Application

Once the application starts successfully:

- **URL**: http://localhost:8081
- **Port**: 8081 (configurable in `application.properties`)
- **Context Path**: `/`

### Default Users (if using seed data)

Create users through the registration page:
- **Job Seeker Registration**: http://localhost:8081/register
- **Recruiter Registration**: http://localhost:8081/register

---

## 📁 Project Structure

```
Job-Portal/
├── src/
│   ├── main/
│   │   ├── java/com/jobportal/
│   │   │   ├── config/              # Configuration classes
│   │   │   │   ├── CustomAuthenticationSuccessHandler.java
│   │   │   │   ├── MvcConfig.java
│   │   │   │   └── WebSecurityConfig.java
│   │   │   ├── controllers/         # MVC Controllers
│   │   │   │   ├── JobPostActivityController.java
│   │   │   │   ├── JobSeekerApplyController.java
│   │   │   │   ├── JobSeekerProfileController.java
│   │   │   │   ├── JobSeekerSaveController.java
│   │   │   │   ├── RecruiterProfileController.java
│   │   │   │   └── UsersController.java
│   │   │   ├── entity/              # JPA Entities
│   │   │   │   ├── Users.java
│   │   │   │   ├── UsersType.java
│   │   │   │   ├── JobSeekerProfile.java
│   │   │   │   ├── RecruiterProfile.java
│   │   │   │   ├── JobPostActivity.java
│   │   │   │   ├── JobLocation.java
│   │   │   │   ├── JobCompany.java
│   │   │   │   ├── JobSeekerApply.java
│   │   │   │   ├── JobSeekerSave.java
│   │   │   │   └── Skills.java
│   │   │   ├── repository/          # Data Access Layer
│   │   │   │   ├── UsersRepository.java
│   │   │   │   ├── UsersTypeRepository.java
│   │   │   │   ├── JobSeekerProfileRepository.java
│   │   │   │   ├── RecruiterProfileRepository.java
│   │   │   │   ├── JobPostActivityRepository.java
│   │   │   │   ├── JobSeekerApplyRepository.java
│   │   │   │   └── JobSeekerSaveRepository.java
│   │   │   ├── services/            # Business Logic
│   │   │   │   ├── CustomUserDetailsService.java
│   │   │   │   ├── UsersService.java
│   │   │   │   ├── UsersTypeService.java
│   │   │   │   ├── JobSeekerProfileService.java
│   │   │   │   ├── RecruiterProfileService.java
│   │   │   │   ├── JobPostActivityService.java
│   │   │   │   ├── JobSeekerApplyService.java
│   │   │   │   └── JobSeekerSaveService.java
│   │   │   ├── util/                # Utility Classes
│   │   │   │   ├── CustomUserDetails.java
│   │   │   │   └── FileUploadUtil.java
│   │   │   └── JobPortalApplication.java  # Main Application
│   │   └── resources/
│   │       ├── application.properties     # App Configuration
│   │       ├── static/                    # Static Resources
│   │       │   ├── css/
│   │       │   ├── js/
│   │       │   ├── fonts/
│   │       │   ├── assets/
│   │       │   └── summernote/
│   │       └── templates/                 # Thymeleaf Templates
│   │           ├── index.html
│   │           ├── login.html
│   │           ├── register.html
│   │           ├── dashboard.html
│   │           ├── job-seeker-profile.html
│   │           ├── recruiter_profile.html
│   │           ├── add-jobs.html
│   │           ├── job-details.html
│   │           ├── saved-jobs.html
│   │           └── global-search.html
│   └── test/                              # Test Classes
│       └── java/com/jobportal/
├── DB_Scripts/                            # Database Scripts
│   ├── 00-create-user.sql
│   └── 01-jobportal.sql
├── target/                                # Build Output
├── photos/                                # Uploaded Files (auto-created)
│   ├── candidate/
│   └── recruiter/
├── mvnw                                   # Maven Wrapper (Unix)
├── mvnw.cmd                               # Maven Wrapper (Windows)
├── pom.xml                                # Maven Configuration
└── README.md                              # This File
```

---

## 🔌 API Endpoints

### Authentication
- `GET /` - Home page
- `GET /register` - User registration page
- `POST /register/new` - Register new user
- `GET /login` - Login page
- `POST /login` - Authenticate user
- `GET /logout` - Logout user

### Job Seeker
- `GET /dashboard/` - Job seeker dashboard with job listings
- `GET /job-seeker-profile/` - View/edit profile
- `POST /job-seeker-profile/addNew` - Create/update profile
- `GET /job-details-apply/{id}` - View job details
- `POST /job-details/apply/{id}` - Apply to a job
- `POST /job-details/save/{id}` - Save a job
- `GET /saved-jobs/` - View all saved jobs

### Recruiter
- `GET /dashboard/` - Recruiter dashboard with posted jobs
- `GET /recruiter-profile/` - View/edit recruiter profile
- `POST /recruiter-profile/addNew` - Create/update recruiter profile
- `GET /dashboard/add` - Add new job page
- `POST /dashboard/addNew` - Create new job posting
- `POST /dashboard/edit/{id}` - Edit job posting
- `POST /dashboard/deleteJob/{id}` - Delete job posting

### Search
- `GET /global-search/` - Search jobs with filters
  - Query params: `job`, `location`, `partTime`, `fullTime`, `freelance`, `internShip`, `remoteOnly`, `officeOnly`, `partialRemote`, `today`, `days7`, `days30`

---

## 📸 Screenshots
---

## 📸 Screenshots

### Home Page
![Home](https://github.com/hey-its-d2t2/Job-Portal/assets/63626210/8a550992-bacb-40eb-acf5-82806264d91d)

### User Login
![User Login](https://github.com/hey-its-d2t2/Job-Portal/assets/63626210/b1d39942-b98b-48a5-948f-9e17b7a4eea8)

### User Registration
![Register user](https://github.com/hey-its-d2t2/Job-Portal/assets/63626210/66ebcb03-8ad1-41ff-a52b-d52575c9a961)

### Recruiter Profile
![Recruiter Profile](https://github.com/hey-its-d2t2/Job-Portal/assets/63626210/bedf73dd-1fa3-42e3-99bc-7644309c81af)

### Job Posting
![Job Post](https://github.com/hey-its-d2t2/Job-Portal/assets/63626210/25e752a0-06a0-45d9-9150-cc42297f9f17)

### Recruiter Dashboard
<img width="1886" alt="Recruiter Dashboard" src="https://github.com/user-attachments/assets/1d71b6fa-b9b2-4065-9da8-b03d6113e96b" />

### Edit Job Listing
<img width="1886" alt="Edit Job" src="https://github.com/user-attachments/assets/da8aefcb-c832-4f40-9c7a-047ac89f8453" />

### View Applications
<img width="1871" alt="Applications" src="https://github.com/user-attachments/assets/fa3ee28d-7707-42cb-b87e-270e55ca0506" />

### Candidate Profile
<img width="1887" alt="Candidate Profile" src="https://github.com/user-attachments/assets/2df8f7ac-7be8-4e5a-b0e2-6b206e67702e" />

### Job Seeker Dashboard
<img width="1887" alt="Job Seeker Dashboard" src="https://github.com/user-attachments/assets/accf22b6-2fd4-4aa8-918a-503a2839399f" />

### Job Details & Apply
<img width="1907" alt="Job Details" src="https://github.com/user-attachments/assets/55243425-330b-47a7-a93c-003b1066bbfa" />

### Saved Jobs
<img width="1905" alt="Saved Jobs" src="https://github.com/user-attachments/assets/eb25d092-657f-41e7-81f8-1417cb47a799" />

---

## 🆕 Recent Updates

### Version 1.1.0 (November 2025)

#### ✨ Major Features Added
- **Profile Picture Upload**: Job seekers and recruiters can now upload profile pictures
  - Automatic file management in `photos/candidate/` and `photos/recruiter/` directories
  - Fallback avatar with user initials when no photo is uploaded
  - Proper Thymeleaf integration for image display

- **Delete Job Functionality**: Recruiters can now delete job postings
  - Cascade deletion of related applications and saved jobs
  - Transactional integrity with proper foreign key handling
  - Fixed constraint violation issues

#### 🔧 Technical Improvements
- **Upgraded to Spring Boot 3.5.0**: Latest stable version with improved performance
- **Upgraded Spring Framework to 6.2.x**: Managed by Spring Boot parent
- **Fixed Entity Relationships**: Removed inappropriate `CascadeType.ALL` from `JobSeekerApply` and `JobSeekerSave`
- **Optimistic Locking Fix**: Resolved detached entity issues in job save functionality
- **SQL Query Optimization**: Fixed GROUP BY clause in recruiter jobs query
- **Thymeleaf Syntax Improvements**: Fixed onclick and image src attribute handling

#### 🐛 Bug Fixes
- Fixed port conflict issues (now running on 8081)
- Fixed PostgreSQL GROUP BY clause error in `JobPostActivityRepository`
- Fixed optimistic locking error in `JobSeekerSave` entity
- Fixed profile picture display across all templates
- Added placeholder to user type dropdown for better UX
- Fixed file upload paths for Windows compatibility

#### 📝 Database Changes
- Updated schema to support profile pictures
- Added proper foreign key constraints
- Improved indexing for better query performance

---

## 🔧 Troubleshooting

### Common Issues and Solutions

#### 1. Port Already in Use
```
Error: Port 8081 is already in use
```
**Solution:**
- Change port in `application.properties`: `server.port=8082`
- Or kill the process using port 8081:
  ```bash
  # Windows
  netstat -ano | findstr :8081
  taskkill /PID <PID> /F
  
  # Linux/Mac
  lsof -ti:8081 | xargs kill -9
  ```

#### 2. Database Connection Refused
```
Error: Connection to localhost:5433 refused
```
**Solution:**
- Ensure PostgreSQL is running: `pg_ctl status`
- Check if PostgreSQL is on correct port (default is 5432)
- Verify credentials in `application.properties`
- Check firewall settings

#### 3. Foreign Key Constraint Violation
```
Error: violates foreign key constraint
```
**Solution:**
- Already fixed in latest version with proper cascade deletion
- Ensure you have the latest entity classes without inappropriate `CascadeType.ALL`

#### 4. File Upload Issues
```
Error: Could not create directory or save file
```
**Solution:**
- Ensure the application has write permissions in the project directory
- The `photos/` directory is auto-created, but check permissions
- For production, configure external file storage path

#### 5. Thymeleaf Template Errors
```
Error: Could not parse template
```
**Solution:**
- Check Thymeleaf syntax (use `th:` prefix)
- Ensure proper XML/HTML structure
- Validate attribute values are properly quoted

#### 6. Maven Build Failures
```
Error: Failed to execute goal
```
**Solution:**
```bash
# Clean and rebuild
mvn clean install -U

# Skip tests if failing
mvn clean install -DskipTests

# Clear local Maven cache if needed
rm -rf ~/.m2/repository
```

#### 7. Hibernate Schema Issues
```
Error: Table doesn't exist or column not found
```
**Solution:**
- Set `spring.jpa.properties.hibernate.hbm2ddl.auto=create` (caution: drops existing data)
- Or manually run the SQL scripts from `DB_Scripts/`
- Check if database migrations are needed

---

## 🚀 Future Enhancements

### Planned Features (Roadmap)

#### Phase 1: Core Improvements
- [ ] **Email Notifications**
  - Email verification on registration
  - Job application confirmations
  - New application alerts for recruiters
  
- [ ] **Advanced Search**
  - Salary range filtering
  - Experience level filtering
  - Skills-based matching
  - Company size filtering

- [ ] **Application Tracking**
  - Application status updates (Pending, Reviewed, Interview, Rejected, Accepted)
  - Timeline view of application progress
  - Notifications on status changes

#### Phase 2: Enhanced Features
- [ ] **Messaging System**
  - Real-time chat between recruiters and candidates
  - Interview scheduling via messages
  - Automated message templates

- [ ] **Resume Builder**
  - Built-in resume creation tool
  - Multiple template options
  - Export to PDF

- [ ] **Company Pages**
  - Detailed company profiles
  - Company reviews and ratings
  - Employee testimonials

- [ ] **Job Recommendations**
  - AI-based job matching
  - Personalized job suggestions
  - Similar jobs feature

#### Phase 3: Advanced Features
- [ ] **Analytics Dashboard**
  - Recruiter: Application statistics, view counts, conversion rates
  - Job Seeker: Application success rate, profile views
  - Admin: Platform usage metrics

- [ ] **Video Interviews**
  - Integrated video interview scheduling
  - Recorded video introductions
  - Screen sharing for technical interviews

- [ ] **Skill Assessments**
  - Online coding challenges
  - Skill verification tests
  - Certification integration

- [ ] **Social Integration**
  - LinkedIn profile import
  - Share job postings on social media
  - Social login (Google, LinkedIn)

#### Phase 4: Enterprise Features
- [ ] **Admin Panel**
  - User management
  - Content moderation
  - Platform analytics
  - Payment management

- [ ] **Premium Features**
  - Featured job postings
  - Boosted applications
  - Advanced analytics
  - Priority support

- [ ] **API Development**
  - RESTful API for third-party integrations
  - Webhook support
  - API documentation with Swagger

- [ ] **Mobile Application**
  - Native Android/iOS apps
  - Push notifications
  - Offline mode

---

## 🤝 Contributing

We welcome contributions from the community! Here's how you can help:

### How to Contribute

1. **Fork the Repository**
   ```bash
   git clone https://github.com/your-username/Job-Portal.git
   cd Job-Portal
   ```

2. **Create a Feature Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make Your Changes**
   - Write clean, well-documented code
   - Follow existing code style and conventions
   - Add tests for new features
   - Update documentation as needed

4. **Commit Your Changes**
   ```bash
   git add .
   git commit -m "Add: Brief description of your changes"
   ```

5. **Push to Your Fork**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create a Pull Request**
   - Go to the original repository
   - Click "New Pull Request"
   - Select your feature branch
   - Describe your changes in detail

### Contribution Guidelines

- **Code Style**: Follow Java naming conventions and Spring Boot best practices
- **Documentation**: Update README and code comments
- **Testing**: Add unit tests for new features
- **Commits**: Use clear, descriptive commit messages
- **Issues**: Check existing issues before creating new ones

### Areas for Contribution

- 🐛 Bug fixes
- ✨ New features from the roadmap
- 📝 Documentation improvements
- 🎨 UI/UX enhancements
- ⚡ Performance optimizations
- 🧪 Test coverage improvements
- 🌍 Internationalization (i18n)

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2025 Deepak Singh

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 👨‍💻 Author

**Deepak Singh** ([@hey-its-d2t2](https://github.com/hey-its-d2t2))

- GitHub: [@hey-its-d2t2](https://github.com/hey-its-d2t2)
- Repository: [Job-Portal](https://github.com/hey-its-d2t2/Job-Portal)

---

## 🙏 Acknowledgments

- Spring Boot team for the excellent framework
- Bootstrap team for the responsive CSS framework
- PostgreSQL community for the robust database
- All contributors and supporters of this project

---

## 📞 Support

If you encounter any issues or have questions:

1. **Check Documentation**: Review this README and inline code comments
2. **Search Issues**: Look through [existing issues](https://github.com/hey-its-d2t2/Job-Portal/issues)
3. **Create New Issue**: If your problem is unique, [open a new issue](https://github.com/hey-its-d2t2/Job-Portal/issues/new)
4. **Contact**: Reach out via GitHub or email

---

## ⭐ Show Your Support

If you find this project helpful, please consider:
- ⭐ Starring the repository
- 🍴 Forking for your own use
- 📢 Sharing with others
- 🐛 Reporting bugs
- 💡 Suggesting new features
- 🤝 Contributing code

---

## 📊 Project Stats

- **Language**: Java 21
- **Framework**: Spring Boot 3.5.0
- **Database**: PostgreSQL 18.0
- **Status**: Active Development
- **Version**: 1.1.0
- **Last Updated**: November 2025

---

## 🎓 Learning Resources

This project demonstrates:
- Spring Boot 3.x application development
- Spring Security authentication and authorization
- Spring Data JPA with Hibernate
- Thymeleaf server-side templating
- RESTful API design principles
- MVC architecture pattern
- Database design and normalization
- File upload and management
- Role-based access control

Great for learning modern Java web development!

---

<div align="center">

**Made with ❤️ using Spring Boot**

[Report Bug](https://github.com/hey-its-d2t2/Job-Portal/issues) · [Request Feature](https://github.com/hey-its-d2t2/Job-Portal/issues) · [Documentation](https://github.com/hey-its-d2t2/Job-Portal/wiki)

</div>
