# Clinic Appointment Booking System

A comprehensive Spring Boot application for managing clinic appointments, doctors, and patients. Built with Java 17+, MySQL, and Spring Security (JWT).

## Features

*   **Authentication & Security**:
    *   JWT-based stateless authentication.
    *   Role-Based Access Control (RBAC): Admin vs. Patient roles.
    *   Secure password storage using BCrypt.
*   **Patient Management**:
    *   Registration and Login.
    *   Profile management (View/Update).
    *   Admin: List all patients, Delete patients.
*   **Doctor Management**:
    *   View all doctors or search by specialization.
    *   Admin: Add new doctors, Delete doctors.
*   **Appointment Management**:
    *   Book appointments with conflict detection (no double booking).
    *   Business Hours validation (9 AM - 5 PM).
    *   View appointments (Patient's own, Doctor's schedule).
    *   Reschedule or Cancel appointments.

## Technologies Used

*   **Java 17 / 21** (Compatible with Java 25)
*   **Spring Boot 3.2.1** (Web, Data JPA, Security, Validation)
*   **MySQL** (Database)
*   **Maven** (Build Tool)
*   **JWT (JJWT)** (Authentication)

## Prerequisites

*   JDK 17 or higher
*   Maven 3.6+
*   MySQL Server 8.0+

## Getting Started

### 1. Database Setup

Ensure your MySQL server is running. Create a database named `clinic_db`:

```sql
CREATE DATABASE clinic_db;
```

Update `src/main/resources/application.properties` if your credentials differ from the default:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/clinic_db
spring.datasource.username=root
spring.datasource.password=password
```

### 2. Build the Application

```bash
mvn clean package
```

### 3. Run the Application

```bash
mvn spring-boot:run
```

The application will start on `http://localhost:8080`.

### 4. Data Seeding

On the first run, `src/main/resources/data.sql` will automatically populate the database with:
*   1 Admin User (`admin@example.com` / `password`)
*   10 Sample Patients (`alice@example.com` / `password`, etc.)
*   10 Sample Doctors
*   10 Sample Appointments

## API Documentation

### Postman Collection

A `clinic_postman_collection.json` file is included in the root directory. Import it into Postman to test all endpoints.

### Key Endpoints

| Method | Endpoint | Role | Description |
| :--- | :--- | :--- | :--- |
| **POST** | `/api/auth/register` | Public | Register a new patient |
| **POST** | `/api/auth/login` | Public | Login to get JWT |
| **GET** | `/api/doctors` | Public | List all doctors |
| **POST** | `/api/doctors` | **Admin** | Add a new doctor |
| **DELETE** | `/api/doctors/{id}` | **Admin** | Delete a doctor |
| **GET** | `/api/patients` | **Admin** | List all patients |
| **DELETE** | `/api/patients/{id}` | **Admin** | Delete a patient |
| **POST** | `/api/appointments` | Patient | Book an appointment |

## Project Structure

*   `model`: JPA Entities (Patient, Doctor, Appointment)
*   `repository`: Spring Data JPA Repositories
*   `service`: Business Logic
*   `controller`: REST Controllers
*   `security`: JWT Filter, UserDetailsService, Security Config
*   `dto`: Data Transfer Objects (Requests/Responses)
*   `exception`: Custom Exception Handling
