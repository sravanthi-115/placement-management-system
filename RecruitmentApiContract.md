# External Recruitment API Contract

## Integration Name

External Recruitment Candidate Sync

## Purpose

When a student is selected for a job, Salesforce sends the selected candidate's information to the external recruitment platform.

---

## Endpoint

POST /candidates

Salesforce Named Credential:

Recruitment_API

Endpoint used by Apex:

callout:Recruitment_API/candidates

---

## Request Method

POST

---

## Headers

Content-Type: application/json

Authentication:

Managed by Salesforce Named Credential.

No credentials are hard-coded in Apex.

---

## Request Body

Example:

{
    "studentId": "a05XXXXXXXXXXXX",
    "name": "Priya Reddy",
    "email": "priya.updated@gmail.com",
    "branch": "Information Technology",
    "cgpa": 8.90,
    "jobId": "a06XXXXXXXXXXXX",
    "company": "KSquare",
    "role": "Salesforce Developer",
    "selectionDate": "2026-08-11"
}

---

## Candidate Data

The following information is sent:

- Student Id
- Name
- Email
- Branch
- CGPA
- Job Id
- Company
- Role
- Selection Date

---

## Expected Success Response

HTTP Status:

200

Example:

{
    "success": true,
    "externalCandidateId": "EXT-10001",
    "message": "Candidate created successfully"
}

---

## Error Responses

### 400 — Bad Request

The request contains invalid or missing data.

### 401 — Authentication Failure

The external system rejected authentication.

### 403 — Forbidden

The authenticated client does not have permission.

### 500 — Server Error

The external recruitment system encountered an internal error.

### Unexpected Response

Any response that does not match the documented success or error contract.

---

## Salesforce Integration Flow

Application Status
        ↓
Selected
        ↓
Queueable Apex
        ↓
Build JSON Request
        ↓
Named Credential
        ↓
REST API
        ↓
Process Response
        ↓
Update Integration Status

---

## Integration Status

Possible Salesforce states:

- Not Sent
- Sending
- Sent
- Failed

Future retry processing may use:

- Retry Required

---

## Duplicate Prevention

The Salesforce Application Id should be used as a unique business reference where supported.

The integration must avoid creating duplicate external candidates when the same application is processed more than once.

---

## Security

Credentials and authentication information must not be stored directly in Apex.

Salesforce Named Credentials are responsible for external authentication configuration.

---

## Ownership

Salesforce is responsible for:

- Selecting the candidate
- Preparing candidate data
- Sending the request
- Processing the response
- Tracking integration status

The external recruitment platform is responsible for:

- Receiving candidate data
- Creating/updating the external candidate
- Returning the external candidate reference