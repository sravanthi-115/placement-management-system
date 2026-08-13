import { LightningElement, api } from 'lwc';

export default class JobCard extends LightningElement {

    @api job;
    @api isSubmitting = false;
    @api isSubmitted = false;

    get buttonLabel() {

        if (this.isSubmitting) {
            return 'Submitting...';
        }

        if (this.isSubmitted) {
            return '✓ APPLICATION SUBMITTED';
        }

        return 'APPLY';
    }

    get isButtonDisabled() {
        return this.isSubmitting || this.isSubmitted;
    }

    handleViewDetails() {

        this.dispatchEvent(
            new CustomEvent('viewdetails', {
                detail: {
                    jobId: this.job.Id
                }
            })
        );

    }

    handleApply() {

        if (this.isSubmitting || this.isSubmitted) {
            return;
        }

        this.dispatchEvent(
            new CustomEvent('apply', {
                detail: {
                    jobId: this.job.Id
                }
            })
        );

    }
}