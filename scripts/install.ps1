[CmdletBinding()]
param(
  [string]$HomeDir = $HOME,
  [string[]]$Name,
  [switch]$Uninstall,
  [switch]$DryRun
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$items = Get-ChildItem -LiteralPath (Join-Path $repo 'skills') -Directory
foreach ($n in $Name) {
  if ($n -notin $items.Name) { throw "Unknown skill: $n" }
}
$conflicts = 0
foreach ($item in $items) {
  $n = $item.Name
  if ($Name -and $n -notin $Name) { continue }
  if ($n -notmatch '^[a-z0-9][a-z0-9-]*$' -or $item.LinkType -or !(Test-Path -LiteralPath (Join-Path $item.FullName 'SKILL.md') -PathType Leaf)) { throw "Invalid skill: $n" }
  $folder = if ($n -eq 'code-simplification') { '.agents\skills' } else { '.codex\skills' }
  $parent = [IO.Path]::GetFullPath((Join-Path $HomeDir $folder))
  $dest = Join-Path $parent $n
  $existing = if (Test-Path -LiteralPath $parent) { Get-ChildItem -LiteralPath $parent -Force | Where-Object Name -eq $n }
  if ($existing) {
    if ($existing.LinkType -ne 'Junction' -or [string]$existing.Target -ne $item.FullName) {
      Write-Warning "Conflict, unchanged: $dest"
      $conflicts++
      continue
    }
    if ($Uninstall) {
      Write-Output "Unlink $dest"
      if (!$DryRun) { [IO.Directory]::Delete($dest, $false) }
    } else { Write-Output "OK $dest" }
  } elseif (!$Uninstall) {
    Write-Output "Link $dest -> $($item.FullName)"
    if (!$DryRun) {
      [IO.Directory]::CreateDirectory($parent) | Out-Null
      New-Item -ItemType Junction -Path $dest -Target $item.FullName -ErrorAction Stop | Out-Null
    }
  }
}
if ($conflicts) { throw "$conflicts conflict(s) skipped. Other entries processed." }

