# TCD Medusa Professional Commerce Blueprint

**Talented Creative Design | Reference v1.0.0 | 2026-11-30**

> Build the complete professional FuzzyGloves architecture locally from GitHub, prove it works, then deploy the same tested design to Railway. This is the canonical engineering reference, not the storefront source repository or a ready-to-run commerce stack.

## Start here

- [Architecture and 14-component inventory](docs/01-architecture.md)
- [Clone, inventory, and version lock](docs/02-github-to-local.md)
- [Local infrastructure and backend build](docs/03-local-stack.md)
- [Storefront, media and search](docs/04-storefront-media-search.md)
- [Six external integrations](docs/05-integrations.md)
- [Acceptance tests and Control Center](docs/06-testing-control-center.md)
- [Railway staging to production](docs/07-railway.md)
- [Operations, backup, recovery and security](docs/08-operations.md)
- [Progress tracker](STATUS.md) · [Decision log](DECISIONS.md) · [Official references](docs/09-sources.md)

## Architecture at a glance

```mermaid
flowchart TD
  C[Customer] --> S[Next.js storefront]
  A[Admin] --> B[Medusa backend / Admin]
  S --> B
  S --> P[Media proxy]
  B --> DB[(PostgreSQL)]
  W[Medusa worker] --> DB
  B --> R[(Redis)]
  W --> R
  B --> O[(Private S3 object storage)]
  P --> O
  W --> M[(Meilisearch)]
  B --> M
  B --> ST[Stripe]
  B --> G[Google OAuth]
  W --> RE[Resend]
  B --> SH[Shippo]
  S --> GA[Analytics]
  S -. sitemap / verification .-> SC[Search Console]
```

Logical connections are the desired design, not a claim that each connection exists today. A worker can be a background process rather than an HTTP server; external integrations are not standalone Railway containers by default.

## Non-negotiable rules

1. Preserve all 14 target components. Do not silently replace or remove Meilisearch, Shippo or any other named component. Document compatibility decisions first.
2. Existing FuzzyGloves source is the first candidate; inspect the actual repository before scaffolding or modifying. Official Medusa source is a reference, not necessarily the deployable store project.
3. No development operation may use the live database, production Redis, bucket, payment keys, customer records, or mail recipients.
4. Pin package, runtime and image versions; commit lockfiles. No unreviewed `latest` images, dependency upgrades, or production deploys.
5. Prove each stage with reproducible tests and update the tracker with evidence before advancing. No claims of production readiness based solely on a successful build or a green service icon.

## Repository roles

| Repository | Purpose |
|---|---|
| `tcdoverlord/TCD-Medusa-Pro-Blueprint` (proposed) | This public architecture, runbooks and progress reference |
| FuzzyGloves.com (existing; exact remote to confirm) | Actual commerce application, storefront, deployments |
| `medusajs/medusa` | Upstream framework source and version reference |
| TCD-Medusa-Control-Center | Windows management and diagnostics for the local environment |
| TCD-Fast-Sign-Unsign | Optional Windows script signing and local trust; not a deployment prerequisite |

## First working session

Run `scripts/Inspect-LocalRepo.ps1` against the existing checkout; follow phase 1 in the clone guide. The script inventories file paths and dependency metadata only and does not start services, install software, print environment values, or change the application. Review its output locally before sharing. Record the exact verified versions and repository commit in the baseline template. No real services have been tested by this reference package.

## Maintaining this reference

Read [AGENTS.md](AGENTS.md) before work. Update `STATUS.md`, `DECISIONS.md`, and `templates/version-matrix.md` as facts change. Provide the repository URL in future chats or ask the assistant to read it; a public repository is a durable reference, not a guarantee that any future chat automatically retrieves it. Keep business secrets and raw logs out of this public repository.
