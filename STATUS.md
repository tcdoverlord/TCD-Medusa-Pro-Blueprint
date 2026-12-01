# Project status — initial reference

Last updated: 2026-11-30. This is a planning baseline, not a live health report. Current implementation commit: **unknown**. Next action: G01, inspect existing GitHub checkout and pin versions. Do not start a new commerce application until the existing source is understood.

| Gate | Status | Evidence / next action |
|---|---|---|
| G01 Clone and version lock | NOT RUN | Inspect actual checkout; fill version matrix |
| G02 Local data services | NOT RUN | Compose service contract and local isolation |
| G03 Backend / Admin | NOT RUN | Local migrations and test catalog |
| G04 Worker | NOT RUN | Split mode and test event |
| G05 Storefront / media | NOT RUN | Local browse/cart and storage/proxy |
| G06 Meilisearch | NOT RUN | Version-compatible adapter decision |
| G07 External integrations | NOT RUN | Sandbox integration tests |
| G08 Full lifecycle / Control Center | NOT RUN | Complete synthetic order and recovery |
| G09 Railway staging | NOT RUN | Deploy tested commit to isolated staging |
| G10 Production | NOT RUN | Owner-approved cutover only |

## Component tracking

| Component | Local | Staging | Production verification |
|---|---|---|---|
| C01 Storefront | NOT RUN | NOT RUN | NOT VERIFIED |
| C02 Backend | NOT RUN | NOT RUN | NOT VERIFIED |
| C03 PostgreSQL | NOT RUN | NOT RUN | NOT VERIFIED |
| C04 Redis | NOT RUN | NOT RUN | NOT VERIFIED |
| C05 Worker | NOT RUN | NOT RUN | NOT VERIFIED |
| C06 Object Storage | NOT RUN | NOT RUN | NOT VERIFIED |
| C07 Media Proxy | NOT RUN | NOT RUN | NOT VERIFIED |
| C08 Meilisearch | NOT RUN | NOT RUN | NOT VERIFIED |
| C09 Stripe | NOT RUN | NOT RUN | NOT VERIFIED |
| C10 Google OAuth | NOT RUN | NOT RUN | NOT VERIFIED |
| C11 Resend | NOT RUN | NOT RUN | NOT VERIFIED |
| C12 Shippo | NOT RUN | NOT RUN | NOT VERIFIED |
| C13 Analytics | NOT RUN | NOT RUN | NOT VERIFIED |
| C14 Search Console | NOT RUN | NOT RUN | NOT VERIFIED |

Historical Railway screenshot states are recorded separately in docs/01. Do not confuse them with this acceptance tracker.

## Handoff after every session

- Date / exact application commit:
- Gate worked on:
- Tests and sanitized evidence:
- Blockers / decisions:
- Next command or test:
- Owner approval required:
