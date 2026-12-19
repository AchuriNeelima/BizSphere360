# BizSphere 360 - Salesforce CRM Platform

BizSphere 360 is a Salesforce CRM portfolio project for managing customer relationships, sales operations, inventory, invoices, payments, and customer service workflows.

> **Project status:** Core Salesforce features are implemented. End-to-end verification is still in progress. This README distinguishes verified workflows from configured or reported features that have not yet been fully tested.

## Project Overview

BizSphere 360 combines Salesforce configuration, Apex services, Lightning Web Components (LWC), and Flow automation in a centralized CRM application. The project demonstrates Salesforce development and administration concepts across sales, billing, inventory, support, analytics, and access control.

## Key Features

### CRM management

- Account and Contact management
- Lead and Opportunity management
- Case and Service Request management
- Campaign and Campaign Member management

### Business operations

- Product and Inventory management
- Order and Contract management
- Invoice and Payment management
- Asset and Task management

### Analytics

- Central CRM dashboard
- Account, Opportunity, Lead, and Case metrics
- Invoice, payment, and inventory monitoring

These features are based on the project status and source classes in the workspace. Report and dashboard metadata is not currently included in the local source package.

## System Architecture

```text
Salesforce users
       |
       v
Lightning Experience
  |-- 8 Lightning Web Components
  |-- Apex controllers and service classes
  |      |-- SOQL and Salesforce data operations
  |      `-- USER_MODE query access where queries are used
  |-- Salesforce records and relationships
  `-- Record-triggered and scheduled Flows
       |
       v
Salesforce CRM data, tasks, and org-configured analytics
```

