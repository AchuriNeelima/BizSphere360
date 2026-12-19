
public with sharing class BizSphereCampaignMemberService {

    @AuraEnabled(cacheable=true)
    public static List<CampaignMember> getCampaignMembers(Id campaignId) {

        List<CampaignMember> members = [
            SELECT Id, CampaignId, LeadId, ContactId,
                   Status, FirstName, LastName, Email
            FROM CampaignMember
            WHERE CampaignId = :campaignId
            WITH USER_MODE
            ORDER BY LastName ASC
        ];

        return members;
    }
}
