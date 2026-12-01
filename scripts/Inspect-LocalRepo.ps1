param([Parameter(Mandatory=$true)][string]$RepoPath)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $RepoPath).Path
if (!(Test-Path -LiteralPath (Join-Path $root '.git'))) { throw 'Expected a Git checkout.' }
Write-Host 'READ ONLY: no environment values, no service changes.' -ForegroundColor Cyan
$sha = git -C $root rev-parse HEAD
if ($LASTEXITCODE -ne 0) { throw 'Git commit lookup failed.' }
Write-Host "Commit: $sha"
$files = @(git -C $root ls-files)
if ($LASTEXITCODE -ne 0) { throw 'Git inventory failed.' }
$files | Where-Object { $_ -match '(^|/)(package\.json|(?:package-lock|npm-shrinkwrap)\.json|yarn\.lock|pnpm-lock\.yaml|\.nvmrc|medusa[-.]config\.[^/]+|Dockerfile[^/]*|(?:docker-)?compose[^/]*\.ya?ml|railway\.(json|toml))$' } | ForEach-Object { Write-Host $_ }
foreach ($file in ($files | Where-Object { $_ -match '(^|/)package\.json$' })) {
    $path = Join-Path $root $file
    if (!(Test-Path -LiteralPath $path -PathType Leaf)) { continue }
    try {
        $manifest = Get-Content -LiteralPath $path -Raw | ConvertFrom-Json
        Write-Host "`nManifest: $file" -ForegroundColor Cyan
        if ($manifest.engines) { Write-Host "Node engine: $($manifest.engines.node)" }
        if ($manifest.packageManager) { Write-Host "Package manager: $($manifest.packageManager)" }
        foreach ($section in @('dependencies','devDependencies')) {
            if ($manifest.$section) {
                $manifest.$section.PSObject.Properties | Where-Object { $_.Name -match '^(@medusajs/|next$|react$|meilisearch$|stripe$|resend$|shippo$)' } | ForEach-Object {
                    # Omit arbitrary Git URLs or spec strings that may carry credentials.
                    $spec = [string]$_.Value
                    if ($spec -notmatch '^[0-9v~^<>=.*xX| +\-a-zA-Z]+$') { $spec = '[non-semver spec omitted]' }
                    Write-Host "$($_.Name): $spec"
                }
            }
        }
        if ($manifest.scripts) { Write-Host ('Script names: ' + (($manifest.scripts.PSObject.Properties.Name) -join ', ')) }
    } catch { Write-Warning "Could not read manifest: $file" }
}
Write-Host "`nReview locally before sharing. Record exact resolved versions from lockfiles separately." -ForegroundColor Green
