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
            ORDER BY StartDate DESC
        ];

        SObjectAccessDecision decision =
            Security.stripInaccessible(
                AccessType.READABLE,
                contracts
            );

        return (List<Contract>) decision.getRecords();
    }
}