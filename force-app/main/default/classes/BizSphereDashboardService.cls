
public with sharing class BizSphereDashboardService {

    public class DashboardSummary {

        @AuraEnabled
        public Integer totalAccounts { get; set; }

        @AuraEnabled
        public Integer openOpportunities { get; set; }

        @AuraEnabled
        public Integer openLeads { get; set; }

        @AuraEnabled
        public Integer openCases { get; set; }

        @AuraEnabled
        public Integer pendingInvoices { get; set; }

        @AuraEnabled
        public Integer failedPayments { get; set; }

        @AuraEnabled
        public Integer lowStockInventories { get; set; }
    }

    @AuraEnabled(cacheable=true)
    public static DashboardSummary getDashboardSummary() {

        DashboardSummary summary = new DashboardSummary();

        summary.totalAccounts = [
            SELECT COUNT()
            FROM Account
            WITH USER_MODE
        ];

        summary.openOpportunities = [
            SELECT COUNT()
            FROM Opportunity
            WHERE IsClosed = false
            WITH USER_MODE
        ];

        summary.openLeads = [
            SELECT COUNT()
            FROM Lead
            WHERE IsConverted = false
            WITH USER_MODE
        ];

        summary.openCases = [
            SELECT COUNT()
            FROM Case
            WHERE IsClosed = false
            WITH USER_MODE
        ];

        summary.pendingInvoices = [
            SELECT COUNT()
            FROM BizSphere_Invoice__c
            WHERE Invoice_Status__c IN ('Pending', 'Overdue')
            WITH USER_MODE
        ];

        summary.failedPayments = [
            SELECT COUNT()
            FROM BizSphere_Payment__c
            WHERE Payment_Status__c = 'Failed'
            WITH USER_MODE
        ];

        summary.lowStockInventories = [
            SELECT COUNT()
            FROM BizSphere_Inventory__c
            WHERE Stock_Status__c IN ('Low Stock', 'Out of Stock')
            WITH USER_MODE
        ];

        return summary;
    }
}
