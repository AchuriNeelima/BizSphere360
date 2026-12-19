@IsTest
private class BizSphereOpportunityServiceTest {

    @IsTest
    static void testGetOpenOpportunities() {

        Account testAccount = new Account(
            Name = 'BizSphere Opportunity Test Account'
        );
        insert testAccount;

        List<Opportunity> testOpportunities =
            new List<Opportunity>{

                new Opportunity(
                    Name = 'Test Open Opportunity',
                    AccountId = testAccount.Id,
                    StageName = 'Prospecting',
                    CloseDate = Date.today().addDays(30),
                    Amount = 50000
                ),

                new Opportunity(
                    Name = 'Test Second Open Opportunity',
                    AccountId = testAccount.Id,
                    StageName = 'Qualification',
                    CloseDate = Date.today().addDays(45),
                    Amount = 75000
                ),

                new Opportunity(
                    Name = 'Test Closed Opportunity',
                    AccountId = testAccount.Id,
                    StageName = 'Closed Won',
                    CloseDate = Date.today(),
                    Amount = 100000
                )
            };

        insert testOpportunities;

        Test.startTest();

        List<Opportunity> results =
            BizSphereOpportunityService.getOpenOpportunities();

        Test.stopTest();

        System.assertEquals(
            2,
            results.size(),
            'Only open opportunities should be returned.'
        );

        for (Opportunity opp : results) {
            System.assert(
                opp.StageName == 'Prospecting' ||
                opp.StageName == 'Qualification',
                'Only open opportunities should be returned.'
            );
        }
    }
}