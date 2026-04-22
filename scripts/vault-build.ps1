<#
.SYNOPSIS
    Deploys the McAIos vault skeleton to a target Obsidian vault directory.

.DESCRIPTION
    Creates the full McAIos folder structure inside a target Obsidian vault,
    copies templates to the vault's _templates folder, and logs the build event
    to the McAIos event log.

.PARAMETER VaultPath
    Full path to the target Obsidian vault directory. Will be created if it does not exist.

.PARAMETER SkeletonPath
    Path to the vault-skeleton directory in this repo. Defaults to the sibling
    vault-skeleton/ directory relative to this script.

.PARAMETER TemplatesPath
    Path to the templates directory in this repo. Defaults to the sibling
    templates/ directory relative to this script.

.PARAMETER EventLogPath
    Path to the event-log directory in this repo. Defaults to the sibling
    event-log/ directory relative to this script.

.PARAMETER Force
    Overwrite existing folders without prompting.

.EXAMPLE
    .\vault-build.ps1 -VaultPath "C:\Users\AlexanderMcMath\Obsidian\McAIos"
#>

[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory = $true)]
    [string]$VaultPath,

    [Parameter(Mandatory = $false)]
    [string]$SkeletonPath = (Join-Path $PSScriptRoot "..\vault-skeleton"),

    [Parameter(Mandatory = $false)]
    [string]$TemplatesPath = (Join-Path $PSScriptRoot "..\templates"),

    [Parameter(Mandatory = $false)]
    [string]$EventLogPath = (Join-Path $PSScriptRoot "..\event-log"),

    [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ── Helpers ──────────────────────────────────────────────────────────────────

function Write-Step {
    param([string]$Message)
    Write-Host "  $Message" -ForegroundColor Cyan
}

function Write-Done {
    param([string]$Message)
    Write-Host "  [ok] $Message" -ForegroundColor Green
}

function New-EventLogEntry {
    param(
        [string]$EventType,
        [string]$ObjectClass,
        [string]$ObjectId,
        [string]$Note = ""
    )
    $ts = (Get-Date).ToString("yyyy-MM-ddTHH:mm:sszzz")
    $date = (Get-Date).ToString("yyyyMMdd")
    $logFile = Join-Path $EventLogPath "event-log.jsonl"

    # Read last sequence number
    $seq = 1
    if (Test-Path $logFile) {
        $lastLine = (Get-Content $logFile -Tail 1)
        if ($lastLine -match '"id":"EVT-\d{8}-(\d{4})"') {
            $seq = [int]$Matches[1] + 1
        }
    }
    $id = "EVT-$date-{0:D4}" -f $seq

    $entry = [ordered]@{
        id             = $id
        ts             = $ts
        event          = $EventType
        actor          = "script"
        object_class   = $ObjectClass
        object_id      = $ObjectId
        project        = $null
        from_stage     = $null
        to_stage       = $null
        ai_model       = $null
        ai_prompt_tokens = $null
        ai_completion_tokens = $null
        note           = $Note
    }

    $json = $entry | ConvertTo-Json -Compress
    Add-Content -Path $logFile -Value $json -Encoding UTF8
}

# ── Main ─────────────────────────────────────────────────────────────────────

Write-Host ""
Write-Host "McAIos Vault Builder" -ForegroundColor Yellow
Write-Host "Target: $VaultPath" -ForegroundColor Yellow
Write-Host ""

# 1. Resolve paths
$SkeletonPath  = Resolve-Path $SkeletonPath
$TemplatesPath = Resolve-Path $TemplatesPath
$EventLogPath  = Resolve-Path $EventLogPath

# 2. Create vault root
if (-not (Test-Path $VaultPath)) {
    Write-Step "Creating vault directory: $VaultPath"
    New-Item -ItemType Directory -Path $VaultPath -Force | Out-Null
    Write-Done "Vault directory created."
} else {
    Write-Step "Vault directory already exists. Merging structure."
}

# 3. Replicate skeleton tree (directories only, skip .gitkeep)
Write-Step "Deploying folder skeleton..."
$skeletonItems = Get-ChildItem -Path $SkeletonPath -Recurse -Directory
foreach ($dir in $skeletonItems) {
    $relative = $dir.FullName.Substring($SkeletonPath.Path.Length).TrimStart('\', '/')
    $target   = Join-Path $VaultPath $relative
    if (-not (Test-Path $target)) {
        New-Item -ItemType Directory -Path $target -Force | Out-Null
    }
}
Write-Done "Folder skeleton deployed."

# 4. Copy templates to vault/_templates
Write-Step "Copying templates to vault/_templates..."
$vaultTemplateDir = Join-Path $VaultPath "_templates"
if (-not (Test-Path $vaultTemplateDir)) {
    New-Item -ItemType Directory -Path $vaultTemplateDir -Force | Out-Null
}
$templateFiles = Get-ChildItem -Path $TemplatesPath -Filter "*.md"
foreach ($tpl in $templateFiles) {
    $dest = Join-Path $vaultTemplateDir $tpl.Name
    if (-not (Test-Path $dest) -or $Force) {
        Copy-Item -Path $tpl.FullName -Destination $dest -Force:$Force
    }
}
Write-Done "$($templateFiles.Count) template(s) copied."

# 5. Log the build event
Write-Step "Writing event log entry..."
New-EventLogEntry -EventType "vault.build" -ObjectClass "vault" `
    -ObjectId "mcaios-deploy" -Note "vault-build.ps1 deployed to: $VaultPath"
Write-Done "Event logged."

Write-Host ""
Write-Host "Vault build complete." -ForegroundColor Green
Write-Host "Open $VaultPath in Obsidian to begin." -ForegroundColor Green
Write-Host ""
