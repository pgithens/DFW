<#
.SYNOPSIS
    Validate-Structure.ps1 - Validates project directory structure against DFW Section 3

.DESCRIPTION
    Read-only validation of a project's directory structure against the DFW standard
    defined in Operating Manual Section 3. Outputs PASS / WARN / FAIL per entry
    and a summary scorecard.

    FAIL = required directory/file missing.
    WARN = expected but not critical.
    PASS = present.

    All paths must be within -TargetDirectory. Hard stop if not.

.PARAMETER ProjectRoot
    Root directory of the project to validate.

.PARAMETER TargetDirectory
    Security boundary. ProjectRoot must be a child of this directory.

.EXAMPLE
    .\Validate-Structure.ps1 -ProjectRoot "C:\Users\pgith\Documents\GenAI\DFWP" -TargetDirectory "C:\Users\pgith\Documents\GenAI"

.NOTES
    Conforms to DevFlywheel methodology. Section 3.
    Version: 1.0.0
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectRoot,
    [Parameter(Mandatory = $true)]
    [string]$TargetDirectory
)

$ErrorActionPreference = 'Stop'

# =============================================================================
#      SECTION 3 STANDARD (Operating Manual)

# Severity: "required" = FAIL if missing, "expected" = WARN if missing.
# Note: Section 3 says "MUST" for all nine directories. This script uses a two-tier
# split (core workflow = FAIL, contextual = WARN) as an implementation choice for
# early-stage projects. See Operating Manual Section 3 for the full rationale.
$DirChecks = @(
    @{ Name = ".dfw";     Severity = "required" }
    @{ Name = "docs";     Severity = "required" }
    @{ Name = "plans";    Severity = "required" }
    @{ Name = "prompts";  Severity = "required" }
    @{ Name = "context";  Severity = "required" }
    @{ Name = "research"; Severity = "expected" }
    @{ Name = "scripts";  Severity = "expected" }
    @{ Name = "skills";   Severity = "expected" }
    @{ Name = "tests";    Severity = "expected" }
)

$RequiredFiles = @("CLAUDE.md", "README.md")

# =============================================================================
#      HELPER FUNCTIONS
# =============================================================================
function Write-Header {
    param([string]$Text, [string]$Style = "Major")
    $Width = 60
    $Line = if ($Style -eq "Major") { "=" * $Width } else { "-" * $Width }
    $Color = if ($Style -eq "Major") { "Blue" } else { "Green" }
    Write-Host ""
    Write-Host $Line -ForegroundColor $Color
    Write-Host "     $Text" -ForegroundColor $Color
    Write-Host $Line -ForegroundColor $Color
}

function Write-Status {
    param([string]$Label, [string]$Value, [string]$ValueColor = "White")
    Write-Host "  $Label`: " -ForegroundColor Gray -NoNewline
    Write-Host $Value -ForegroundColor $ValueColor
}

function Test-PathIsChildOf {
    param([string]$ChildPath, [string]$ParentPath)
    try {
        $child = (Resolve-Path $ChildPath -ErrorAction Stop).Path.TrimEnd('\')
        $parent = (Resolve-Path $ParentPath -ErrorAction Stop).Path.TrimEnd('\')
        return $child.StartsWith($parent + '\', [StringComparison]::OrdinalIgnoreCase)
    } catch {
        return $false
    }
}

# =============================================================================
#      VALIDATION
# =============================================================================
$ProjectRootResolved = $null
$TargetDirResolved = $null

try {
    $ProjectRootResolved = (Resolve-Path $ProjectRoot -ErrorAction Stop).Path
} catch {
    Write-Error "ProjectRoot does not exist or is invalid: $ProjectRoot"
    exit 1
}

try {
    $TargetDirResolved = (Resolve-Path $TargetDirectory -ErrorAction Stop).Path
} catch {
    Write-Error "TargetDirectory does not exist or is invalid: $TargetDirectory"
    exit 1
}

if (-not (Test-PathIsChildOf -ChildPath $ProjectRootResolved -ParentPath $TargetDirResolved)) {
    Write-Error "ProjectRoot '$ProjectRootResolved' is not within TargetDirectory '$TargetDirResolved'. Refusing to proceed."
    exit 1
}

# =============================================================================
#      CHECK STRUCTURE
# =============================================================================
$Results = @()
$FailCount = 0
$WarnCount = 0
$PassCount = 0

Write-Header "VALIDATE STRUCTURE" "Major"
Write-Host ""
Write-Status "Project Root" $ProjectRootResolved
Write-Status "Standard" "Operating Manual Section 3"
Write-Host ""

Write-Header "Directories" "Minor"
foreach ($check in $DirChecks) {
    $dir = $check.Name
    $path = Join-Path $ProjectRootResolved $dir
    $exists = Test-Path $path -PathType Container
    $severity = $check.Severity
    $status = if ($exists) { "PASS" } else { if ($severity -eq "required") { "FAIL" } else { "WARN" } }
    $color = switch ($status) {
        "PASS" { "Green" }
        "WARN" { "Yellow" }
        "FAIL" { "Red" }
        default { "White" }
    }
    Write-Host "  [$status] " -ForegroundColor $color -NoNewline
    Write-Host "$dir/" -ForegroundColor White
    $Results += @{ Entry = "$dir/"; Status = $status }
    if ($status -eq "PASS") { $PassCount++ }
    elseif ($status -eq "WARN") { $WarnCount++ }
    else { $FailCount++ }
}

Write-Header "Root Files" "Minor"
foreach ($file in $RequiredFiles) {
    $path = Join-Path $ProjectRootResolved $file
    $exists = Test-Path $path -PathType Leaf
    $status = if ($exists) { "PASS" } else { "FAIL" }
    $color = if ($status -eq "PASS") { "Green" } else { "Red" }
    Write-Host "  [$status] " -ForegroundColor $color -NoNewline
    Write-Host $file -ForegroundColor White
    $Results += @{ Entry = $file; Status = $status }
    if ($status -eq "PASS") { $PassCount++ }
    else { $FailCount++ }
}

# =============================================================================
#      SUMMARY
# =============================================================================
Write-Header "SCORECARD" "Major"
Write-Status "PASS" $PassCount "Green"
Write-Status "WARN" $WarnCount "Yellow"
Write-Status "FAIL" $FailCount $(if ($FailCount -gt 0) { "Red" } else { "Green" })
Write-Host ""
Write-Host ("=" * 60) -ForegroundColor Blue
Write-Host "  Validate-Structure completed at $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor DarkGray
Write-Host ("=" * 60) -ForegroundColor Blue
Write-Host ""

if ($FailCount -gt 0) {
    exit 1
}
exit 0
