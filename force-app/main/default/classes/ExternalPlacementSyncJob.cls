public class ExternalPlacementSyncJob implements Queueable {

    private Id applicationId;

    public ExternalPlacementSyncJob(Id applicationId) {
        this.applicationId = applicationId;
    }

    public void execute(QueueableContext context) {

        Application__c applicationRecord = [
            SELECT Id, Name, Status__c, Placement_Officer_Email__c
            FROM Application__c
            WHERE Id = :applicationId
            LIMIT 1
        ];

        System.debug(
            'External placement synchronization started for Application: '
            + applicationRecord.Name
        );

        System.enqueueJob(
            new PlacementNotificationJob(applicationRecord.Id)
        );
    }
}