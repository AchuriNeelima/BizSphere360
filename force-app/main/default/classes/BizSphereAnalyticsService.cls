
public with sharing class BizSphereAnalyticsService {

    public class AnalyticsSummary {

        @AuraEnabled
        public Integer totalContacts { get; set; }

        @AuraEnabled
        public Integer wonOpportunities { get; set; }

        @AuraEnabled
        public Decimal totalWonRevenue { get; set; }

        @AuraEnabled
        public Integer openTasks { get; set; }

        @AuraEnabled
        public Integer activeCampaigns { get; set; }
    }

    @AuraEnabled(cacheable=true)
    public static AnalyticsSummary getAnalyticsSummary() {

        AnalyticsSummary summary = new AnalyticsSummary();

        summary.totalContacts = [
            SELECT COUNT()
            FROM Contact
            WITH USER_MODE
        ];

        summary.wonOpportunities = [
            SELECT COUNT()
            FROM Opportunity
            WHERE IsWon = true
            WITH USER_MODE
        ];

        AggregateResult[] revenueResults = [
            SELECT SUM(Amount) totalRevenue
            FROM Opportunity
            WHERE IsWon = true
            WITH USER_MODE
        ];

        summary.totalWonRevenue =
            (Decimal) revenueResults[0].get('totalRevenue');

        if (summary.totalWonRevenue == null) {
            summary.totalWonRevenue = 0;
        }

        summary.openTasks = [
            SELECT COUNT()
            FROM Task
            WHERE IsClosed = false
            WITH USER_MODE
        ];

        summary.activeCampaigns = [
            SELECT COUNT()
            FROM Campaign
            WHERE IsActive = true
            WITH USER_MODE
        ];

        return summary;
    }
}
