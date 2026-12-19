@IsTest
private class BizSphereCampaignMemberServiceTest {

    @IsTest
    static void testGetCampaignMembersWithNullId() {

        Test.startTest();

        List<CampaignMember> results =
            BizSphereCampaignMemberService.getCampaignMembers(null);

        Test.stopTest();

        System.assertEquals(
            0,
            results.size(),
            'No campaign members should be returned for a null Campaign Id.'
        );
    }
}