The local project contains 27 application Apex classes, 27 Apex test classes, eight LWC bundles, and retrieved Flow metadata. The connected org contains additional configuration that is not yet represented in this workspace; see [Local Source and Deployment Status](#local-source-and-deployment-status).

## Salesforce Data Model

The org uses standard Salesforce records and BizSphere custom objects. The following relationships are visible in the retrieved Flow metadata and org schema:

| Area | Records | Relationships used by the automation |
|---|---|---|
| Customer management | Account, Contact, Lead, Opportunity, Case | Standard Salesforce CRM records |
| Billing | `BizSphere_Invoice__c`, `BizSphere_Payment__c` | Invoice has an Account lookup; Payment has Account and Invoice lookups |
| Inventory | Product, `BizSphere_Inventory__c` | Inventory has a Product lookup |
| Order processing | Order, Order Product (`OrderItem`) | Order Items reference Products and are processed when an Order is activated |
| Customer service | Case, `BizSphere_Service_Request__c` | Service Request automation assigns work to an employee and creates Tasks |
| Follow-up work | Task | Tasks are related to the relevant CRM, invoice, payment, or inventory record |

This is a high-level view, not a complete field-by-field schema. The local `objects` folder currently contains no object metadata files, so the complete object definitions and relationships still need to be retrieved into the project before this repository can serve as the full data-model source of truth.

## Automation

The Flow metadata retrieved from `BizSphereOrg` contains 13 active BizSphere Flows, one BizSphere Flow in Draft, and one separate Salesforce default Flow in Draft. The default Salesforce Flow is not part of the BizSphere business automation.

| Flow | Purpose | Verification status |
|---|---|---|
| Payment to Invoice | Marks the related Invoice Paid and copies the Payment Date when a Payment becomes Successful | Passed with a test Payment containing the Transaction ID required by org validation |
| Failed Payment Follow-Up | Creates a high-priority Task for a failed Payment and sets a duplicate-prevention flag | Passed; one Task remained after a later Payment update |
| Case Escalation | Changes a high-priority Case to Escalated | Passed |
| Case Escalation Follow-Up | Creates a high-priority Task for an escalated Case and prevents duplicates | Passed; one Task remained after a later Case update |
| Low Stock Alert | Creates a high-priority Task when inventory is below its reorder level | Below-threshold scenario passed. At exact equality, no Task was created; this differs from the Flow description, which says “reaches or falls below.” |
| Order to Inventory | Reduces inventory when an Order is activated | Sufficient-stock scenario passed. An insufficient-stock Order left inventory unchanged but was still marked `Inventory_Updated__c=true`; review this behavior before relying on the flag as proof that all quantities were processed. |
| Invoice Overdue | Scheduled Flow that marks eligible pending invoices Overdue | Scheduled end-to-end verification pending |
| Invoice Payment Reminder Task | Scheduled Flow that creates a reminder Task for eligible pending invoices | Scheduled end-to-end verification pending |
| Lead Follow-Up | Creates a Task for eligible Hot Leads | Not yet end-to-end tested |
| Opportunity Follow-Up | Creates a Task for eligible proposal-stage Opportunities | Not yet end-to-end tested |
| Opportunity Won | Creates an order-processing Task for a Closed Won Opportunity | Not yet end-to-end tested |
| Service Request Closure | Sets the Closed Date when a Service Request is closed | Not yet end-to-end tested |
| Service Request Follow-Up | Creates a Task for a newly created Service Request | Not yet end-to-end tested |
| Invoice Payment Reminder Automation | Record-triggered reminder variant | Draft; not active and not tested. Do not activate without reviewing its overlap with the scheduled reminder Flow. |

The current Flow checks use test records in the development/test org. Scheduled invoice verification and the remaining active Flow scenarios are still outstanding.

## Apex and Lightning Web Components

### Apex

- 20 service classes for CRM and business operations
- 7 LWC-facing Apex controller classes
- 27 corresponding Apex test classes
- Application classes declare `with sharing`; SOQL uses `WITH USER_MODE` where queries are performed

### Lightning Web Components

The workspace contains eight LWC bundles:

| Component | Purpose |
|---|---|
| Dashboard | Displays business summary metrics |
| Account Manager | Manages account information |
| Lead Manager | Displays and filters leads |
| Opportunity Manager | Tracks sales opportunities |
| Case Manager | Monitors customer support cases |
| Inventory Manager | Displays inventory information |
| Invoice Manager | Tracks invoice statuses |
| Payment Manager | Displays payment information |

Project verification notes report that the Test Employee user can access all eight components. This access check is not a substitute for complete end-to-end or record-sharing verification.

## Security and Access Control

The project status reports that the org is configured with Organization-Wide Defaults, Permission Sets, public groups, and sharing configuration. The BizSphere Employee Access permission set and Apex class access were also checked for the Test Employee user.

The Apex source uses `with sharing` and `WITH USER_MODE` where applicable. These controls support record and object/field access enforcement, but do not by themselves prove that every user's access is correct.

**Security verification is incomplete.** Account record-sharing verification was stopped because no Account Sharing Rules were visible in Setup. Do not describe the project as fully security-audited or claim that all sharing scenarios have passed.

## Testing Summary

- **Apex:** 27 Apex test classes are present. The latest project status reports 27 Apex tests passed with a 100% pass rate; this is a pass rate, not a code-coverage percentage.
- **LWC access:** Project status reports that the Test Employee user can access all eight components.
- **Flows passed in the current verification:** Payment-to-Invoice, Failed Payment Follow-Up, Case Escalation, Case Escalation Follow-Up, the below-threshold Low Stock path, and the sufficient-stock Order-to-Inventory path.
- **Flow findings:** Low Stock does not create an alert at exact reorder-level equality. An Order with insufficient stock is marked inventory-updated even though inventory is not reduced.
- **Still pending:** Scheduled invoice automation, the remaining active Flows, and complete record-sharing verification.

Tests were not all rerun as part of editing this README. Treat the Apex result above as the latest reported result until a new test run is recorded.

## Local Source and Deployment Status

The local workspace currently contains:

- 27 application Apex class files and 27 Apex test class files
- 8 LWC bundles
- 15 Flow metadata files (14 BizSphere Flow files and one Salesforce default Flow file)

The following configuration is reported to exist in the Salesforce org but is not present as local metadata files in this workspace: custom object definitions, Permission Sets, Layouts, Tabs, Applications, Reports, and Dashboards. Some corresponding folders exist but are empty; the Reports and Dashboards folders are absent.

As a result, a deployment from this workspace would deploy only the metadata that is actually present locally. It would **not** recreate the complete org configuration. Retrieve and review the missing metadata before presenting this project as a complete source-driven deployment package.

## Technology Stack

- **Platform:** Salesforce
- **Backend:** Apex
- **Frontend:** Lightning Web Components
- **Languages:** Apex, JavaScript, HTML, and CSS
- **Automation:** Salesforce Flow Builder
- **Data:** Salesforce standard and custom objects, SOQL
- **Tools:** Visual Studio Code and Salesforce CLI
- **Salesforce API version:** 68.0
- **Salesforce CLI version in the project status:** 2.128.5

## Development Setup

### Prerequisites

- Salesforce Developer Edition or Sandbox org
- Salesforce CLI
- Visual Studio Code with the Salesforce Extension Pack
- Node.js and npm for LWC unit tests

### Clone the repository

```powershell
git clone <your-github-repository-url>
Set-Location .\BizSphere360
```

### Authorize a Salesforce org

```powershell
sf org login web --alias BizSphereOrg
```

Use a development or sandbox org for testing. Do not run deployment commands against a production org without reviewing the deployment plan and getting the required approval.

### Retrieve missing metadata

Retrieval changes local project files but does not deploy changes to Salesforce. Review local edits and back up the workspace before retrieving.

```powershell
sf project retrieve start `
  --metadata CustomObject `
  --metadata PermissionSet `
  --metadata Layout `
  --metadata CustomTab `
  --metadata CustomApplication `
  --metadata Report `
  --metadata Dashboard `
  --metadata Flow `
  --target-org BizSphereOrg
```

Review the retrieved files and dependencies before deployment. Some metadata may require additional types or org-specific setup.

### Preview and deploy metadata

Deployment changes the target org. Preview first, and use a development or sandbox org:

```powershell
sf project deploy preview --target-org BizSphereOrg
sf project deploy start --target-org BizSphereOrg
```

The current local source is incomplete, so these commands do not deploy the full BizSphere 360 configuration until the missing metadata is retrieved and reviewed.

### Run Salesforce Apex tests

```powershell
sf apex run test --test-level RunLocalTests --target-org BizSphereOrg --result-format human
```

### Run LWC unit tests

From the project root:

```powershell
npm install
npm run test:unit
```

### Open the org

```powershell
sf org open --target-org BizSphereOrg
```

## Project Objective

BizSphere 360 demonstrates Salesforce development skills in CRM customization, Apex, Lightning Web Components, automation, analytics, and access control. Its capabilities and verification status are documented separately so that implemented features are not confused with fully tested behavior.

## Author

**Neelima Achuri**  
Salesforce Certified Platform Developer I  
Project: BizSphere 360 - Salesforce CRM Platform
