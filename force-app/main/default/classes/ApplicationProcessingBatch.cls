public class ApplicationProcessingBatch implements Database.Batchable<Application__c> {

    public System.Iterable<Application__c> start(
        Database.BatchableContext context
    ) {
        return [
            SELECT Id,
                   Name,
                   Status__c,
                   Placement_Officer_Email__c
            FROM Application__c
        ];
    }

    public void execute(
        Database.BatchableContext context,
        List<Application__c> scope
    ) {
        for (Application__c applicationRecord : scope) {
            System.debug(
                'Processing Application: ' + applicationRecord.Name
            );
        }
    }

    public void finish(Database.BatchableContext context) {
        System.debug(
            'Application Processing Batch completed successfully.'
        );
    }
}