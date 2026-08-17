# 🔐 Security Model

## Overview

The Placement Management System follows Salesforce's layered security model to ensure that every user has only the minimum access required.

## User Roles

| Role | Responsibility |
|------|----------------|
| Student | Apply for jobs and track applications |
| Placement Officer | Manage students, jobs and applications |
| CEO | Top-level role in hierarchy |

## Security Layers

1. Roles
2. Permission Sets
3. Organization-Wide Defaults (OWD)
4. Sharing Rules
5. Field-Level Security

## Role Hierarchy

CEO
└── Placement Officer
    └── Student

## Principle

This project follows the **Principle of Least Privilege**, meaning users receive only the permissions necessary to perform their responsibilities.