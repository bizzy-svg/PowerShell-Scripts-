# Script: Get-Top10LargestFiles.ps1
# Lists the 10 largest files in C:\Users (recursively)

$targetPath = "C:\Users"

Write-Host "Scanning $targetPath for largest files (this may take a while)..." -ForegroundColor Cyan

Get-ChildItem -Path $targetPath -Recurse -File -ErrorAction SilentlyContinue |
    Sort-Object Length -Descending |
    Select-Object -First 10 |
    Format-Table @{Name="Size(MB)";Expression={[math]::Round($_.Length/1MB,2)}},
                  FullName,
                  LastWriteTime -AutoSize
                  