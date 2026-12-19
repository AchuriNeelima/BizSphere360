import { LightningElement, wire } from 'lwc';
import getAccounts from '@salesforce/apex/BizSphereAccountLwcController.getAccounts';

const COLUMNS = [
    { label: 'Account Name', fieldName: 'Name', type: 'text' },
    { label: 'Account Type', fieldName: 'Type', type: 'text' },
    { label: 'Industry', fieldName: 'Industry', type: 'text' },
    { label: 'Phone', fieldName: 'Phone', type: 'phone' },
    { label: 'Website', fieldName: 'Website', type: 'url' }
];

export default class BizSphereAccountManager extends LightningElement {
    accounts = [];
    filteredAccounts = [];
    columns = COLUMNS;
    selectedType = 'All';
    isLoading = true;
    error;

    typeOptions = [
        { label: 'All', value: 'All' },
        { label: 'Prospect', value: 'Prospect' },
        { label: 'Customer - Direct', value: 'Customer - Direct' },
        { label: 'Customer - Channel', value: 'Customer - Channel' },
        { label: 'Channel Partner / Reseller', value: 'Channel Partner / Reseller' },
        { label: 'Installation Partner', value: 'Installation Partner' },
        { label: 'Other', value: 'Other' }
    ];

    @wire(getAccounts)
    wiredAccounts({ data, error }) {
        this.isLoading = false;

        if (data) {
            this.accounts = data;
            this.filterAccounts();
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.accounts = [];
            this.filteredAccounts = [];
        }
    }

    handleTypeChange(event) {
        this.selectedType = event.detail.value;
        this.filterAccounts();
    }

    filterAccounts() {
        if (this.selectedType === 'All') {
            this.filteredAccounts = [...this.accounts];
        } else {
            this.filteredAccounts = this.accounts.filter(
                account => account.Type === this.selectedType
            );
        }
    }

    get hasAccounts() {
        return this.filteredAccounts.length > 0;
    }

    get errorMessage() {
        return this.error?.body?.message || 'Unable to load accounts.';
    }
}