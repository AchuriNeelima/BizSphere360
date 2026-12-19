@IsTest
private class BizSphereDashboardServiceTest {

    @IsTest
    static void testGetDashboardSummary() {

        // Create Account
        Account testAccount = new Account(
            Name = 'BizSphere Dashboard Test Account'
        );
        insert testAccount;

        // Create Opportunity
        Opportunity testOpportunity = new Opportunity(
            Name = 'Dashboard Test Opportunity',
            AccountId = testAccount.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30),
            Amount = 50000
        );
        insert testOpportunity;

        // Create Lead
        Lead testLead = new Lead(
            FirstName = 'Neelima',
            LastName = 'DashboardTest',
            Company = 'BizSphere Technologies',
            Status = 'Open - Not Contacted',
            LeadSource = 'Web'
        );
        insert testLead;

        // Create Case
        Case testCase = new Case(
            Subject = 'Dashboard Test Case',
            Status = 'New',
            Priority = 'High',
            Origin = 'Phone',
            AccountId = testAccount.Id
        );
        insert testCase;

        // Create Pending Invoice
        BizSphere_Invoice__c testInvoice =
            new BizSphere_Invoice__c(
                Account__c = testAccount.Id,
                Invoice_Amount__c = 10000,
                Invoice_Status__c = 'Pending',
                Due_Date__c = Date.today().addDays(10)
            );
        insert testInvoice;

        // Create Failed Payment
        BizSphere_Payment__c testPayment =
            new BizSphere_Payment__c(
                Account__c = testAccount.Id,
                Payment_Amount__c = 5000,
                Payment_Date__c = Date.today(),
                Payment_Method__c = 'UPI',
                Payment_Status__c = 'Failed',
                Transaction_ID__c = 'DASH-TXN-001',
                Payment_Reference__c = 'DASH-REF-001'
            );
        insert testPayment;

        // Create Low Stock Inventory
        BizSphere_Inventory__c testInventory =
            new BizSphere_Inventory__c(
                Name = 'Dashboard Test Inventory',
                Quantity_Available__c = 5,
                Reorder_Level__c = 10
            );
        insert testInventory;

        Test.startTest();

        BizSphereDashboardService.DashboardSummary results =
            BizSphereDashboardService.getDashboardSummary();

        Test.stopTest();

        // Verify dashboard metrics
        System.assert(
            results.totalAccounts >= 1,
            'Account count should include the test account.'
        );

        System.assert(
            results.openOpportunities >= 1,
            'Open opportunity count should include the test opportunity.'
        );

        System.assert(
            results.openLeads >= 1,
            'Open lead count should include the test lead.'
        );

        System.assert(
            results.openCases >= 1,
            'Open case count should include the test case.'
        );

        System.assert(
            results.pendingInvoices >= 1,
            'Pending invoice count should include the test invoice.'
        );

        System.assert(
            results.failedPayments >= 1,
            'Failed payment count should include the test payment.'
        );

        System.assert(
            results.lowStockInventories >= 1,
            'Low stock count should include the test inventory.'
        );
    }
}