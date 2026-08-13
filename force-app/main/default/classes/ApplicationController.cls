public with sharing class ApplicationController {

    @AuraEnabled
    public static Id submitApplication(Id jobId) {

        if (jobId == null) {
            throw new AuraHandledException('Job is required.');
        }

        // Get the current student
        Student__c student = [
            SELECT Id, Name, CGPA__c, Email__c
            FROM Student__c
            LIMIT 1
        ];

        // Create the application
        Application__c applicationRecord = new Application__c(
            Student__c = student.Id,
            Job__c = jobId,
            Application_Date__c = Date.today(),
            Status__c = 'Applied'
        );

        // Reuse existing business validation
        ApplicationService.validateApplication(applicationRecord);

        insert applicationRecord;

        return applicationRecord.Id;
    }
}