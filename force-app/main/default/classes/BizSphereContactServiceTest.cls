@IsTest
private class BizSphereContactServiceTest {

    @IsTest
    static void testGetAllContacts() {

        Account testAccount = new Account(
            Name = 'BizSphere Contact Test Account'
        );
        insert testAccount;

        List<Contact> testContacts = new List<Contact>{

            new Contact(
                FirstName = 'Neelima',
                LastName = 'Test',
                Email = 'neelima.contact@example.com',
                Phone = '9876543210',
                MobilePhone = '9876543211',
                Title = 'Software Developer',
                Department = 'IT',
                AccountId = testAccount.Id
            ),

            new Contact(
                FirstName = 'Priya',
                LastName = 'Test',
                Email = 'priya.contact@example.com',
                Phone = '9876543212',
                MobilePhone = '9876543213',
                Title = 'Business Analyst',
                Department = 'Operations',
                AccountId = testAccount.Id
            )
        };

        insert testContacts;

        Test.startTest();

        List<Contact> results =
            BizSphereContactService.getAllContacts();

        Test.stopTest();

        System.assert(
            results.size() >= 2,
            'The service should return the inserted contacts.'
        );

        Set<String> contactEmails = new Set<String>();

        for (Contact item : results) {
            contactEmails.add(item.Email);
        }

        System.assert(
            contactEmails.contains('neelima.contact@example.com'),
            'First test contact should be returned.'
        );

        System.assert(
            contactEmails.contains('priya.contact@example.com'),
            'Second test contact should be returned.'
        );
    }
}