public with sharing class JobService {

    public static Map<Id,Job__c> getJobs(Set<Id> jobIds){

        return new Map<Id,Job__c>([
            SELECT Id,
                   Name,
                   Minimum_CGPA__c,
                   Closing_Date__c
            FROM Job__c
            WHERE Id IN :jobIds
        ]);

    }
    public static List<Job__c> getEligibleJobs(Decimal studentCgpa) {

        return [
            SELECT Id,
                Name,
                Minimum_CGPA__c,
                Closing_Date__c
            FROM Job__c
            WHERE Minimum_CGPA__c <= :studentCgpa
            AND Closing_Date__c >= :Date.today()
            ORDER BY Closing_Date__c ASC
        ];
    }

}