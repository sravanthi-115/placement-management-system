public with sharing class HistoricalSyncBatch
    implements Database.Batchable<SObject>, Database.AllowsCallouts {

    public Database.QueryLocator start(Database.BatchableContext context) {

        return Database.getQueryLocator(
            'SELECT Id, Name, Integration_Status__c, ' +
            'External_Candidate_Id__c ' +
            'FROM Application__c ' +
            'WHERE Status__c = \'Selected\''
        );
    }

    public void execute(
        Database.BatchableContext context,
        List<Application__c> applications
    ) {

        List<Application__c> applicationsToUpdate =
            new List<Application__c>();

        for (Application__c applicationRecord : applications) {

            try {

                Map<String, Object> historicalData =
                    new Map<String, Object>();

                historicalData.put(
                    'applicationId',
                    applicationRecord.Id
                );

                historicalData.put(
                    'applicationName',
                    applicationRecord.Name
                );

                historicalData.put(
                    'integrationStatus',
                    applicationRecord.Integration_Status__c
                );

                historicalData.put(
                    'externalCandidateId',
                    applicationRecord.External_Candidate_Id__c
                );

                String requestBody =
                    JSON.serialize(historicalData);

                HttpRequest request =
                    new HttpRequest();

                request.setEndpoint(
                    'callout:Recruitment_API/post'
                );

                request.setMethod('POST');

                request.setHeader(
                    'Content-Type',
                    'application/json'
                );

                // Idempotency key
                request.setHeader(
                    'Idempotency-Key',
                    'HIST-' + String.valueOf(applicationRecord.Id)
                );

                request.setBody(requestBody);

                request.setTimeout(10000);

                Http http = new Http();

                HttpResponse response =
                    http.send(request);

                Integer statusCode =
                    response.getStatusCode();

                System.debug(
                    'Historical Sync Status Code: '
                    + statusCode
                );

                System.debug(
                    'Historical Sync Response: '
                    + response.getBody()
                );

                if (
                    statusCode >= 200 &&
                    statusCode < 300
                ) {

                    applicationsToUpdate.add(
                        new Application__c(
                            Id = applicationRecord.Id,
                            Integration_Status__c = 'Sent',
                            Integration_Error__c = null,
                            Last_Integration_Attempt__c =
                                System.now()
                        )
                    );

                } else {

                    applicationsToUpdate.add(
                        new Application__c(
                            Id = applicationRecord.Id,
                            Integration_Status__c = 'Failed',
                            Integration_Error__c =
                                'Historical sync failed. HTTP '
                                + statusCode
                                + '. Response: '
                                + response.getBody(),
                            Last_Integration_Attempt__c =
                                System.now()
                        )
                    );
                }

            } catch (Exception e) {

                System.debug(
                    'Historical Sync Error: '
                    + e.getMessage()
                );

                applicationsToUpdate.add(
                    new Application__c(
                        Id = applicationRecord.Id,
                        Integration_Status__c = 'Failed',
                        Integration_Error__c =
                            'Historical synchronization error: '
                            + e.getMessage(),
                        Last_Integration_Attempt__c =
                            System.now()
                    )
                );
            }
        }

        if (!applicationsToUpdate.isEmpty()) {

            update applicationsToUpdate;
        }
    }

    public void finish(
        Database.BatchableContext context
    ) {

        System.debug(
            'Historical synchronization batch completed.'
        );
    }
}