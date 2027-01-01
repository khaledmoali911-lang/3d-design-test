param([string]$dir)
$p = Join-Path $dir 'space.ini'
if (-not (Test-Path $p)) { Write-Host "no space.ini at $p"; return }
$e = [System.Text.Encoding]::GetEncoding(28591)
$lines = [System.IO.File]::ReadAllText($p, $e) -split "`r`n"
$cat = Join-Path $dir 'Catalogs\474711936'
$out = @()
$sec = ''
$changed = 0
foreach ($ln in $lines) {
  if ($ln -match '^\[(.+)\]$') { $sec = $matches[1] }
  if ($sec -eq 'Catalogs') {
    if ($ln -match '^(?i)Dir=') { $out += ('Dir=' + $cat); $changed++; continue }
    if ($ln -match '^(?i)LocalDir=') { $out += ('LocalDir=' + $cat); $changed++; continue }
  }
  if ($ln -match '^(?i)CatalogsDir=') { $out += ('CatalogsDir=' + $cat); $changed++; continue }
  $out += $ln
}
if ($changed -gt 0) { [System.IO.File]::WriteAllText($p, ($out -join "`r`n"), $e) }
Write-Host "catalogs path set to $cat ($changed keys)"
