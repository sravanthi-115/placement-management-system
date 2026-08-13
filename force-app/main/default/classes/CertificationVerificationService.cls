public with sharing class CertificationVerificationService {

    @AuraEnabled
    public static String verifyCertification(String certificationNumber) {

        if (String.isBlank(certificationNumber)) {
            throw new AuraHandledException(
                'Certification number is required.'
            );
        }

        HttpRequest request = new HttpRequest();

        request.setEndpoint(
            'callout:Certification_API/get?certificationNumber='
            + EncodingUtil.urlEncode(certificationNumber, 'UTF-8')
        );

        request.setMethod('GET');
        request.setHeader('Accept', 'application/json');
        request.setTimeout(10000);

        Http http = new Http();

        try {
            HttpResponse response = http.send(request);

            Integer statusCode = response.getStatusCode();

            System.debug(
                'Certification API Status Code: ' + statusCode
            );

            System.debug(
                'Certification API Response: ' + response.getBody()
            );

            if (statusCode >= 200 && statusCode < 300) {
                return response.getBody();
            }

            if (statusCode == 400) {
                throw new AuraHandledException(
                    'Invalid certification request. HTTP 400.'
                );
            }

            if (statusCode == 401) {
                throw new AuraHandledException(
                    'Authentication failure. HTTP 401.'
                );
            }

            if (statusCode == 403) {
                throw new AuraHandledException(
                    'Access denied by certification API. HTTP 403.'
                );
            }

            if (statusCode >= 500) {
                throw new AuraHandledException(
                    'Certification service is temporarily unavailable. HTTP '
                    + statusCode
                );
            }

            throw new AuraHandledException(
                'Unexpected certification API response. HTTP '
                + statusCode
            );

        } catch (CalloutException e) {

            System.debug(
                'Certification API Callout Error: ' + e.getMessage()
            );

            throw new AuraHandledException(
                'Unable to connect to the certification service.'
            );
        }
    }
}