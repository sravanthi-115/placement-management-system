# 🔌 Placement Management System – API Documentation

## 📌 Overview

The Placement Management System uses **Apex Controllers and Service Classes** to connect Lightning Web Components with Salesforce data and business logic.

```text
⚡ Lightning Web Component
          ↓
🎯 Apex Controller
          ↓
⚙️ Service Layer
          ↓
☁️ Salesforce Database
```

---

## 🎯 ApplicationController

`ApplicationController` acts as the entry point between the LWC and Apex backend.

### Responsibilities

* 📥 Receive requests from LWC
* ✅ Validate required parameters
* 🔗 Call the appropriate service method
* 📤 Return the result to the LWC

### Main Operation

```text
submitApplication(studentId, jobId)
```

---

## ⚙️ ApplicationService

`ApplicationService` contains the main application business logic.

### Responsibilities

* 👨‍🎓 Validate Student
* 💼 Validate Job
* 🎓 Check CGPA eligibility
* 📅 Check application deadline
* 🚫 Check duplicate applications
* 📝 Create Application records
* 🔄 Update application status

---

## 👨‍🎓 StudentService

`StudentService` handles Student-related data operations.

### Responsibilities

* Retrieve Student records
* Retrieve required Student fields
* Provide Student information to the service layer

---

## 💼 JobService

`JobService` handles Job-related data operations.

### Responsibilities

* Retrieve Job records
* Retrieve minimum CGPA
* Retrieve closing date
* Provide Job information to the service layer

---

## 🔍 Data Access

The service classes use **SOQL** to retrieve Salesforce records.

```text
StudentService
      ↓
    SOQL
      ↓
Student__c
```

Records are created or updated using **DML**.

```text
Service Layer
      ↓
     DML
      ↓
Salesforce Database
```

---

## ⚡ LWC and Apex Communication

Apex methods exposed to Lightning Web Components use:

```apex
@AuraEnabled
```

This allows the LWC to call the required Apex operation.

---

## 🔄 Application Request Flow

```text
👨‍🎓 Student clicks Apply
          ↓
⚡ LWC
          ↓
🎯 ApplicationController
          ↓
⚙️ ApplicationService
          ↓
🔍 Validation
          ↓
💾 DML
          ↓
📝 Application__c
          ↓
📤 Result returned to LWC
```

---

## 🧠 Separation of Responsibilities

| Component                | Responsibility             |
| ------------------------ | -------------------------- |
| ⚡ LWC                    | UI and user interaction    |
| 🎯 ApplicationController | LWC-to-Apex entry point    |
| ⚙️ ApplicationService    | Application business logic |
| 👨‍🎓 StudentService     | Student data operations    |
| 💼 JobService            | Job data operations        |
| ☁️ Salesforce            | Data storage               |

---

## 🎯 API Design Principle

The system keeps the API layer simple by separating:

```text
User Interface
      ↓
Controller
      ↓
Business Logic
      ↓
Data Access
```

This improves **maintainability, reusability, testing, and separation of concerns**.
