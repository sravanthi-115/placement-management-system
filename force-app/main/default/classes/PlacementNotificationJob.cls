public class PlacementNotificationJob implements Queueable {

    private Id applicationId;

    public PlacementNotificationJob(Id applicationId) {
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
            'Placement notification processed for Application: '
            + applicationRecord.Name
        );

        System.debug(
            'Placement Officer Email: '
            + applicationRecord.Placement_Officer_Email__c
        );
    }
}