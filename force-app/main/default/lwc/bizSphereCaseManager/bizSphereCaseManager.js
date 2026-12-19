import { LightningElement, wire } from 'lwc';
import getCases from '@salesforce/apex/BizSphereCaseLwcController.getCases';

const COLUMNS = [
    { label: 'Case Number', fieldName: 'CaseNumber', type: 'text' },
    { label: 'Subject', fieldName: 'Subject', type: 'text' },
    { label: 'Account Name', fieldName: 'accountName', type: 'text' },
    { label: 'Priority', fieldName: 'Priority', type: 'text' },
    { label: 'Status', fieldName: 'Status', type: 'text' }
];

export default class BizSphereCaseManager extends LightningElement {
    cases = [];
    filteredCases = [];
    columns = COLUMNS;
    selectedStatus = 'All';
    isLoading = true;
    error;

    statusOptions = [
        { label: 'All', value: 'All' },
        { label: 'New', value: 'New' },
        { label: 'Working', value: 'Working' },
        { label: 'Escalated', value: 'Escalated' },
        { label: 'Closed', value: 'Closed' }
    ];

    @wire(getCases)
    wiredCases({ data, error }) {
        this.isLoading = false;

        if (data) {
            this.cases = data.map(caseRecord => ({
                ...caseRecord,
                accountName: caseRecord.Account?.Name || '—'
            }));

            this.filterCases();
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.cases = [];
            this.filteredCases = [];
        }
    }

    handleStatusChange(event) {
        this.selectedStatus = event.detail.value;
        this.filterCases();
    }

    filterCases() {
        if (this.selectedStatus === 'All') {
            this.filteredCases = [...this.cases];
        } else {
            this.filteredCases = this.cases.filter(
                caseRecord => caseRecord.Status === this.selectedStatus
            );
        }
    }

    get hasCases() {
        return this.filteredCases.length > 0;
    }

    get errorMessage() {
        return this.error?.body?.message || 'Unable to load cases.';
    }
}