# BizSphere 360 - Data Model and Relationship Diagram

## Purpose and evidence

This document records the Salesforce reference fields supplied as verified metadata findings for BizSphere 360. It distinguishes direct Salesforce references from business behavior implemented by Flows. It is not a complete object schema or a substitute for inspecting the field definitions in Salesforce Setup.

Relationship optionality has not yet been verified for every field. Do not infer that a reference is required or optional from this document.

## Main business relationship diagram

The diagram includes the supplied, non-polymorphic reference fields. Each edge label is the API name of the reference field on the source object. Edges are drawn from the referenced target object to the source object to make the direction easier to read.

```mermaid
flowchart LR
    Account -->|Account__c| BizSphere_Invoice__c
    Order -->|Order__c| BizSphere_Invoice__c

    BizSphere_Invoice__c -->|BizSphere_Invoice__c| BizSphere_Payment__c
    Account -->|Account__c| BizSphere_Payment__c

    Product2 -->|Product__c| BizSphere_Inventory__c

    Account -->|Account__c| BizSphere_Service_Request__c
    Contact -->|Contact__c| BizSphere_Service_Request__c
    BizSphere_Invoice__c -->|BizSphere_Invoice__c| BizSphere_Service_Request__c
    User -->|Assigned_To__c| BizSphere_Service_Request__c

    Account -->|ParentId| Account

    Account -->|AccountId| Contact
    Contact -->|ReportsToId| Contact

    Account -->|AccountId| Opportunity
    Campaign -->|CampaignId| Opportunity
    Pricebook2 -->|Pricebook2Id| Opportunity
    Contact -->|ContactId| Opportunity

    Contact -->|ContactId| Case
    Account -->|AccountId| Case
    Asset -->|AssetId| Case
    Case -->|ParentId| Case

    Account -->|AccountId| Order
    Contract -->|ContractId| Order
    Pricebook2 -->|Pricebook2Id| Order
    Order -->|OriginalOrderId| Order
    Contact -->|CustomerAuthorizedById| Order
    Contact -->|BillToContactId| Order
    Contact -->|ShipToContactId| Order

    Contact -->|ContactId| Asset
    Account -->|AccountId| Asset
    Asset -->|ParentId| Asset
    Asset -->|RootAssetId| Asset
    Product2 -->|Product2Id| Asset
    Account -->|AssetProvidedById| Asset
    Account -->|AssetServicedById| Asset

    Account -->|AccountId| Contract
    Pricebook2 -->|Pricebook2Id| Contract
    User -->|CompanySignedId| Contract
    Contact -->|CustomerSignedId| Contract
    User -->|ActivatedById| Contract

    Campaign -->|CampaignId| CampaignMember
    Lead -->|LeadId| CampaignMember
    Contact -->|ContactId| CampaignMember
```

### Diagram legend and interpretation

- Each line represents a direct Salesforce reference field listed in the relationship reference table.
- The label names the field on the source object. For example, `BizSphere_Payment__c.BizSphere_Invoice__c` references `BizSphere_Invoice__c`.
- This flowchart encodes no relationship cardinality or optionality. Arrow direction is only a display convention; each edge label identifies the source field API name.
- Relationship optionality has not yet been verified for every field.
- Self-referencing fields are drawn as loops between the same object type.
- Polymorphic references are documented separately below and are not represented as ordinary single-target edges.
- No Order-to-Inventory edge is shown. Order-to-Inventory is Flow-based business behavior, not a verified direct reference field.
- System history, record type, and ownership references are excluded from the main diagram. `Assigned_To__c` is included because it is a verified business assignment field, not a system ownership field.

## Relationship reference table

The purposes below describe the role implied by each verified reference field. They do not assert requiredness, uniqueness, or relationship cardinality.

