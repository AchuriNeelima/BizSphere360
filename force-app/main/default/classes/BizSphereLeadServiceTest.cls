@IsTest
private class BizSphereLeadServiceTest {

    @IsTest
    static void testGetOpenLeads() {

        List<Lead> testLeads = new List<Lead>{

            new Lead(
                FirstName = 'Neelima',
                LastName = 'Test',
                Company = 'BizSphere Technologies',
                Email = 'neelima.test@example.com',
                Status = 'Open - Not Contacted',
                LeadSource = 'Web'
            ),

            new Lead(
                FirstName = 'Priya',
                LastName = 'Test',
                Company = 'BizSphere Solutions',
                Email = 'priya.test@example.com',
                Status = 'Working - Contacted',
                LeadSource = 'Referral'
            )
        };

        insert testLeads;

        Test.startTest();

        List<Lead> results =
            BizSphereLeadService.getOpenLeads();

        Test.stopTest();

        System.assertEquals(
            2,
            results.size(),
            'Both unconverted test leads should be returned.'
        );

        for (Lead item : results) {

            System.assert(
                item.Status == 'Open - Not Contacted' ||
                item.Status == 'Working - Contacted',
                'Only the expected open test leads should be returned.'
            );
        }
    }
}