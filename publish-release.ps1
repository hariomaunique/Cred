param(
    [Parameter(Mandatory = $true)]
    [string]$Version,
    [string]$Notes = "Release $Version of Cred: My Credential Manager",
    [string]$ExePath = "..\release\Cred.exe"
)

$ErrorActionPreference = "Stop"

if (-not $Version.StartsWith("v")) {
    $Version = "v$Version"
}

$resolvedExe = Resolve-Path $ExePath
$hash = (Get-FileHash $resolvedExe -Algorithm SHA256).Hash
"$hash  Cred.exe" | Set-Content -Path ".\SHA256SUMS.txt" -Encoding UTF8
Write-Host "Updated SHA256SUMS.txt: $hash"

git add SHA256SUMS.txt README.md CHANGELOG.md
git commit -m "Prepare $Version" 2>$null | Out-Null
git push origin main

git tag -a $Version -m $Notes
git push origin $Version

if (Get-Command gh -ErrorAction SilentlyContinue) {
    gh release create $Version $resolvedExe ".\SHA256SUMS.txt" --title "Cred $Version" --notes "$Notes`n`n**SHA-256 (`Cred.exe`):** ``$hash``"
    Write-Host "GitHub Release $Version published!"
} else {
    Write-Host "Tag $Version pushed! Now upload $resolvedExe on GitHub -> Releases -> Draft a new release."
}
