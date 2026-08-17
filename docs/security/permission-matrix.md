# 🛡️ Permission Matrix

## Object-Level Permissions

| Object | Student | Placement Officer | Integration User |
|---------|----------|------------------|------------------|
| Student__c | Read | Create, Read, Edit, Delete | Read |
| Job__c | Read | Create, Read, Edit, Delete | Read |
| Application__c | Create, Read | Create, Read, Edit, Delete | Create, Read, Edit |
| Offer_Letter__c | Read | Create, Read, Edit, Delete | Read |

## Field-Level Security

### Student

| Field | Access |
|--------|--------|
| Status__c | Read Only |
| Application_Date__c | Read Only |
| Integration_Status__c | Hidden |
| Integration_Error__c | Hidden |
| Placement_Officer_Email__c | Hidden |

### Placement Officer

| Field | Access |
|--------|--------|
| Status__c | Read & Edit |
| Placement_Officer_Email__c | Read & Edit |
| Integration_Status__c | Read Only |
| Integration_Error__c | Read Only |

## Principle

Permissions are assigned using **Permission Sets** instead of multiple Profiles to keep the security model scalable and maintainable.