public with sharing class StudentProfileController {

    @AuraEnabled(cacheable=true)
    public static Student__c getStudent(Id studentId) {

        if (studentId == null) {
            throw new AuraHandledException('Student Id is required.');
        }

        Map<Id, Student__c> students =
            StudentService.getStudents(
                new Set<Id>{ studentId }
            );

        if (!students.containsKey(studentId)) {
            throw new AuraHandledException('Student record not found.');
        }

        return students.get(studentId);
    }

    @AuraEnabled
    public static Student__c saveStudent(
        Id studentId,
        String email,
        Decimal cgpa
    ) {

        if (studentId == null) {
            throw new AuraHandledException('Student Id is required.');
        }

        Student__c student = new Student__c(
            Id = studentId,
            Email__c = email,
            CGPA__c = cgpa
        );

        StudentService.updateStudent(student);

        return StudentService.getStudents(
            new Set<Id>{ studentId }
        ).get(studentId);
    }
}