| Source object | Field API name | Target object | Relationship purpose |
|---|---|---|---|
| `BizSphere_Invoice__c` | `Account__c` | `Account` | Associates the invoice with an account. |
| `BizSphere_Invoice__c` | `Order__c` | `Order` | Associates the invoice with an order. |
| `BizSphere_Payment__c` | `BizSphere_Invoice__c` | `BizSphere_Invoice__c` | Associates the payment with an invoice. |
| `BizSphere_Payment__c` | `Account__c` | `Account` | Associates the payment with an account. |
| `BizSphere_Inventory__c` | `Product__c` | `Product2` | Identifies the product represented by the inventory record. |
| `BizSphere_Service_Request__c` | `Account__c` | `Account` | Associates the service request with an account. |
| `BizSphere_Service_Request__c` | `Contact__c` | `Contact` | Associates the service request with a contact. |
| `BizSphere_Service_Request__c` | `BizSphere_Invoice__c` | `BizSphere_Invoice__c` | Associates the service request with an invoice. |
| `BizSphere_Service_Request__c` | `Assigned_To__c` | `User` | Identifies the user assigned to the service request. |
| `Account` | `ParentId` | `Account` | Identifies a parent account. |
| `Contact` | `AccountId` | `Account` | Associates the contact with an account. |
| `Contact` | `ReportsToId` | `Contact` | Identifies the contact this contact reports to. |
| `Opportunity` | `AccountId` | `Account` | Associates the opportunity with an account. |
| `Opportunity` | `CampaignId` | `Campaign` | Associates the opportunity with a campaign. |
| `Opportunity` | `Pricebook2Id` | `Pricebook2` | Identifies the opportunity's price book. |
| `Opportunity` | `ContactId` | `Contact` | Associates the opportunity with a contact. |
| `Case` | `ContactId` | `Contact` | Associates the case with a contact. |
| `Case` | `AccountId` | `Account` | Associates the case with an account. |
| `Case` | `AssetId` | `Asset` | Associates the case with an asset. |
| `Case` | `ParentId` | `Case` | Identifies a parent case. |
| `Order` | `AccountId` | `Account` | Associates the order with an account. |
| `Order` | `ContractId` | `Contract` | Associates the order with a contract. |
| `Order` | `Pricebook2Id` | `Pricebook2` | Identifies the order's price book. |
| `Order` | `OriginalOrderId` | `Order` | Identifies an original order. |
| `Order` | `CustomerAuthorizedById` | `Contact` | Identifies the customer contact who authorized the order. |
| `Order` | `BillToContactId` | `Contact` | Identifies the order's billing contact. |
| `Order` | `ShipToContactId` | `Contact` | Identifies the order's shipping contact. |
| `Asset` | `ContactId` | `Contact` | Associates the asset with a contact. |
| `Asset` | `AccountId` | `Account` | Associates the asset with an account. |
| `Asset` | `ParentId` | `Asset` | Identifies a parent asset. |
| `Asset` | `RootAssetId` | `Asset` | Identifies the root asset. |
| `Asset` | `Product2Id` | `Product2` | Identifies the product represented by the asset. |
| `Asset` | `AssetProvidedById` | `Account` | Identifies the account that provided the asset. |
| `Asset` | `AssetServicedById` | `Account` | Identifies the account that services the asset. |
| `Contract` | `AccountId` | `Account` | Associates the contract with an account. |
| `Contract` | `Pricebook2Id` | `Pricebook2` | Identifies the contract's price book. |
| `Contract` | `CompanySignedId` | `User` | Identifies the user who signed on behalf of the company. |
| `Contract` | `CustomerSignedId` | `Contact` | Identifies the customer contact who signed the contract. |
| `Contract` | `ActivatedById` | `User` | Identifies the user who activated the contract. |
| `CampaignMember` | `CampaignId` | `Campaign` | Associates the campaign member with a campaign. |
| `CampaignMember` | `LeadId` | `Lead` | References a Lead from the campaign member. |
| `CampaignMember` | `ContactId` | `Contact` | References a Contact from the campaign member. |

## Polymorphic references

These references can point to more than one object type. They are not ordinary references to a single target object and are therefore kept out of the main ER diagram.

| Source object | Field API name | Possible target objects | Notes |
|---|---|---|---|
| `CampaignMember` | `LeadOrContactId` | `Account`, `Contact`, `Lead` | Polymorphic reference; the target type depends on the referenced record. |
| `CampaignMember` | `LeadOrContactOwnerId` | `Group`, `User` | Polymorphic reference to a group or user. |

## Objects and relationships outside the main business ER diagram

### Flow-based business interactions

- **Payment to Invoice:** `BizSphere_Payment__c.BizSphere_Invoice__c` is a direct reference and is shown in the diagram. Separately, an active Flow reacts to a successful payment and updates the related invoice status and payment date. The Flow behavior is not itself a relationship.
- **Order to Inventory:** An active Flow runs when an Order is activated, processes its Order Items, and uses product information to locate matching inventory. This is a business process implemented by Flow. No direct Order-to-Inventory reference field was provided or verified, so no such relationship is shown.
- **Invoice automation:** Scheduled Flows evaluate invoice records and may update invoice status or create reminder Tasks. These are automation outcomes, not additional direct relationships in this data model.

### Other platform records

`Pricebook2`, `User`, `Lead`, `Campaign`, `Product2`, `Group`, `Order`, `Contract`, `Asset`, and `Task` are standard Salesforce objects referenced by the supplied findings or Flow behavior. Only verified direct reference fields are included in the relationship table and main diagram. `Group` appears only as a possible polymorphic target in the findings supplied for `CampaignMember.LeadOrContactOwnerId`.

Task creation is part of several Flows, but Task relationships are not included in the verified relationship list for this document. System history, record type, and system ownership references are also intentionally excluded.

## Verification notes

- This document records the relationships supplied as verified metadata findings; it does not add fields inferred from labels or business behavior.
- The Salesforce reference fields listed above are distinct from Flow criteria, record lookups, and record updates.
- Relationship optionality has not yet been verified for every field.
- The local project should be kept in sync with the org's object metadata so this document can later be checked against the complete source schema.
