
# EVENTORA

### Make Every Event Extraordinary

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)

## Project Overview

Eventora is a Flutter-based event service management application designed to simplify the organisation and management of event-related services.

The application integrates Firebase Authentication and Cloud Firestore to provide user authentication, real-time data synchronisation, and CRUD (Create, Read, Update, Delete) functionality.

Eventora features a modern burgundy, gold, and cream interface designed to deliver a simple, elegant, and user-friendly experience.

## Project Objectives

- Develop a functional event service management application using Flutter.
- Implement user registration and authentication using Firebase.
- Integrate Cloud Firestore for cloud-based data storage.
- Implement complete CRUD operations for event services.
- Provide an intuitive and responsive user interface.
- Apply structured software development and version control practices.

## Key Features

### User Authentication

- User registration
- Email and password login
- Password visibility toggle
- User logout
- Firebase Authentication integration

### Event Service Management

- Add new event services
- View existing event services
- Edit service information
- Delete event services
- Display total number of services
- Real-time service list updates

### Service Information

Each event service contains:

- Service title
- Service description
- Service category
- Service price (RM)
- Creation timestamp

### User Interface

- Burgundy, gold, and cream colour scheme
- Responsive web interface
- Form validation
- Success and error notifications
- Empty-state interface
- Service management dashboard

## Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Application development framework |
| Dart | Programming language |
| Firebase Authentication | User authentication |
| Cloud Firestore | Cloud database |
| Material Design | User interface components |
| Git | Version control |
| GitHub | Source code repository |
| Visual Studio Code | Development environment |

## CRUD Operations

| Operation | Function |
|---|---|
| Create | Add a new event service |
| Read | Retrieve and display event services |
| Update | Modify existing service information |
| Delete | Remove an event service |

## Project Structure

```text
lib/
├── models/
│   └── service_model.dart
├── pages/
│   ├── home_page.dart
│   ├── login_page.dart
│   ├── signup_page.dart
│   └── service_page.dart
├── services/
│   ├── auth_service.dart
│   └── firestore_service.dart
├── app_theme.dart
├── firebase_options.dart
└── main.dart
```

## Firebase Integration

Eventora uses Firebase Authentication to manage user accounts and Cloud Firestore to store event service information.

### Firestore Database Structure

```text
users/
└── {userId}/
    └── services/
        └── {serviceId}/
            ├── title
            ├── description
            ├── category
            ├── price
            └── createdAt
```

Service records are organised according to individual user IDs. Firestore security rules restrict service access to the authenticated owner.

## Installation and Setup

### Prerequisites

- Flutter SDK
- Dart SDK
- Git
- Google Chrome
- Firebase project
- FlutterFire CLI

### 1. Clone the Repository

```bash
git clone https://github.com/jo0eshuu/eventora.git
cd eventora
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Firebase

Create or configure your own Firebase project.

Enable:

- Email/Password Authentication
- Cloud Firestore

Configure the application using:

```bash
flutterfire configure
```

Publish Firestore security rules that restrict access to each user's own service records before running the application.

### 4. Run the Application

```bash
flutter run -d chrome
```

## Application Screenshots

Application screenshots will be added to this section to demonstrate the user interface, authentication process, CRUD operations, and Firebase integration.

## Testing Status

The application has been manually tested using Google Chrome, including authentication and event service management operations.

Android builds and comprehensive automated testing have not yet been verified.

## Future Enhancements

- Event booking management
- Service image uploads
- Search and filtering functionality
- User profile management
- Payment integration
- Event scheduling and notifications
- Mobile platform testing

## Developer

**Joeshua Rangga Anak Joseph**

Software Engineering Student

Faculty of Computer Science and Information Technology

Universiti Malaysia Sarawak (UNIMAS)

GitHub: [jo0eshuu](https://github.com/jo0eshuu)

---

**EVENTORA — Every Detail. Every Moment.**


---

## Application Screenshots

### 1. User Interface and Authentication

| Home Page | Sign Up Page | Login Page |
| :---: | :---: | :---: |
| <img src="screenshots/home.png" width="250"> | <img src="screenshots/signup.png" width="250"> | <img src="screenshots/login.png" width="250"> |

### 2. Service Management Dashboard

#### Empty Dashboard

Displays the initial dashboard when no event services have been created.

![Empty Dashboard](screenshots/empty-dashboard.png)

### 3. CRUD Operations

#### Create — Add New Service

Allows users to create an event service by entering its title, description, category and price.

![Add Service](screenshots/add-service.png)

#### Read — View Services

Displays event services retrieved from Cloud Firestore.

![Service List](screenshots/service-list.png)

#### Update — Edit Existing Service

Allows users to modify existing event service information.

![Edit Service](screenshots/edit-service.png)

#### Update Result

Displays the updated service information after saving changes.

![Update Result](screenshots/update-result.png)

#### Delete — Remove Service

Displays a confirmation dialog before permanently deleting a service.

![Delete Service](screenshots/delete-service.png)

#### Delete Result

Displays the updated dashboard after the service has been removed.

![Delete Result](screenshots/delete-result.png)

### 4. Firebase Integration

#### Firebase Authentication

Demonstrates registered user accounts managed through Firebase Authentication.

![Firebase Authentication](screenshots/firebase-authentication.png)

#### Cloud Firestore Database

Demonstrates event service data stored in Cloud Firestore.

![Cloud Firestore](screenshots/firestore.png)
