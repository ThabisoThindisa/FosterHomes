# Hearth & Home Adoption Portal

## Project Overview

**Hearth & Home Adoption Portal** is a web-based adoption management platform designed to improve access to adoption services in South Africa. The platform aims to connect vulnerable children, registered foster homes, prospective adoptive parents, social workers, and relevant administrators through a centralised online system.

The goal is to make adoption services more accessible, transparent, and efficient by reducing reliance on traditional communication methods and providing a digital platform for managing adoption-related processes.

## Problem Statement

South Africa continues to encounter difficulties in providing vulnerable and orphaned children with stable family situations and suitable support networks. Children who do not have permanent family care may spend long amounts of time in foster care or child and adolescent care institutions, especially in densely crowded cities like Johannesburg and Cape Town.

One of the issues is the low availability and visibility of adoption-related information and services. The reliance on traditional communication techniques, referrals, and word-of-mouth might make it difficult for prospective adoptive parents to find available adoption services and comprehend the adoption process.

Furthermore, children who remain in alternative care until they reach adulthood may face additional challenges when transitioning out of the child protection system at the age of 18.

There is a need for a more accessible, coordinated, and technology-driven approach to adoption services.

## Proposed Solution

The Hearth & Home Adoption Portal proposes a centralised digital platform that connects prospective adoptive parents with relevant adoption services and authorised child-care organisations.

The platform will allow prospective adoptive parents to register online, submit applications, and provide the necessary information for preliminary assessments. Authorised social workers and administrators can review applications, manage records, and coordinate the adoption process.

The platform aims to support both remote assessments and in-person inspections, allowing authorised professionals to evaluate prospective adoptive parents before adoption approvals are considered.

### Key Objectives

- **Improve Accessibility:** Make adoption information and services available through an online platform.
- **Centralise Information:** Provide a central location for managing foster homes, children, applicants, and adoption-related records.
- **Streamline Applications:** Allow prospective adoptive parents to register and submit applications online.
- **Support Assessments:** Enable authorised social workers to manage preliminary assessments and coordinate physical inspections.
- **Improve Communication:** Facilitate communication between applicants, social workers, foster homes, and administrators.
- **Promote Child Welfare:** Support efforts to find suitable, safe, and permanent family environments for vulnerable children.

## Technologies Used

| Technology | Purpose |
|---|---|
| React.js | Frontend development and user interface |
| Express.js | Backend API and server-side functionality |
| Node.js | JavaScript runtime environment |
| MySQL | Relational database management |
| phpMyAdmin | Database administration |
| HTML5 | Website structure |
| CSS3 | Website styling |
| JavaScript | Application functionality |

## System Features

- User registration and authentication.
- Role-based access control.
- Applicant profile management.
- Foster home registration and management.
- Children records management.
- Adoption application management.
- Social worker and administrator dashboards.
- Adoption application review and status tracking.
- Foster home capacity and availability management.
- Centralised database management.

## Project Requirements

Before running the project, ensure that the following software is installed:

1. XAMPP (includes MySQL and phpMyAdmin).
2. Node.js (LTS version).
3. npm (included with Node.js).
4. A code editor such as Visual Studio Code.
5. A modern web browser.

## Installation and Setup

### 1. Install the Database Environment (MySQL & phpMyAdmin)

**Step 1: Download XAMPP**

1. Open your web browser.
2. Visit the official [Apache Friends website](https://www.apachefriends.org/).
3. Download the XAMPP version compatible with your operating system.
4. Run the downloaded installer.
5. Follow the installation instructions.
6. Open the XAMPP Control Panel and start Apache and MySQL.

**Step 2: Access phpMyAdmin**

1. Open your browser.
2. Navigate to `http://localhost/phpmyadmin`.
3. Import the supplied `adoption_portal.sql` database file.
4. Verify that the database and its tables have been created successfully.

### 2. Install Node.js

1. Open your web browser.
2. Visit the official [Node.js website](https://nodejs.org/).
3. Download the LTS (Long-Term Support) version.
4. Run the installer.
5. Follow the installation instructions.
6. Open a terminal and verify the installation:

```bash
node -v
npm -v
```

### 3. Run the Backend (Server)

1. Open the project folder in Visual Studio Code.
2. Open a terminal.
3. Navigate to the `server` directory.
4. Install the project dependencies:

```bash
npm install
```

5. Start the development server:

```bash
npm run dev
```

The backend API will be available at:

`http://localhost:4000`

### 4. Run the Frontend (Client)

1. Open another terminal in Visual Studio Code.
2. Navigate to the `client` directory.
3. Install the project dependencies:

```bash
npm install
```

4. Start the React development server:

```bash
npm run dev
```

The frontend application will be available at:

**http://localhost:5173**

## Deployment

The application consists of two separately deployed components: the React frontend and the Express backend.

### Frontend Deployment

1. Navigate to the `client` directory.
2. Install dependencies:

```bash
npm ci
```

3. Build the production application:

```bash
npm run build
```

4. Publish the generated `dist` directory using a static hosting provider.

### Backend Deployment

1. Navigate to the `server` directory.
2. Install dependencies:

```bash
npm ci
```

3. Start the production server:

```bash
npm start
```

4. Configure the following environment variables on the hosting provider:

```env
DB_HOST=
DB_PORT=
DB_NAME=
DB_USER=
DB_PASSWORD=
JWT_SECRET=
CLIENT_ORIGIN=
```

`CLIENT_ORIGIN` must match the deployed frontend origin.

### Frontend Environment Configuration

Configure the following build variable:

```env
VITE_API_URL=https://your-api-domain.com/api
```

If the API is reverse-proxied through the frontend's origin under `/api`, this variable can be left unset if the application is configured accordingly.

### Deployment Considerations

- Configure the hosting provider to redirect frontend application routes to `index.html`.
- Ensure the frontend can communicate with the deployed backend.
- Configure the authentication cookie correctly for the production domain.
- Use HTTPS in production.
- Use a strong, private JWT secret.
- Configure the production MySQL database and its credentials.
- Never commit database passwords, JWT secrets, or other sensitive credentials to GitHub.

## Authentication

The application uses React, Express, and MySQL to implement user authentication.

- Registration creates a user record in the `users` table and an associated applicant profile in the `applicants` table.
- Login validates the user's credentials.
- The system checks the `u_is_active` field before issuing an authentication session.
- Authentication uses an HTTP-only cookie to help protect session credentials from JavaScript access.

## Administrator Account (Development / Testing)

The following credentials are provided for accessing the administrator account in the development environment:

- **Email:** Homes@gmail.com
- **Password:** Homes@2026

**Security note:** These are development/testing credentials. Change the password before deploying the application publicly, and do not publish real administrator credentials in a public repository.

## Screenshots

Application screenshots are available in:

```text
./FosterHomes/ScreenShots
```

The screenshots demonstrate the application's user interface, navigation, and key system functionalities.

---

## Project Vision

Hearth & Home aims to use technology to help bridge the gap between vulnerable children and prospective adoptive families in South Africa.

By making adoption-related information more accessible and improving coordination between applicants, social workers, and child-care organisations, the platform seeks to contribute towards a more connected and efficient child welfare system.

**Every child deserves a safe place to call home.**
