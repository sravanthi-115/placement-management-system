import { LightningElement } from 'lwc';
import submitApplication from '@salesforce/apex/ApplicationController.submitApplication';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class EligibleJobs extends LightningElement {

    job = {
        Id: 'a06dM00000QGeybQAD',
        Name: 'Eligible Job',
        Minimum_CGPA__c: 7.0,
        Closing_Date__c: '2026-12-31'
    };

    jobs = [this.job];

    isSubmitting = false;
    isSubmitted = false;
    selectedJob = null;

    /*
     * VIEW DETAILS
     * Child jobCard sends the event to this parent.
     */
    handleViewDetails(event) {

        const jobId = event.detail.jobId;

        const selected = this.jobs.find(
            job => job.Id === jobId
        );

        if (selected) {
            this.selectedJob = selected;

            console.log(
                'Selected Job:',
                JSON.stringify(selected)
            );
        }
    }

    /*
     * APPLY
     * Child jobCard sends the apply event to this parent.
     */
    handleApply(event) {

        const jobId = event.detail.jobId;

        // Prevent repeated clicks
        if (this.isSubmitting || this.isSubmitted) {
            return;
        }

        this.isSubmitting = true;

        submitApplication({ jobId: jobId })
            .then(result => {

                this.isSubmitted = true;

                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Success',
                        message: 'Application submitted successfully.',
                        variant: 'success'
                    })
                );

                console.log(
                    'Application Id:',
                    result
                );
            })
            .catch(error => {

                console.error(
                    'FULL APPLICATION ERROR:',
                    JSON.stringify(error)
                );

                let message =
                    'We could not submit your application. Please try again.';

                if (error && error.body) {

                    if (
                        typeof error.body.message === 'string'
                    ) {
                        message = error.body.message;
                    }

                    else if (
                        Array.isArray(error.body)
                    ) {
                        message = error.body
                            .map(e => e.message)
                            .join(', ');
                    }
                }

                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Application Failed',
                        message: message,
                        variant: 'error'
                    })
                );
            })
            .finally(() => {

                this.isSubmitting = false;

            });
    }
}