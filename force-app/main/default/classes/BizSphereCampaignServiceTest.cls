@IsTest(SeeAllData=true)
private class BizSphereCampaignServiceTest {

    @IsTest
    static void testGetActiveCampaigns() {

        Test.startTest();

        List<Campaign> results =
            BizSphereCampaignService.getActiveCampaigns();

        Test.stopTest();

        System.assertNotEquals(
            null,
            results,
            'Campaign results should not be null.'
        );

        for (Campaign campaignRecord : results) {
            System.assertEquals(
                true,
                campaignRecord.IsActive,
                'Only active campaigns should be returned.'
            );
        }
    }
}