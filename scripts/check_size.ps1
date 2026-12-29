param(
    [string]$Binary = "bloodpdf.exe",
    [double]$MaxMB = 2.0
)

if (-not (Test-Path $Binary)) {
    Write-Error "Binary not found: $Binary"
    exit 1
}

$bytes = (Get-Item $Binary).Length
$mb = [math]::Round($bytes / 1MB, 3)
Write-Output ("Size: {0} MB ({1:N0} bytes) [budget: {2} MB]" -f $mb, $bytes, $MaxMB)
if ($mb -gt $MaxMB) {
    Write-Error ("FAIL: {0} exceeds {1} MB budget" -f $Binary, $MaxMB)
    exit 1
}
Write-Output "OK: within binary size budget"
