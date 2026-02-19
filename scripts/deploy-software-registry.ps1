param(
    [Parameter(Mandatory = $true)]
    [string]$SiteUrl,
    [Parameter(Mandatory = $false)]
    [string]$SchemaPath = "./schemas/sharepoint-lists.json"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Ensure-PnPConnection {
    if (-not (Get-Module -ListAvailable -Name PnP.PowerShell)) {
        throw "PnP.PowerShell module is required. Install with: Install-Module PnP.PowerShell -Scope CurrentUser"
    }

    Connect-PnPOnline -Url $SiteUrl -Interactive
}

function Add-ListFieldFromSchema {
    param(
        [string]$ListName,
        [pscustomobject]$Field
    )

    $existing = Get-PnPField -List $ListName | Where-Object { $_.InternalName -eq $Field.name -or $_.Title -eq $Field.displayName }
    if ($existing) {
        Write-Host "Field already exists: $ListName -> $($Field.displayName)"
        return
    }

    switch ($Field.type) {
        'Text'      { Add-PnPField -List $ListName -DisplayName $Field.displayName -InternalName $Field.name -Type Text -AddToDefaultView | Out-Null }
        'Note'      { Add-PnPField -List $ListName -DisplayName $Field.displayName -InternalName $Field.name -Type Note -AddToDefaultView | Out-Null }
        'Number'    { Add-PnPField -List $ListName -DisplayName $Field.displayName -InternalName $Field.name -Type Number -AddToDefaultView | Out-Null }
        'DateTime'  { Add-PnPField -List $ListName -DisplayName $Field.displayName -InternalName $Field.name -Type DateTime -AddToDefaultView | Out-Null }
        'URL'       { Add-PnPField -List $ListName -DisplayName $Field.displayName -InternalName $Field.name -Type URL -AddToDefaultView | Out-Null }
        'User'      { Add-PnPField -List $ListName -DisplayName $Field.displayName -InternalName $Field.name -Type User -AddToDefaultView | Out-Null }
        'Choice' {
            Add-PnPField -List $ListName -DisplayName $Field.displayName -InternalName $Field.name -Type Choice -Choices $Field.choices -AddToDefaultView | Out-Null
        }
        default { throw "Unsupported field type '$($Field.type)' for field '$($Field.displayName)'" }
    }

    if ($Field.required -eq $true) {
        Set-PnPField -List $ListName -Identity $Field.name -Values @{ Required = $true } | Out-Null
    }

    Write-Host "Created field: $ListName -> $($Field.displayName)"
}

function Ensure-ListFromSchema {
    param([pscustomobject]$List)

    $existingList = Get-PnPList -Identity $List.name -ErrorAction SilentlyContinue
    if (-not $existingList) {
        if ($List.template -eq 'DocumentLibrary') {
            New-PnPList -Title $List.name -Template DocumentLibrary -OnQuickLaunch | Out-Null
        } else {
            New-PnPList -Title $List.name -Template GenericList -OnQuickLaunch | Out-Null
        }
        Write-Host "Created list/library: $($List.name)"
    } else {
        Write-Host "List/library exists: $($List.name)"
    }

    foreach ($field in $List.fields) {
        Add-ListFieldFromSchema -ListName $List.name -Field $field
    }

    if ($List.indexedColumns) {
        foreach ($column in $List.indexedColumns) {
            $field = Get-PnPField -List $List.name | Where-Object { $_.InternalName -eq $column -or $_.Title -eq $column }
            if ($field) {
                Set-PnPField -List $List.name -Identity $field.InternalName -Values @{ Indexed = $true } | Out-Null
                Write-Host "Indexed column: $($List.name) -> $column"
            }
        }
    }
}

Write-Host "Connecting to $SiteUrl..."
Ensure-PnPConnection

$schema = Get-Content -Raw -Path $SchemaPath | ConvertFrom-Json

foreach ($list in $schema.site.lists) {
    Ensure-ListFromSchema -List $list
}

Write-Host "Deployment complete."
