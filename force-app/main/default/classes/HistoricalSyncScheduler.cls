public with sharing class HistoricalSyncScheduler
    implements Schedulable {

    public void execute(SchedulableContext context) {

        // Scope = 50 because the batch performs
        // one HTTP callout per application.
        Database.executeBatch(
            new HistoricalSyncBatch(),
            50
        );
    }
}