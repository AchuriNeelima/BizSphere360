@IsTest
private class BizSpherePaymentServiceTest {

    @IsTest
    static void testGetFailedPayments() {

        // Create test Account
        Account testAccount = new Account(
            Name = 'BizSphere Payment Test Account'
        );
        insert testAccount;

        // Create test Payments
        List<BizSphere_Payment__c> testPayments =
            new List<BizSphere_Payment__c>{

                // Failed Payment
                new BizSphere_Payment__c(
                    Account__c = testAccount.Id,
                    Payment_Amount__c = 10000,
                    Payment_Date__c = Date.today(),
                    Payment_Method__c = 'UPI',
                    Payment_Status__c = 'Failed',
                    Transaction_ID__c = 'TEST-TXN-001',
                    Payment_Reference__c = 'TEST-REF-001'
                ),

                // Successful Payment
                new BizSphere_Payment__c(
                    Account__c = testAccount.Id,
                    Payment_Amount__c = 20000,
                    Payment_Date__c = Date.today(),
                    Payment_Method__c = 'UPI',
                    Payment_Status__c = 'Successful',
                    Transaction_ID__c = 'TEST-TXN-002',
                    Payment_Reference__c = 'TEST-REF-002'
                )
            };

        insert testPayments;

        // Execute Apex method
        Test.startTest();

        List<BizSphere_Payment__c> results =
            BizSpherePaymentService.getFailedPayments();

        Test.stopTest();

        // Verify only Failed payments are returned
        System.assertEquals(
            1,
            results.size(),
            'Only failed payments should be returned.'
        );

        System.assertEquals(
            'Failed',
            results[0].Payment_Status__c
        );

        System.assertEquals(
            'TEST-TXN-001',
            results[0].Transaction_ID__c
        );
    }
}