public with sharing class CandidateSyncQueueable
    implements Queueable, Database.AllowsCallouts {

    private Id applicationId;

    public CandidateSyncQueueable(Id applicationId) {
        this.applicationId = applicationId;
    }

    public void execute(QueueableContext context) {

        Application__c applicationRecord;

        try {

            // Get Application and related Student and Job information
            applicationRecord = [
                SELECT Id,
                       Name,
                       Application_Date__c,
                       Status__c,
                       Student__c,
                       Student__r.Name,
                       Student__r.Email__c,
                       Student__r.Department__c,
                       Student__r.CGPA__c,
                       Job__c,
                       Job__r.Name,
                       Job__r.Company__c
                FROM Application__c
                WHERE Id = :applicationId
                LIMIT 1
            ];

            // Build candidate data
            Map<String, Object> candidateData =
                new Map<String, Object>();

            candidateData.put(
                'studentId',
                applicationRecord.Student__c
            );

            candidateData.put(
                'name',
                applicationRecord.Student__r.Name
            );

            candidateData.put(
                'email',
                applicationRecord.Student__r.Email__c
            );

            candidateData.put(
                'branch',
                applicationRecord.Student__r.Department__c
            );

            candidateData.put(
                'cgpa',
                applicationRecord.Student__r.CGPA__c
            );

            candidateData.put(
                'jobId',
                applicationRecord.Job__c
            );

            candidateData.put(
                'company',
                applicationRecord.Job__r.Company__c
            );

            candidateData.put(
                'role',
                applicationRecord.Job__r.Name
            );

            candidateData.put(
                'selectionDate',
                applicationRecord.Application_Date__c
            );

            String requestBody =
                JSON.serialize(candidateData);

            System.debug(
                'Recruitment API Request: ' + requestBody
            );

            // Create HTTP request
            HttpRequest request = new HttpRequest();

            request.setEndpoint(
                'callout:Recruitment_API/post'
            );

            request.setMethod('POST');

            request.setHeader(
                'Content-Type',
                'application/json'
            );

            request.setBody(requestBody);

            request.setTimeout(10000);

            // Perform callout BEFORE any DML
            Http http = new Http();

            HttpResponse response =
                http.send(request);

            Integer statusCode =
                response.getStatusCode();

            System.debug(
                'Recruitment API Status Code: '
                + statusCode
            );

            System.debug(
                'Recruitment API Response: '
                + response.getBody()
            );

            // SUCCESS
            if (statusCode >= 200 &&
                statusCode < 300) {

                applicationRecord.Integration_Status__c =
                    'Sent';

                applicationRecord.External_Candidate_Id__c =
                    'APP-' + applicationRecord.Id;

                applicationRecord.Integration_Error__c =
                    null;

                applicationRecord.Last_Integration_Attempt__c =
                    System.now();

                update applicationRecord;

                System.debug(
                    'Candidate synchronization successful.'
                );
            }

            // 401
            else if (statusCode == 401) {

                markFailed(
                    applicationRecord,
                    'Authentication failure from external API. HTTP 401.'
                );
            }

            // 403
            else if (statusCode == 403) {

                markFailed(
                    applicationRecord,
                    'External API rejected the request. HTTP 403.'
                );
            }

            // 400
            else if (statusCode == 400) {

                markFailed(
                    applicationRecord,
                    'Bad request sent to external API. HTTP 400. Response: '
                    + response.getBody()
                );
            }

            // 500+
            else if (statusCode >= 500) {

                markFailed(
                    applicationRecord,
                    'External server error. HTTP '
                    + statusCode
                    + '. Response: '
                    + response.getBody()
                );
            }

            // Other response
            else {

                markFailed(
                    applicationRecord,
                    'Unexpected external API response. HTTP '
                    + statusCode
                    + '. Response: '
                    + response.getBody()
                );
            }

        }
        catch (Exception e) {

            System.debug(
                'Candidate Sync Error: '
                + e.getMessage()
            );

            System.debug(
                'Candidate Sync Stack Trace: '
                + e.getStackTraceString()
            );

            if (applicationRecord != null) {

                try {

                    applicationRecord.Integration_Status__c =
                        'Failed';

                    applicationRecord.Integration_Error__c =
                        e.getMessage();

                    applicationRecord.Last_Integration_Attempt__c =
                        System.now();

                    update applicationRecord;

                }
                catch (Exception updateError) {

                    System.debug(
                        'Unable to save integration failure: '
                        + updateError.getMessage()
                    );
                }
            }
        }
    }

    private static void markFailed(
        Application__c applicationRecord,
        String errorMessage
    ) {

        applicationRecord.Integration_Status__c =
            'Failed';

        applicationRecord.Integration_Error__c =
            errorMessage;

        applicationRecord.Last_Integration_Attempt__c =
            System.now();

        update applicationRecord;
    }
}