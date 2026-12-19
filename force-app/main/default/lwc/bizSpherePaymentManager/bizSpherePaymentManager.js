import { LightningElement, wire } from 'lwc';

import getPayments
    from '@salesforce/apex/BizSpherePaymentLwcController.getPayments';

const COLUMNS = [
    { label: 'Payment Number', fieldName: 'Name', type: 'text' },
    { label: 'Customer Account', fieldName: 'accountName', type: 'text' },
    { label: 'Invoice Number', fieldName: 'invoiceName', type: 'text' },
    {
        label: 'Payment Amount',
        fieldName: 'Payment_Amount__c',
        type: 'currency'
    },
    { label: 'Payment Method', fieldName: 'Payment_Method__c', type: 'text' },
    { label: 'Payment Status', fieldName: 'Payment_Status__c', type: 'text' },
    { label: 'Payment Date', fieldName: 'Payment_Date__c', type: 'date' }
];

export default class BizSpherePaymentManager extends LightningElement {

    payments = [];
    filteredPayments = [];
    columns = COLUMNS;

    selectedStatus = 'All';
    isLoading = true;
    error;

    statusOptions = [
        { label: 'All', value: 'All' },
        { label: 'Successful', value: 'Successful' },
        { label: 'Failed', value: 'Failed' },
        { label: 'Pending', value: 'Pending' }
    ];

    @wire(getPayments)
    wiredPayments({ data, error }) {

        this.isLoading = false;

        if (data) {
            this.payments = data.map(payment => ({
                ...payment,
                accountName: payment.BizSphere_Invoice__r?.Account__r?.Name || '—',
                invoiceName: payment.BizSphere_Invoice__r?.Name || '—'
            }));

            this.filterPayments();
            this.error = undefined;

        } else if (error) {
            this.error = error;
            this.payments = [];
            this.filteredPayments = [];
        }
    }

    handleStatusChange(event) {
        this.selectedStatus = event.detail.value;
        this.filterPayments();
    }

    filterPayments() {

        if (this.selectedStatus === 'All') {
            this.filteredPayments = [...this.payments];
        } else {
            this.filteredPayments = this.payments.filter(
                payment =>
                    payment.Payment_Status__c === this.selectedStatus
            );
        }
    }

    get hasPayments() {
        return this.filteredPayments.length > 0;
    }

    get errorMessage() {
        return this.error?.body?.message ||
            'Unable to load payments.';
    }
}