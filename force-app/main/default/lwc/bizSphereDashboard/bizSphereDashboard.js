import { LightningElement, wire } from 'lwc';

import getDashboardSummary
    from '@salesforce/apex/BizSphereDashboardService.getDashboardSummary';

export default class BizSphereDashboard extends LightningElement {

    dashboardData;
    error;
    isLoading = true;

    @wire(getDashboardSummary)
    wiredDashboard({ data, error }) {

        this.isLoading = false;

        if (data) {
            this.dashboardData = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.dashboardData = undefined;
        }
    }

    get hasData() {
        return this.dashboardData !== undefined;
    }

    get errorMessage() {
        return this.error?.body?.message || 'Unable to load dashboard data.';
    }
}