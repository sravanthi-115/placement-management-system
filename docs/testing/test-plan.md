# 🧪 Test Plan

## Happy Path Tests

| ID | Test Case | Expected |
|----|-----------|----------|
| HP-01 | Student views eligible jobs | Success |
| HP-02 | Student applies for a job | Success |
| HP-03 | Placement Officer creates a job | Success |
| HP-04 | Student profile loads | Success |
| HP-05 | Offer letter generated | Success |

## Negative Tests

| ID | Test Case | Expected |
|----|-----------|----------|
| NG-01 | Apply after closing date | Error |
| NG-02 | CGPA below minimum | Error |
| NG-03 | Duplicate application | Error |
| NG-04 | Missing student | Error |
| NG-05 | Missing job | Error |

## Security Tests

| ID | Test Case | Expected |
|----|-----------|----------|
| SC-01 | Student edits status | Denied |
| SC-02 | Student views integration fields | Hidden |
| SC-03 | Access another student's record | Denied |

## Bulk Tests

| ID | Test Case | Expected |
|----|-----------|----------|
| BK-01 | Insert 100 applications | Success |
| BK-02 | Update 200 applications | Success |

## Trigger Tests

| ID | Test Case | Expected |
|----|-----------|----------|
| TR-01 | Before Insert validation | Success |
| TR-02 | Before Update validation | Success |

## Async Tests

| ID | Test Case | Expected |
|----|-----------|----------|
| AS-01 | Queueable candidate sync | Success |
| AS-02 | Batch historical sync | Success |

## Integration Tests

| ID | Test Case | Expected |
|----|-----------|----------|
| IN-01 | REST API success | Status Updated |
| IN-02 | API failure | Error Logged |
