import { LightningElement } from 'lwc';
import verifyCertification from '@salesforce/apex/CertificationVerificationService.verifyCertification';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class CertificationVerifier extends LightningElement {

    certificationNumber = '';
    result;
    errorMessage;
    isLoading = false;

    handleChange(event) {
        this.certificationNumber = event.target.value;
        this.errorMessage = undefined;
        this.result = undefined;
    }

    async handleVerify() {

        if (!this.certificationNumber) {
            this.showToast(
                'Error',
                'Please enter a certification number.',
                'error'
            );
            return;
        }

        this.isLoading = true;
        this.errorMessage = undefined;
        this.result = undefined;

        try {

            const response = await verifyCertification({
                certificationNumber: this.certificationNumber
            });

            this.result = response;

            this.showToast(
                'Success',
                'Certification verification completed.',
                'success'
            );

        } catch (error) {

            this.errorMessage =
                error?.body?.message ||
                'Certification verification failed.';

            this.showToast(
                'Verification Failed',
                this.errorMessage,
                'error'
            );

        } finally {

            this.isLoading = false;
        }
    }

    get hasResult() {
        return this.result !== undefined;
    }

    get hasError() {
        return this.errorMessage !== undefined;
    }

    showToast(title, message, variant) {

        this.dispatchEvent(
            new ShowToastEvent({
                title,
                message,
                variant
            })
        );
    }
}