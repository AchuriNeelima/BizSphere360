@IsTest
private class BizSphereAccountServiceTest {

    @IsTest
    static void testGetAllAccounts() {

        List<Account> testAccounts = new List<Account>{

            new Account(
                Name = 'BizSphere Test Account One',
                Industry = 'Technology',
                Phone = '9876543210',
                Website = 'https://example.com',
                AnnualRevenue = 500000,
                Type = 'Customer',
                BillingCity = 'Hyderabad',
                BillingCountry = 'India'
            ),

            new Account(
                Name = 'BizSphere Test Account Two',
                Industry = 'Banking',
                Phone = '9876543211',
                Website = 'https://example.org',
                AnnualRevenue = 750000,
                Type = 'Prospect',
                BillingCity = 'Bangalore',
                BillingCountry = 'India'
            )
        };

        insert testAccounts;

        Test.startTest();

        List<Account> results =
            BizSphereAccountService.getAllAccounts();

        Test.stopTest();

        System.assert(
            results.size() >= 2,
            'The service should return the inserted test accounts.'
        );

        Set<String> accountNames = new Set<String>();

        for (Account item : results) {
            accountNames.add(item.Name);
        }

        System.assert(
            accountNames.contains('BizSphere Test Account One'),
            'First test account should be returned.'
        );

        System.assert(
            accountNames.contains('BizSphere Test Account Two'),
            'Second test account should be returned.'
        );
    }
}