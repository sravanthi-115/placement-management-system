public with sharing class ApplicationService {

    /*
     * BULK SAFE ELIGIBILITY VALIDATION
     */
    public static void validateApplications(List<Application__c> applications){

        // STEP 1
        Set<Id> studentIds = new Set<Id>();
        Set<Id> jobIds = new Set<Id>();

        for(Application__c app : applications){

            if(app.Student__c != null){
                studentIds.add(app.Student__c);
            }

            if(app.Job__c != null){
                jobIds.add(app.Job__c);
            }

        }

        // STEP 2
        Map<Id,Student__c> studentsById =
            StudentService.getStudents(studentIds);

        Map<Id,Job__c> jobsById =
            JobService.getJobs(jobIds);

        // STEP 3
        for(Application__c app : applications){

            validateApplication(app);

            Student__c student =
                studentsById.get(app.Student__c);

            Job__c job =
                jobsById.get(app.Job__c);

            if(student == null || job == null){
                continue;
            }

            if(student.CGPA__c < job.Minimum_CGPA__c){

                app.addError(
                    'Student CGPA is below the required minimum.'
                );

            }

            if(Date.today() > job.Closing_Date__c){

                app.addError(
                    'Application deadline has passed.'
                );

            }

        }

    }

    /*
     * BASIC VALIDATION
     */
    public static void validateApplication(Application__c app){

        if(app.Student__c == null){
            app.addError('Student is required.');
        }

        if(app.Job__c == null){
            app.addError('Job is required.');
        }

    }

}