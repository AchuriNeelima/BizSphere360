
public with sharing class BizSphereOrderService {

    @AuraEnabled(cacheable=true)
    public static List<Order> getAllOrders() {

        List<Order> orders = [
            SELECT Id,
                   OrderNumber,
                   AccountId,
                   Account.Name,
                   Status,
                   EffectiveDate,
                   ContractId,
                   Contract.ContractNumber,
                   TotalAmount,
                   Description
            FROM Order
            WITH USER_MODE
            ORDER BY EffectiveDate DESC
        ];

        return orders;
    }
}
