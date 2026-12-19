
public with sharing class BizSphereAccountService {

    @AuraEnabled(cacheable=true)
    public static List<Account> getAllAccounts() {

        List<Account> accounts = [
            SELECT Id,
                   Name,
                   Industry,
                   Phone,
                   Website,
                   AnnualRevenue,
                   Type,
                   BillingCity,
                   BillingCountry
            FROM Account
            WITH USER_MODE
            ORDER BY Name ASC
        ];

        return accounts;
    }
}
