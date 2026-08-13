# 🏗️ Placement Management System – Architecture

## 📌 Overview

The Salesforce Placement Management System follows a layered architecture that separates the **user interface, business logic, and data layer**.

```text
👨‍🎓 User
   ↓
⚡ Lightning Web Components
   ↓
🎯 Apex Controllers
   ↓
⚙️ Service Layer
   ↓
🔍 SOQL / 💾 DML
   ↓
☁️ Salesforce Database
```

---

## 🧩 Architecture Layers

| Layer                  | Responsibility                        |
| ---------------------- | ------------------------------------- |
| ⚡ LWC                  | User interface and user interactions  |
| 🎯 Apex Controller     | Connects LWC with backend logic       |
| ⚙️ Service Layer       | Handles business logic and validation |
| 🔍 SOQL                | Retrieves Salesforce data             |
| 💾 DML                 | Creates and updates records           |
| ☁️ Salesforce Database | Stores application data               |

---

## 📦 Main Objects

### 👨‍🎓 Student

Stores student information such as:

* Name
* Roll Number
* Department
* CGPA
* Email

### 💼 Job

Stores placement opportunities such as:

* Job Title
* Company
* Minimum CGPA
* Closing Date
* Job Details

### 📝 Application

Connects students with jobs and tracks application status.

### 📄 Offer Letter

Stores offer information for selected students.

---

## ⚡ Lightning Web Components

The Placement Management System includes reusable LWC components such as:

```text
placementHome
studentProfile
eligibleJobs
jobCard
emptyState
certificationVerifier
```

These components provide the user interface for the Placement Portal.

---

## 🔄 Application Flow

```text
👨‍🎓 Student
     ↓
🏠 Placement Portal
     ↓
💼 Eligible Jobs
     ↓
🖱️ Apply
     ↓
⚡ Lightning Web Component
     ↓
🎯 Apex Controller
     ↓
⚙️ Application Service
     ↓
☁️ Salesforce Database
```

---

## 🔗 Backend Architecture

```text
ApplicationController
        ↓
ApplicationService
        ↓
 ┌──────┴──────┐
 ↓             ↓
StudentService JobService
 ↓             ↓
Student__c     Job__c
        ↓
Application__c
```

---

## 🧠 Separation of Responsibilities

### ⚡ LWC

Responsible for:

* UI
* User interaction
* Displaying data
* Handling user events

### 🎯 Apex Controller

Responsible for:

* Receiving requests from LWC
* Passing requests to the service layer
* Returning results to the UI

### ⚙️ Service Layer

Responsible for:

* Business logic
* Validation
* Data processing
* Application operations

### ☁️ Salesforce Database

Responsible for:

* Storing Students
* Storing Jobs
* Storing Applications
* Storing Offer Letters

---

## 🔐 Automation & Security

The system also uses Salesforce platform features such as:

* ✅ Validation Rules
* 🔄 Record-Triggered Flows
* ⚙️ Apex Triggers
* 🔐 Permission Sets
* 👥 Roles and Profiles
* 🔒 Sharing and access controls

---

## 🎯 Design Principle

The architecture follows a clear separation of responsibilities:

```text
UI Responsibility
      ↓
     LWC

Business Responsibility
      ↓
 Apex / Services

Data Responsibility
      ↓
Salesforce Database
```

This makes the Placement Management System easier to **maintain, test, debug, and extend**.
