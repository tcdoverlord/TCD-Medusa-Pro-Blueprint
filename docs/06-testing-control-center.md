# 06 — Test gates and Control Center (phase 8)

Run gates in order. Use synthetic data, timestamped sanitized evidence, exact commit, environment and version matrix. A test is PASS only after its expected result is observed. Use FAIL, BLOCKED, NOT RUN, or PASS. Never include secrets, real customer IDs, tokens or raw logs in this public repository.

| Gate | Required acceptance evidence |
|---|---|
| G01 | Clean clone, lockfile, version matrix, isolated development credentials, baseline build |
| G02 | Postgres query, Redis authenticated ping, bucket put/get/delete, search health, persisted data after restart |
| G03 | One migration run, local admin login, publishable key, test product and stock, API health |
| G04 | Separate server and worker same commit; worker processes a test event once; retry/restart evidence |
| G05 | Storefront product/cart flow; image upload, proxy fetch, private path rejection, persistence |
| G06 | Meilisearch query, update, unpublish/delete, reindex, access filters and outage behavior |
| G07 | Sandbox payment, OAuth, mail, shipping, analytics; sitemap/canonical local checks |
| G08 | Full lifecycle and recovery tests; Control Center checks match actual services |
| G09 | Railway staging matches commit/config contract; tests, rollback and restore rehearsal |
| G10 | Approved production cutover, external integrations verified, monitoring and smoke tests |

## Full purchase lifecycle

Create a synthetic product with a known SKU, price, inventory and image. Publish to one test channel. Find it through search; choose a variant; add/remove/update cart; supply test address; obtain rates; finish Stripe test checkout; verify order, payment and inventory consistency; receive exactly one confirmation; create test fulfillment and label; receive tracking; test refund/cancellation and accounting state; verify analytics event without PII. Verify that a second customer cannot see the order. Repeat with payment failure, out-of-stock, invalid address, provider outage and concurrent retries. Compare database-backed application state using supported API/admin views. Never conduct live payments or label purchases as part of local tests.

## Control Center integration

Inspect actual TCD Medusa Control Center version and capabilities before mapping controls. Proposed contract: one configurable project root and Compose project name; service list using stable aliases in docs/01; start/stop/status per runtime service, read-only health checks, sanitized bounded logs, cancellation and backup/restore entry points with explicit safeguards. External providers show configuration/test status, not Docker start/stop. Record which controls are implemented versus planned.

- Test that start/stop affects only this local project, not every running Docker container.
- Test broken port, unavailable Docker daemon, missing env variable, database not ready, wrong API origin, worker not consuming, bucket failure and search outage. Diagnostics should identify the component and show non-secret evidence.
- Verify cancellation does not interrupt migrations/backups in a way that corrupts state. Destructive repair actions require approval and target validation; no automatic deletion of volumes.
- Use Fast Sign & Unsign only for scripts you own if local policy requires it; local self-signed trust does not equal public publisher trust. Signing a script is not evidence that its behavior is safe.

## Evidence template

See `templates/test-result.md`. Add a sanitized summary or link to private evidence in STATUS. Failure triage: isolate failing layer, reproduce, inspect version-specific docs, make one reversible fix, rerun failed test plus regressions, then commit. Do not mark a gate complete because the container is merely online.
