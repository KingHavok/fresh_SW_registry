param(
    [Parameter(Mandatory = $true)]
    [string]$SiteUrl,
    [Parameter(Mandatory = $false)]
    [string]$CsvPath = "./templates/applications-import-template.csv"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not (Get-Module -ListAvailable -Name PnP.PowerShell)) {
    throw "PnP.PowerShell module is required. Install with: Install-Module PnP.PowerShell -Scope CurrentUser"
}

Connect-PnPOnline -Url $SiteUrl -Interactive

$rows = Import-Csv -Path $CsvPath
foreach ($row in $rows) {
    if ([string]::IsNullOrWhiteSpace($row.ApplicationName)) {
        Write-Warning "Skipping row without ApplicationName"
        continue
    }

    $values = @{
        Title                 = $row.ApplicationName
        ApplicationName       = $row.ApplicationName
        Status                = $row.Status
        Criticality           = $row.Criticality
        BillingFrequency      = $row.BillingFrequency
        CostPerBillingPeriod  = $row.CostPerPeriod
        RenewalDate           = $row.RenewalDate
        AutoRenew             = $row.AutoRenew
        NoticePeriodDays      = $row.NoticePeriodDays
        PaymentReference      = "Imported: $($row.PaymentMethod)"
        Source                = "Imported"
        Notes                 = $row.Notes
    }

    Add-PnPListItem -List "Applications" -Values $values | Out-Null
    Write-Host "Imported application: $($row.ApplicationName)"
}

Write-Host "CSV import complete."
