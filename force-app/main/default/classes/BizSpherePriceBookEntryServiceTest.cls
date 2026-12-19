@IsTest
private class BizSpherePriceBookEntryServiceTest {

    @IsTest
    static void testGetActivePriceBookEntriesWithNullId() {

        Test.startTest();

        List<PricebookEntry> results =
            BizSpherePriceBookEntryService.getActivePriceBookEntries(null);

        Test.stopTest();

        System.assertEquals(
            0,
            results.size(),
            'No price book entries should be returned for a null Price Book ID.'
        );
    }
}