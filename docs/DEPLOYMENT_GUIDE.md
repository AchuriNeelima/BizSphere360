# BizSphere 360 – Deployment Guide

## 1. Overview

This guide explains how to deploy the BizSphere 360 Salesforce application to a Salesforce org using Salesforce CLI.

The project uses Salesforce DX source format, with the main Salesforce metadata stored in the `force-app` directory.

## 2. Prerequisites

Install and configure the following tools:

- Salesforce CLI
- Visual Studio Code
- Salesforce Extension Pack
- Node.js and npm
- Git (recommended)

Verify the installations:

```powershell
sf --version
node --version
npm --version
git --version
```

## 3. Project Configuration

The project configuration is defined in `sfdx-project.json`.

| Setting | Value |
|---|---|
| Project name | BizSphere360 |
| Source directory | force-app |
| Salesforce API version | 68.0 |
| Login URL | https://login.salesforce.com |

Important project directories:

```text
BizSphere360/
├── config/
│   └── project-scratch-def.json
├── docs/
├── force-app/
├── scripts/
├── package.json
├── sfdx-project.json
└── README.md
```

## 4. Authorize a Salesforce Org

Open PowerShell in the project root.

Authorize the target Salesforce org:

```powershell
sf org login web --alias BizSphereOrg --instance-url https://login.salesforce.com
```

Verify the authorized org:

```powershell
sf org list
```

If the org is already authorized, use its existing alias instead of authorizing it again.

## 5. Deploy to an Existing Salesforce Org

Deploy the Salesforce metadata from the `force-app` directory:

```powershell
sf project deploy start --source-dir force-app --target-org BizSphereOrg --wait 30
```

To run the Apex test suite during deployment:

```powershell
sf project deploy start --source-dir force-app --target-org BizSphereOrg --test-level RunLocalTests --wait 30
```

Review the deployment result before proceeding.

Note: Deployment may be blocked by missing dependencies, validation errors, or org-specific configuration differences.

## 6. Validate Deployment Before Applying Changes

To validate a deployment without applying the changes:

```powershell
sf project deploy validate --source-dir force-app --target-org BizSphereOrg --test-level RunLocalTests --wait 30
```

If validation succeeds, use the returned validation job ID for quick deployment:

```powershell
sf project deploy quick --job-id VALIDATION_JOB_ID --target-org BizSphereOrg --wait 30
```

Replace `VALIDATION_JOB_ID` with the actual ID returned by the validation command.

## 7. Scratch Org Deployment

The project includes a scratch-org definition:

`config/project-scratch-def.json`

It specifies a Developer Edition scratch org configuration.

Create a scratch org:

```powershell
sf org create scratch --definition-file config/project-scratch-def.json --alias BizSphereScratch --duration-days 7 --set-default
```

Deploy the project:

```powershell
sf project deploy start --source-dir force-app --target-org BizSphereScratch --wait 30
```

Run Apex tests:

```powershell
sf apex run test --target-org BizSphereScratch --test-level RunLocalTests --wait 30
```

A scratch org is a separate development environment. It does not automatically contain the data or configuration of the existing BizSphereOrg.

## 8. Permission Set Assignment

After deployment, assign the employee permission set if it is included in the deployed metadata.

First, verify the permission set API name:

```powershell
sf org list metadata --metadata-type PermissionSet --target-org BizSphereOrg
```

Then assign it using its actual API name:

```powershell
sf org assign permset --name PERMISSION_SET_API_NAME --target-org BizSphereOrg --on-behalf-of USERNAME
```

Replace the placeholders with the verified permission set API name and target user's username.

## 9. Testing and Code Quality

### Apex tests

Run the Apex test suite:

```powershell
sf apex run test --target-org BizSphereOrg --test-level RunLocalTests --wait 30
```

The project's previously recorded test execution completed with:

- Tests run: 27
- Passed: 27
- Failed: 0
- Pass rate: 100%

This is a previously verified result, not a guarantee that every future deployment will pass.

### Lightning Web Component Jest tests

Install project dependencies if necessary:

```powershell
npm install
```

Run Jest tests:

```powershell
npm run test
```

### ESLint

```powershell
npm run lint
```

### Prettier verification

```powershell
npm run prettier:verify
```

## 10. Post-Deployment Verification

After deployment, verify the following:

1. Confirm that the deployment completed successfully.
2. Check that the BizSphere 360 Lightning application is available.
3. Verify the dashboard and its summary cards.
4. Open the Account, Lead, Opportunity, Case, Inventory, Invoice, and Payment management components.
5. Verify that the required permission set is assigned.
6. Check the deployed Apex classes and Flow metadata.
7. Run Apex tests and review the results.
8. Test important business workflows using appropriate test records.

Scheduled Flow execution and complete end-to-end behavior should be verified separately.

## 11. Troubleshooting

| Issue | Suggested action |
|---|---|
| Org authorization failure | Reauthorize the target org using Salesforce CLI. |
| Component deployment failure | Check metadata dependencies and deployment errors. |
| Apex test failure | Review the failed test class and error message. |
| Missing permission set | Verify that its metadata was deployed. |
| User cannot access records | Review object permissions, field permissions, and record sharing. |
| LWC component unavailable | Verify component deployment and Lightning App Builder configuration. |
| Flow activation issue | Review Flow metadata, dependencies, and activation status. |

## 12. Deployment Notes

- The `force-app` directory is the main source directory.
- The scratch-org configuration is intended for scratch-org creation.
- Existing Salesforce orgs and scratch orgs are separate environments.
- Existing Salesforce data is not automatically migrated by source deployment.
- Deployment does not by itself guarantee correct record sharing or business-process behavior.
- Keep credentials and access tokens out of source control.

## 13. Conclusion

The BizSphere 360 project can be deployed using Salesforce CLI and its Salesforce DX source structure.

After deployment, verify application access, permissions, Apex tests, Lightning Web Components, and Flow behavior before treating the target environment as production-ready.