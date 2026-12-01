# 02 — GitHub to local workspace (phase 1)

## A. Preflight on Windows

Open regular PowerShell. Docker Desktop must be running with Linux containers. Check versions and capture them in `templates/version-matrix.md`.

```powershell
git --version
gh --version
node --version
npm --version
docker version
docker compose version
gh auth status
```

Use the Node LTS line supported by the pinned Medusa release and storefront. Current documentation may target newer versions than the existing store. Check `engines`, `.nvmrc`, `packageManager`, CI files and lockfiles. Do not upgrade merely because a command fails.

## B. Identify the existing implementation

```powershell
$existing = 'D:\GitHub\FuzzyGloves.com'
if (!(Test-Path -LiteralPath $existing)) { throw 'Locate the existing store checkout first.' }
git -C $existing status --short
git -C $existing remote -v
git -C $existing rev-parse HEAD
```

Inspect output locally; remote URLs can contain embedded credentials, so redact before sharing. If there are uncommitted edits, preserve them and determine whether they need a reviewed commit. Do not reset, delete or overwrite the checkout.

Make a clean development checkout from the confirmed remote and recorded branch/commit. A fresh clone will not carry uncommitted local edits. Use the actual repository URL, not a guessed URL:

```powershell
$remote = Read-Host 'Confirmed GitHub clone URL (no embedded token)'
$work = 'D:\GitHub\FuzzyGloves-Pro-Local'
if (Test-Path -LiteralPath $work) { throw 'Destination already exists.' }
git clone $remote $work
if ($LASTEXITCODE -ne 0) { throw 'Clone failed.' }
Set-Location $work
git switch -c dev/pro-local-stack
if ($LASTEXITCODE -ne 0) { throw 'Branch creation failed.' }
```

If the current repo is not the correct deployable application, inspect [official Medusa source](https://github.com/medusajs/medusa) separately, at the chosen release tag. Use the version-matched official starter only if a new app is actually necessary; cloning the framework monorepo alone does not generate a configured store. Preserve existing product customizations.

## C. Inventory

From the blueprint folder run:

```powershell
powershell -NoProfile -File .\scripts\Inspect-LocalRepo.ps1 -RepoPath 'D:\GitHub\FuzzyGloves-Pro-Local'
```

Read the manifests and existing `medusa-config` locally. Identify backend/storefront roots, build scripts, package manager, existing providers, migrations, Dockerfiles, CI, tests, environment template variable names and Railway source settings. Do not paste .env values. Record commit SHA, runtime, exact dependencies, image versions/digests and topology. Confirm whether the code is a monorepo, two separate repositories, or one backend plus standalone storefront. Use the lockfile's install command: `npm ci`, or the pinned Yarn/pnpm frozen-lockfile equivalent. Do not mix lockfile ecosystems.

**Gate G01:** Clean isolated clone, exact commit recorded, compatible tools, source roots identified, version matrix filled, no production credentials present. Only then write runnable configuration. First perform a minimal dependency/build baseline using the project's actual package scripts, recording failures without changing versions automatically.
