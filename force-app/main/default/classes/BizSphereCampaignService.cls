
public with sharing class BizSphereCampaignService {

    @AuraEnabled(cacheable=true)
    public static List<Campaign> getActiveCampaigns() {

        List<Campaign> campaigns = [
            SELECT Id, Name, Type, Status, StartDate, EndDate, IsActive
            FROM Campaign
            WHERE IsActive = true
            WITH USER_MODE
            ORDER BY StartDate DESC
        ];

        return campaigns;
    }
}
