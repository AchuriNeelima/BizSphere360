
public with sharing class BizSphereContractService {

    @AuraEnabled(cacheable=true)
    public static List<Contract> getAllContracts() {

        List<Contract> contracts = [
            SELECT Id,
                   ContractNumber,
                   AccountId,
                   Account.Name,
                   Status,
                   StartDate,
                   ContractTerm,
                   EndDate,
                   OwnerId,
                   Owner.Name,
                   Description
            FROM Contract
            WITH USER_MODE
            ORDER BY StartDate DESC
        ];

        return contracts;
    }
}
