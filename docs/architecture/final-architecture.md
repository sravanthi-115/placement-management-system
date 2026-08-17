# 🏗️ Final Architecture

## Overview

The Placement Management System follows a layered Salesforce architecture that separates the user interface, business logic, data access, automation, security, and external integrations.

## Architecture Diagram

```mermaid
flowchart TD
    A[👨‍🎓 Student] --> B[⚡ Lightning Experience]
    B --> C[🧩 Lightning Web Components]

    C --> D[🛠️ Apex Controllers]
    D --> E[📦 Service Layer]

    E --> F[(Salesforce Data)]

    E --> G[SOQL / DML]
    E --> H[Queueable / Batch Apex]

    F --> I[Flow]
    F --> J[Trigger]
    F --> K[Security]

    H --> L[🌐 External Recruitment API]
```

## Layers

- Lightning UI for user interaction
- LWC for responsive frontend
- Apex for business logic
- SOQL & DML for data operations
- Async Apex for background processing
- Flow & Trigger for automation
- Security using Roles, Permission Sets and OWD
- REST Integration with external recruitment system