public with sharing class EligibleJobsController {

    @AuraEnabled(cacheable=true)
    public static List<Job__c> getEligibleJobs(Id studentId) {

        if (studentId == null) {
            throw new AuraHandledException('Student Id is required.');
        }

        Map<Id, Student__c> students =
            StudentService.getStudents(
                new Set<Id>{ studentId }
            );

        Student__c student = students.get(studentId);

        if (student == null) {
            throw new AuraHandledException('Student record not found.');
        }

        return JobService.getEligibleJobs(student.CGPA__c);
    }
}