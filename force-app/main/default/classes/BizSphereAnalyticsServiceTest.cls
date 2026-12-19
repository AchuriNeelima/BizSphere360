@IsTest
private class BizSphereAnalyticsServiceTest {

    @IsTest
    static void testGetAnalyticsSummary() {

        Account testAccount = new Account(
            Name = 'BizSphere Analytics Test Account'
        );
        insert testAccount;

        Contact testContact = new Contact(
            LastName = 'AnalyticsTest',
            AccountId = testAccount.Id
        );
        insert testContact;

        Opportunity wonOpportunity = new Opportunity(
            Name = 'Analytics Won Opportunity',
            AccountId = testAccount.Id,
            StageName = 'Closed Won',
            CloseDate = Date.today(),
            Amount = 25000
        );
        insert wonOpportunity;

        Task testTask = new Task(
            Subject = 'Analytics Test Task',
            Status = 'Not Started',
            Priority = 'Normal',
            ActivityDate = Date.today().addDays(5)
        );
        insert testTask;

        Test.startTest();

        BizSphereAnalyticsService.AnalyticsSummary results =
            BizSphereAnalyticsService.getAnalyticsSummary();

        Test.stopTest();

        System.assertNotEquals(
            null,
            results,
            'Analytics summary should not be null.'
        );

        System.assert(
            results.totalContacts >= 1,
            'Contact count should include the test contact.'
        );

        System.assert(
            results.wonOpportunities >= 1,
            'Won opportunity count should include the test opportunity.'
        );

        System.assertEquals(
            25000,
            results.totalWonRevenue,
            'Won revenue should include the test opportunity amount.'
        );

        System.assert(
            results.openTasks >= 1,
            'Open task count should include the test task.'
        );

        System.assertNotEquals(
            null,
            results.activeCampaigns,
            'Active campaign count should be returned.'
        );
    }
}