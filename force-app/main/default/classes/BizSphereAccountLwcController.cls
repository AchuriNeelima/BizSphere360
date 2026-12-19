
public with sharing class BizSphereAccountLwcController {

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {

        List<Account> accounts = [
            SELECT Id, Name, Type, Industry, Phone, Website
            FROM Account
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];

        return accounts;
    }
}
