# Version and source baseline — fill at G01

| Item | Exact version / SHA / path | Evidence |
|---|---|---|
| Application repository / branch / commit | TBD | git rev-parse HEAD |
| Backend root / storefront root | TBD | manifests |
| Node / package manager / lockfile | TBD | engines, packageManager, lockfile |
| Medusa framework + modules | TBD | lockfile |
| Next.js / React | TBD | lockfile |
| PostgreSQL image/digest | TBD | compatibility check |
| Redis image/digest | TBD | compatibility check |
| Object storage image/digest | TBD | S3 compatibility and licensing |
| Meilisearch image/digest / adapter | TBD | ADR-005 |
| Media proxy source/image | TBD | source review |
| Stripe / Google / Resend / Shippo SDK/provider | TBD | pinned versions |
| Docker Desktop / Compose / Git | TBD | preflight |
| Control Center version / repo | TBD | installed version and source |
| Railway source root/build/start per service | TBD | staging configuration |

No `latest` tag assumptions. Record image digest where feasible. Commit lockfile changes only after review.
