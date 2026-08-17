# 🔒 Sharing Model

## Organization-Wide Defaults

| Object | Internal Access |
|---------|-----------------|
| Student__c | Private |
| Application__c | Private |
| Job__c | Public Read Only |
| Offer_Letter__c | Private |

## Role Hierarchy

CEO
└── Placement Officer
    └── Student

## Sharing Rule

**Rule Name:** Student Records Access

- Object: Student__c
- Share With: Placement Officer
- Access Level: Read/Write

## Result

- Students can access only their own records.
- Placement Officers can view and manage student records.
- Jobs are visible to all users as read-only.