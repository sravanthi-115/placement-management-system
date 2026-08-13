public with sharing class StudentService {

    public static Map<Id, Student__c> getStudents(Set<Id> studentIds) {

        return new Map<Id, Student__c>([
            SELECT Id,
                   Name,
                   CGPA__c,
                   Email__c
            FROM Student__c
            WHERE Id IN :studentIds
        ]);
    }

    public static void updateStudent(Student__c student) {

        update student;
    }
}