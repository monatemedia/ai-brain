<#
  Nightly backup of an AI Brain vault into a cloud folder (OneDrive, Google Drive,
  Dropbox, iCloud Drive), for Windows.

  Set the two paths below first. Then, from Git Bash or PowerShell:
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File <path>\backup-vault.ps1 -Install
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File <path>\backup-vault.ps1
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File <path>\backup-vault.ps1 -TestRestore

  backup-vault.ps1                Back up now.
  backup-vault.ps1 -Install       Run it every night at 22:15 (Windows Task Scheduler), as the task
                                  "AI Brain vault backup (<vault folder name>)".
  For a second vault, use a second copy of this script with its own two paths.
  backup-vault.ps1 -TestRestore   Restore the newest backup into a throwaway folder,
                                  count its notes, then remove it.

  What it writes, inside $BackupFolder:
    daily\vault-<yyyy-MM-dd>.bundle (or .zip)   the last 14 nights
    monthly\vault-<yyyy-MM>.bundle (or .zip)    the first backup of each month, 12 months
    backup-log.txt                              one line per run
  With Git:    a Git bundle, one file holding the whole history. Restore with:
                 git clone vault-<date>.bundle my-vault
               Only committed work is in a bundle; the log says if anything is uncommitted.
  Without Git: a zip of the vault folder.
#>
param(
    [switch]$Install,
    [switch]$TestRestore
)

# ---- Set these two paths ----------------------------------------------------
$VaultPath    = Join-Path $env:USERPROFILE 'ai-brain-vault'
$BackupFolder = Join-Path $env:USERPROFILE 'OneDrive\ai-brain-backups'
# -----------------------------------------------------------------------------

$ErrorActionPreference = 'Stop'
$Daily = Join-Path $BackupFolder 'daily'
$Monthly = Join-Path $BackupFolder 'monthly'
$LogFile = Join-Path $BackupFolder 'backup-log.txt'
$KeepDaily = 14
$KeepMonthly = 12
# One scheduled task per vault, so backing up a second vault never replaces the first one's task.
$TaskName = "AI Brain vault backup ($(Split-Path $VaultPath -Leaf))"

$Git = (Get-Command git.exe -ErrorAction SilentlyContinue).Source
$UseGit = $Git -and (Test-Path (Join-Path $VaultPath '.git'))
$Ext = if ($UseGit) { 'bundle' } else { 'zip' }

function Write-Log([string]$Message) {
    $line = '{0}  {1}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm'), $Message
    Add-Content -Path $LogFile -Value $line
    Write-Output $line
}

if ($Install) {
    $script = $MyInvocation.MyCommand.Path
    $action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$script`""
    $trigger = New-ScheduledTaskTrigger -Daily -At 22:15
    # If the computer was off or asleep at 22:15, run as soon as it can.
    $settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -DontStopIfGoingOnBatteries -AllowStartIfOnBatteries -ExecutionTimeLimit (New-TimeSpan -Minutes 15)
    Register-ScheduledTask -TaskName $TaskName -Action $action -Trigger $trigger -Settings $settings -Description "Backs up the AI Brain vault ($VaultPath) to $BackupFolder." -Force | Out-Null
    Write-Output "Scheduled: '$TaskName' every night at 22:15 (or as soon as the computer is on after that)."
    return
}

New-Item -ItemType Directory -Force -Path $Daily, $Monthly | Out-Null

if ($TestRestore) {
    $latest = Get-ChildItem $Daily -Filter "vault-*.$Ext" | Sort-Object Name -Descending | Select-Object -First 1
    if (-not $latest) { Write-Log 'TEST - no backup to test'; exit 1 }
    $check = Join-Path $env:TEMP "vault-restore-check-$(Get-Date -Format 'yyyyMMddHHmmss')"
    if ($UseGit) {
        & $Git clone --quiet $latest.FullName $check
        $ok = ($LASTEXITCODE -eq 0)
    } else {
        Expand-Archive -Path $latest.FullName -DestinationPath $check
        $ok = $true
    }
    $notes = if ($ok) { (Get-ChildItem $check -Recurse -Filter '*.md' | Where-Object { $_.FullName -notmatch '\\\.git\\' }).Count } else { 0 }
    if (Test-Path $check) { Remove-Item $check -Recurse -Force }
    $status = if ($ok -and $notes -gt 0) { 'OK' } else { 'FAILED' }
    Write-Log "TEST $($latest.Name): $status, $notes notes"
    if ($status -ne 'OK') { exit 1 }
    return
}

if (-not (Test-Path $VaultPath)) { Write-Log "FAILED - no vault at $VaultPath"; exit 1 }

$today = Get-Date -Format 'yyyy-MM-dd'
$month = Get-Date -Format 'yyyy-MM'
$file = Join-Path $Daily "vault-$today.$Ext"

if ($UseGit) {
    & $Git -C $VaultPath bundle create --quiet $file --all
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path $file)) { Write-Log 'FAILED - git bundle create'; exit 1 }
    $dirty = @(& $Git -C $VaultPath status --porcelain | Where-Object { $_ }).Count
    $note = if ($dirty -gt 0) { ", $dirty changed files NOT committed, so not in this backup" } else { '' }
} else {
    Compress-Archive -Path (Join-Path $VaultPath '*') -DestinationPath $file -Force
    $note = ''
}

$bytes = (Get-Item $file).Length
$size = if ($bytes -lt 1MB) { '{0:N0} KB' -f [math]::Ceiling($bytes / 1KB) } else { '{0:N1} MB' -f ($bytes / 1MB) }
Write-Log "OK vault-$today.$Ext ($size$note)"

# The first backup of each month is kept for a year.
$monthlyFile = Join-Path $Monthly "vault-$month.$Ext"
if (-not (Test-Path $monthlyFile)) { Copy-Item $file $monthlyFile }

# Keep the newest backups only.
Get-ChildItem $Daily -Filter "vault-*.$Ext" | Sort-Object Name -Descending | Select-Object -Skip $KeepDaily | Remove-Item
Get-ChildItem $Monthly -Filter "vault-*.$Ext" | Sort-Object Name -Descending | Select-Object -Skip $KeepMonthly | Remove-Item
