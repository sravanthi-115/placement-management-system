public class ApplicationPostProcessingJob implements Queueable {

    private Id applicationId;

    public ApplicationPostProcessingJob(Id applicationId) {
        this.applicationId = applicationId;
    }

    public void execute(QueueableContext context) {

        Application__c applicationRecord = [
            SELECT Id,
                   Name,
                   Status__c,
                   Placement_Officer_Email__c
            FROM Application__c
            WHERE Id = :applicationId
            LIMIT 1
        ];

        System.debug(
            'Background processing started for Application: '
            + applicationRecord.Name
        );

        System.debug(
            'Application Status: '
            + applicationRecord.Status__c
        );

        System.debug(
            'Placement Officer Email: '
            + applicationRecord.Placement_Officer_Email__c
        );
    }
}