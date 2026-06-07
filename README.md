# Corporate Event Management System

A full-stack corporate event management system built with **React**, **Spring Boot**, and **MySQL**.

poweshell: cd "D:\Anushka TY\jfst\corporate-event-system\frontend"
npm start

terminal: cd "D:\Anushka TY\jfst\corporate-event-system\backend"
mvn spring-boot:run

`# 🏢 Corporate Event Management System

## 📌 Project Overview

The **Corporate Event Management System** is a full-stack web application developed to manage corporate events such as workshops, seminars, conferences, and networking sessions.

The system allows users to:
- View available events
- Register for events
- Cancel registrations
- Re-register after cancellation
- Provide feedback for completed events

This project simulates a real-world corporate environment where employees participate in internal events organized by companies.

---

## 🏗️ System Architecture

The system follows a **3-tier architecture**:

### 1️⃣ Presentation Layer (Frontend)
- Developed using **React.js**
- Responsible for user interface and user interaction
- Displays event data and handles user actions
- Communicates with backend using HTTP requests

### 2️⃣ Business Logic Layer (Backend)
- Developed using **Spring Boot**
- Contains controllers, services, and security logic
- Processes requests and enforces business rules
- Handles authentication and authorization

### 3️⃣ Data Layer (Database)
- Uses **MySQL**
- Stores all persistent data such as users, events, and registrations

---

## 🛠️ Technology Stack

### Frontend
- React.js
- Axios / Fetch API (for API communication)
- HTML, CSS

### Backend
- Spring Boot
- Spring Security
- JWT (JSON Web Token)
- Spring Data JPA (Hibernate)

### Database
- MySQL

### Tools
- Maven (build tool for backend)
- npm (frontend package manager)
- IntelliJ IDEA / VS Code

---

## 🔐 Security Implementation

The application uses **JWT-based authentication**.

### Flow:
1. User logs in with email and password
2. Backend validates credentials
3. Backend generates a JWT token
4. Token is sent to frontend
5. Frontend includes token in API requests
6. Backend validates token using `JwtAuthFilter`

### Features:
- Stateless authentication (no session storage)
- Secure endpoints
- Role-based access control

---

## 📊 Database Design

### Entities Used:

#### 👤 User
- Stores user information such as name, email, password, role
- Roles: ADMIN, ORGANIZER, ATTENDEE

#### 📅 Event
- Stores event details:
   - Title
   - Description
   - Date & time
   - Location
   - Category
   - Seat limit
   - Registered count

#### 📝 Registration
- Represents relationship between User and Event
- Maintains user participation
- Contains:
   - Status
   - Registration timestamp

---

### 🔑 Database Constraint

```sql
UNIQUE(user_id, event_id)