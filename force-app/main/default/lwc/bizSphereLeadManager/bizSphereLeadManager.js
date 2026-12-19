
import { LightningElement, wire } from 'lwc';
import getLeads from '@salesforce/apex/BizSphereLeadLwcController.getLeads';

const COLUMNS = [
    { label: 'Lead Name', fieldName: 'Name', type: 'text' },
    { label: 'Company', fieldName: 'Company', type: 'text' },
    { label: 'Email', fieldName: 'Email', type: 'email' },
    { label: 'Phone', fieldName: 'Phone', type: 'phone' },
    { label: 'Lead Status', fieldName: 'Status', type: 'text' }
];

export default class BizSphereLeadManager extends LightningElement {
    leads = [];
    filteredLeads = [];
    columns = COLUMNS;
    selectedStatus = 'All';
    isLoading = true;
    error;

    statusOptions = [
        { label: 'All', value: 'All' },
        { label: 'Open - Not Contacted', value: 'Open - Not Contacted' },
        { label: 'Working - Contacted', value: 'Working - Contacted' },
        { label: 'Closed - Converted', value: 'Closed - Converted' },
        { label: 'Closed - Not Converted', value: 'Closed - Not Converted' }
    ];

    @wire(getLeads)
    wiredLeads({ data, error }) {
        this.isLoading = false;

        if (data) {
            this.leads = data;
            this.filterLeads();
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.leads = [];
            this.filteredLeads = [];
        }
    }

    handleStatusChange(event) {
        this.selectedStatus = event.detail.value;
        this.filterLeads();
    }

    filterLeads() {
        if (this.selectedStatus === 'All') {
            this.filteredLeads = [...this.leads];
        } else {
            this.filteredLeads = this.leads.filter(
                lead => lead.Status === this.selectedStatus
            );
        }
    }

    get hasLeads() {
        return this.filteredLeads.length > 0;
    }

    get errorMessage() {
        return this.error?.body?.message || 'Unable to load leads.';
    }
}
