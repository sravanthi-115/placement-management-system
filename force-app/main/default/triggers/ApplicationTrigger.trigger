trigger ApplicationTrigger on Application__c (after update) {

    List<Application__c> applicationsToUpdate = new List<Application__c>();
    List<Id> applicationIds = new List<Id>();

    for (Application__c newApplication : Trigger.new) {

        Application__c oldApplication =
            Trigger.oldMap.get(newApplication.Id);

        // Start integration when Application becomes Selected
        if (
            newApplication.Status__c == 'Selected' &&
            oldApplication.Status__c != 'Selected'
        ) {

            applicationsToUpdate.add(
                new Application__c(
                    Id = newApplication.Id,
                    Integration_Status__c = 'Sending',
                    Last_Integration_Attempt__c = System.now(),
                    Integration_Error__c = null
                )
            );

            applicationIds.add(newApplication.Id);
        }
    }

    // Mark applications as Pending
    if (!applicationsToUpdate.isEmpty()) {
        update applicationsToUpdate;
    }

    // Enqueue processing after the status update
    for (Id applicationId : applicationIds) {
        System.enqueueJob(
            new CandidateSyncQueueable(applicationId)
        );
    }
}