import { LightningElement } from 'lwc';
import getStudent from '@salesforce/apex/StudentProfileController.getStudent';
import saveStudent from '@salesforce/apex/StudentProfileController.saveStudent';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class StudentProfile extends LightningElement {

    // Use the Student record you are working with.
    studentId = 'a05dM00000fZTR2QAO';

    student = {};
    isLoading = true;
    isSaving = false;

    connectedCallback() {
        this.loadStudent();
    }

    loadStudent() {

        this.isLoading = true;

        getStudent({
            studentId: this.studentId
        })
            .then(result => {
                this.student = { ...result };
            })
            .catch(error => {
                console.error(
                    'STUDENT LOAD ERROR:',
                    JSON.stringify(error)
                );

                this.showToast(
                    'Error',
                    this.getErrorMessage(error),
                    'error'
                );
            })
            .finally(() => {
                this.isLoading = false;
            });
    }

    handleChange(event) {

        const field = event.target.dataset.field;

        this.student = {
            ...this.student,
            [field]: event.target.value
        };
    }

    handleSave() {

        if (!this.validateForm()) {
            return;
        }

        this.isSaving = true;

        saveStudent({
            studentId: this.studentId,
            email: this.student.Email__c,
            cgpa: this.student.CGPA__c
        })
            .then(result => {

                this.student = { ...result };

                this.showToast(
                    'Success',
                    'Student profile updated successfully.',
                    'success'
                );
            })
            .catch(error => {

                console.error(
                    'STUDENT SAVE ERROR:',
                    JSON.stringify(error)
                );

                this.showToast(
                    'Error',
                    this.getErrorMessage(error),
                    'error'
                );
            })
            .finally(() => {
                this.isSaving = false;
            });
    }

    validateForm() {

        const inputs =
            this.template.querySelectorAll('lightning-input');

        let isValid = true;

        inputs.forEach(input => {

            if (!input.reportValidity()) {
                isValid = false;
            }

        });

        return isValid;
    }

    getErrorMessage(error) {

        if (error && error.body) {

            if (typeof error.body.message === 'string') {
                return error.body.message;
            }

            if (Array.isArray(error.body)) {
                return error.body
                    .map(item => item.message)
                    .join(', ');
            }
        }

        return 'Something went wrong. Please try again.';
    }

    showToast(title, message, variant) {

        this.dispatchEvent(
            new ShowToastEvent({
                title: title,
                message: message,
                variant: variant
            })
        );
    }
}