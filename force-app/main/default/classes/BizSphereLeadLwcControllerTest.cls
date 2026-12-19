
@IsTest
private class BizSphereLeadLwcControllerTest {

    @IsTest
    static void testGetLeads() {

        Lead testLead = new Lead(
            FirstName = 'Test',
            LastName = 'BizSphere',
            Company = 'Test Company',
            Email = 'test@example.com',
            Phone = '9876543210',
            Status = 'Open - Not Contacted'
        );
        insert testLead;

        Test.startTest();
        List<Lead> results =
            BizSphereLeadLwcController.getLeads();
        Test.stopTest();

        System.assertNotEquals(null, results);
        System.assertEquals(1, results.size());
        System.assertEquals(testLead.Id, results[0].Id);
        System.assertEquals('Test BizSphere', results[0].Name);
        System.assertEquals('Test Company', results[0].Company);
        System.assertEquals('test@example.com', results[0].Email);
        System.assertEquals('9876543210', results[0].Phone);
        System.assertEquals(
            'Open - Not Contacted',
            results[0].Status
        );
    }
}

