
@IsTest
private class BizSphereOpportunityLwcControllerTest {

    @IsTest
    static void testGetOpportunities() {

        Account testAccount = new Account(
            Name = 'Test Opportunity Account'
        );
        insert testAccount;

        Opportunity testOpportunity = new Opportunity(
            Name = 'Test BizSphere Opportunity',
            AccountId = testAccount.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30),
            Amount = 25000
        );
        insert testOpportunity;

        Test.startTest();
        List<Opportunity> results =
            BizSphereOpportunityLwcController.getOpportunities();
        Test.stopTest();

        System.assertNotEquals(null, results);
        System.assertEquals(1, results.size());
        System.assertEquals(testOpportunity.Id, results[0].Id);
        System.assertEquals(
            'Test BizSphere Opportunity',
            results[0].Name
        );
        System.assertEquals(testAccount.Id, results[0].AccountId);
        System.assertEquals('Prospecting', results[0].StageName);
        System.assertEquals(25000, results[0].Amount);
        System.assertEquals(
            Date.today().addDays(30),
            results[0].CloseDate
        );
    }
}
