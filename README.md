# Software & SaaS Asset Registry (Microsoft 365)

This repository now includes both **documentation** and **deployable code assets** for a Version 1 Software & SaaS Asset Registry implemented in Microsoft 365.

## What is included

### Code assets

- `scripts/deploy-software-registry.ps1` — creates SharePoint lists/libraries and fields from schema using PnP PowerShell
- `scripts/import-applications-csv.ps1` — imports application rows from CSV into the Applications list
- `schemas/sharepoint-lists.json` — machine-readable schema used by deployment script
- `src/validate_assets.py` — local validator for schema and CSV template integrity

### Documentation assets

- `docs/version-1-spec.md` — Full product specification (source-of-truth)
- `docs/sharepoint-information-architecture.md` — SharePoint lists, columns, and field types
- `docs/power-automate-flows.md` — Renewal and request workflow flow designs
- `templates/applications-import-template.csv` — Application CSV import starter file

## Quick start

1. Install dependencies:
   - PowerShell 7+
   - `PnP.PowerShell` module
2. Deploy SharePoint structures:
   - `pwsh ./scripts/deploy-software-registry.ps1 -SiteUrl "https://<tenant>.sharepoint.com/sites/SoftwareRegister"`
3. Import starter data:
   - `pwsh ./scripts/import-applications-csv.ps1 -SiteUrl "https://<tenant>.sharepoint.com/sites/SoftwareRegister" -CsvPath ./templates/applications-import-template.csv`
4. Validate local assets:
   - `python3 ./src/validate_assets.py`

## Deployment scope

This blueprint is designed for **single-tenant deployment per client** and intentionally excludes software discovery agents, deep dependency mapping, credential storage, and advanced procurement chains.

## Security guardrails

- Entra ID authentication only
- Role-based access through Microsoft 365 security groups
- No API keys/passwords stored
- No full payment card numbers stored
