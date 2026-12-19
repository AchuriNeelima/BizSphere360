import { LightningElement, wire } from 'lwc';
import getOpportunities from '@salesforce/apex/BizSphereOpportunityLwcController.getOpportunities';

const COLUMNS = [
    { label: 'Opportunity Name', fieldName: 'Name', type: 'text' },
    { label: 'Account Name', fieldName: 'accountName', type: 'text' },
    { label: 'Stage', fieldName: 'StageName', type: 'text' },
    {
        label: 'Amount',
        fieldName: 'Amount',
        type: 'currency',
        typeAttributes: {
            currencyCode: 'INR',
            maximumFractionDigits: 2
        }
    },
    { label: 'Close Date', fieldName: 'CloseDate', type: 'date' }
];

export default class BizSphereOpportunityManager extends LightningElement {
    opportunities = [];
    filteredOpportunities = [];
    columns = COLUMNS;
    selectedStage = 'All';
    isLoading = true;
    error;

    stageOptions = [
        { label: 'All', value: 'All' },
        { label: 'Prospecting', value: 'Prospecting' },
        { label: 'Qualification', value: 'Qualification' },
        { label: 'Needs Analysis', value: 'Needs Analysis' },
        { label: 'Value Proposition', value: 'Value Proposition' },
        { label: 'Proposal', value: 'Proposal' },
        { label: 'Negotiation', value: 'Negotiation' },
        { label: 'Closed Won', value: 'Closed Won' },
        { label: 'Closed Lost', value: 'Closed Lost' }
    ];

    @wire(getOpportunities)
    wiredOpportunities({ data, error }) {
        this.isLoading = false;

        if (data) {
            this.opportunities = data.map(opportunity => ({
                ...opportunity,
                accountName: opportunity.Account?.Name || '—'
            }));

            this.filterOpportunities();
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.opportunities = [];
            this.filteredOpportunities = [];
        }
    }

    handleStageChange(event) {
        this.selectedStage = event.detail.value;
        this.filterOpportunities();
    }

    filterOpportunities() {
        if (this.selectedStage === 'All') {
            this.filteredOpportunities = [...this.opportunities];
        } else {
            this.filteredOpportunities = this.opportunities.filter(
                opportunity => opportunity.StageName === this.selectedStage
            );
        }
    }

    get hasOpportunities() {
        return this.filteredOpportunities.length > 0;
    }

    get errorMessage() {
        return this.error?.body?.message || 'Unable to load opportunities.';
    }
}