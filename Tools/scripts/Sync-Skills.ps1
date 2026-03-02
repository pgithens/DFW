<#
.SYNOPSIS
    Sync-Skills.ps1 - Copies global and project-local skill files into .cursor/skills/

.DESCRIPTION
    Syncs skill files from DFW Tools/skills/ (global) and project/skills/ (project-local)
    into the project's .cursor/skills/ directory for Cursor-native consumption.

    Per Operating Manual Section 15.2:
    - Global skills: Tools/skills/ -> <project>/.cursor/skills/
    - Project skills: <project>/skills/ -> <project>/.cursor/skills/
    - Conflict: When same filename exists in both, project-local wins (more specific overrides general).

    All resolved paths MUST be within -TargetDirectory. Hard stop if not.

.PARAMETER ProjectRoot
    Root directory of the project (e.g. C:\Users\...\DFWP).

.PARAMETER ToolsRoot
    Root of the DFW Tools directory (e.g. C:\Users\...\DFW\Tools).

.PARAMETER TargetDirectory
    Security boundary. ProjectRoot and all write paths must be children of this directory.

.PARAMETER DryRun
    Preview what would be copied. Exit 0, no file writes.

.EXAMPLE
    .\Sync-Skills.ps1 -ProjectRoot "C:\Users\pgith\Documents\GenAI\DFWP" -ToolsRoot "C:\Users\pgith\Documents\GenAI\DFW\Tools" -TargetDirectory "C:\Users\pgith\Documents\GenAI"

.EXAMPLE
    .\Sync-Skills.ps1 -ProjectRoot "C:\...\DFWP" -ToolsRoot "C:\...\DFW\Tools" -TargetDirectory "C:\...\GenAI" -DryRun

.NOTES
    Conforms to DevFlywheel methodology. Section 15.2.
    Version: 1.0.0
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectRoot,
    [Parameter(Mandatory = $true)]
    [string]$ToolsRoot,
    [Parameter(Mandatory = $true)]
    [string]$TargetDirectory,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'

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
$DestPath = $null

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

$DestPath = Join-Path $ProjectRootResolved ".cursor\skills"
# DestPath is under ProjectRoot; ProjectRoot validated above. No need to Resolve-Path DestPath (may not exist yet).

# =============================================================================
#      RESOLVE SOURCE PATHS
# =============================================================================
$GlobalSkillsPath = Join-Path $ToolsRoot "skills"
$ProjectSkillsPath = Join-Path $ProjectRootResolved "skills"

Write-Header "SYNC SKILLS" "Major"
Write-Host ""
Write-Status "Project Root" $ProjectRootResolved
Write-Status "Tools Root" $ToolsRoot
Write-Status "Destination" $DestPath
Write-Status "Mode" $(if ($DryRun) { "DRY RUN (no writes)" } else { "LIVE" }) $(if ($DryRun) { "Yellow" } else { "Green" })
Write-Host ""

# =============================================================================
#      COLLECT FILES (project-local wins on conflict)
# =============================================================================
$FilesToCopy = @{}  # filename -> source path (last wins = project overwrites global)

$GlobalMissing = $false
if (-not (Test-Path $GlobalSkillsPath -PathType Container)) {
    Write-Host "  Warning: Global skills directory not found: $GlobalSkillsPath" -ForegroundColor Yellow
    $GlobalMissing = $true
} else {
    $globalFiles = Get-ChildItem -Path $GlobalSkillsPath -Filter "*.md" -File -ErrorAction SilentlyContinue
    foreach ($f in $globalFiles) {
        $FilesToCopy[$f.Name] = $f.FullName
    }
}

$ProjectMissing = $false
if (-not (Test-Path $ProjectSkillsPath -PathType Container)) {
    Write-Host "  Warning: Project skills directory not found: $ProjectSkillsPath" -ForegroundColor Yellow
    $ProjectMissing = $true
} else {
    $projectFiles = Get-ChildItem -Path $ProjectSkillsPath -Filter "*.md" -File -ErrorAction SilentlyContinue
    foreach ($f in $projectFiles) {
        $FilesToCopy[$f.Name] = $f.FullName
    }
}

if ($FilesToCopy.Count -eq 0) {
    Write-Host "  No .md files to copy from either source." -ForegroundColor Gray
    Write-Host ""
    exit 0
}

# =============================================================================
#      COPY (or dry-run)
# =============================================================================
Write-Header "Files to sync" "Minor"
foreach ($name in ($FilesToCopy.Keys | Sort-Object)) {
    $src = $FilesToCopy[$name]
    $sourceLabel = if ($src.StartsWith($GlobalSkillsPath, [StringComparison]::OrdinalIgnoreCase)) { "global" } else { "project" }
    Write-Host "  $name" -ForegroundColor White -NoNewline
    Write-Host " ($sourceLabel)" -ForegroundColor DarkGray
}

if ($DryRun) {
    Write-Host ""
    Write-Host "  [DRY RUN] Would copy $($FilesToCopy.Count) file(s). No changes made." -ForegroundColor Yellow
    Write-Host ""
    exit 0
}

# Ensure destination exists
if (-not (Test-Path $DestPath -PathType Container)) {
    try {
        New-Item -ItemType Directory -Path $DestPath -Force | Out-Null
    } catch {
        Write-Error "Cannot create destination directory: $DestPath. $($_.Exception.Message)"
        exit 1
    }
}

$Copied = 0
$CopyErrors = 0
foreach ($name in $FilesToCopy.Keys) {
    $src = $FilesToCopy[$name]
    $dest = Join-Path $DestPath $name
    try {
        Copy-Item -Path $src -Destination $dest -Force -ErrorAction Stop
        $Copied++
    } catch {
        Write-Host "  ERROR copying $name : $($_.Exception.Message)" -ForegroundColor Red
        $CopyErrors++
    }
}

Write-Header "SUMMARY" "Major"
Write-Status "Files copied" $Copied $(if ($Copied -gt 0) { "Green" } else { "White" })
if ($CopyErrors -gt 0) {
    Write-Status "Copy errors" $CopyErrors "Red"
    exit 1
}
if ($GlobalMissing) { Write-Status "Global source" "Missing (warned)" "Yellow" }
if ($ProjectMissing) { Write-Status "Project source" "Missing (warned)" "Yellow" }
Write-Host ""
Write-Host ("=" * 60) -ForegroundColor Blue
Write-Host "  Sync-Skills completed at $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor DarkGray
Write-Host ("=" * 60) -ForegroundColor Blue
Write-Host ""
