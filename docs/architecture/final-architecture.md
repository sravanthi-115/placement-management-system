# 🏗️ Final Architecture

## Overview

The Placement Management System follows a layered Salesforce architecture that separates the user interface, business logic, data access, automation, security, and external integrations.

## Architecture Diagram

Student
   │
   ▼
Lightning Experience
   │
   ▼
Lightning Web Components
   │
   ▼
Apex Controllers & Services
   │
   ├── SOQL / DML
   ├── Queueable / Batch Apex
   └── Business Validation
   │
   ▼
Salesforce Data
(Student, Job, Application, Offer Letter)
   │
   ├── Flow
   ├── Trigger
   └── Security
   │
   ▼
External Recruitment API

## Layers

- Lightning UI for user interaction
- LWC for responsive frontend
- Apex for business logic
- SOQL & DML for data operations
- Async Apex for background processing
- Flow & Trigger for automation
- Security using Roles, Permission Sets and OWD
- REST Integration with external recruitment system