import { LightningElement, wire } from 'lwc';

import getInvoices
    from '@salesforce/apex/BizSphereInvoiceLwcController.getInvoices';

const COLUMNS = [
    { label: 'Invoice Number', fieldName: 'Name', type: 'text' },
    { label: 'Customer Account', fieldName: 'accountName', type: 'text' },
    {
        label: 'Invoice Amount',
        fieldName: 'Invoice_Amount__c',
        type: 'currency'
    },
    { label: 'Status', fieldName: 'Invoice_Status__c', type: 'text' },
    { label: 'Due Date', fieldName: 'Due_Date__c', type: 'date' }
];

export default class BizSphereInvoiceManager extends LightningElement {

    invoices = [];
    filteredInvoices = [];
    columns = COLUMNS;

    selectedStatus = 'All';
    isLoading = true;
    error;

    statusOptions = [
        { label: 'All', value: 'All' },
        { label: 'Pending', value: 'Pending' },
        { label: 'Paid', value: 'Paid' },
        { label: 'Overdue', value: 'Overdue' }
    ];

    @wire(getInvoices)
    wiredInvoices({ data, error }) {

        this.isLoading = false;

        if (data) {
            this.invoices = data.map(invoice => ({
                ...invoice,
                accountName: invoice.Account__r
                    ? invoice.Account__r.Name
                    : '—'
            }));

            this.filterInvoices();
            this.error = undefined;

        } else if (error) {
            this.error = error;
            this.invoices = [];
            this.filteredInvoices = [];
        }
    }

    handleStatusChange(event) {
        this.selectedStatus = event.detail.value;
        this.filterInvoices();
    }

    filterInvoices() {

        if (this.selectedStatus === 'All') {
            this.filteredInvoices = [...this.invoices];
        } else {
            this.filteredInvoices = this.invoices.filter(
                invoice =>
                    invoice.Invoice_Status__c === this.selectedStatus
            );
        }
    }

    get hasInvoices() {
        return this.filteredInvoices.length > 0;
    }

    get errorMessage() {
        return this.error?.body?.message ||
            'Unable to load invoices.';
    }
}