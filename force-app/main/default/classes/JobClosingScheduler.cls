global class JobClosingScheduler implements Schedulable {

    global void execute(SchedulableContext context) {

        List<Job__c> jobsToClose = [
            SELECT Id, Name, Closing_Date__c
            FROM Job__c
            WHERE Closing_Date__c < :Date.today()
        ];

        for (Job__c jobRecord : jobsToClose) {
            System.debug(
                'Expired Job: ' + jobRecord.Name
            );
        }

        System.debug(
            'Scheduled Job Closing process completed.'
        );
    }
}