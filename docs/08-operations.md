# 08 — Operations, backup, security and recovery

## Before every change

Record commit, environment, service names and version lock. Check clean Git status and expected target. Keep logs bounded and redact connection URLs, keys, customer data, webhook payloads and authorization headers. Never commit real `.env` files, database exports, private keys or raw backups.

## Backups and restore

- PostgreSQL: use compatible `pg_dump`/`pg_restore` or managed backups. Define schedule, encryption, retention, off-site access and recovery objectives with owner. Avoid exposing credentials in command history; use secure client configuration. Restore to a new isolated database and validate product, inventory, order and payment relationships plus migration version. Do not overwrite production as a test.
- Objects: back up private catalog assets and associated key mapping, preserve metadata; validate a sample of restored images through the proxy. Versioning/retention depends on provider support.
- Redis: document which keys/queues require persistence and how to recover in-flight jobs safely; avoid blind flush. Reconcile external side effects to prevent duplicate payments/labels/emails.
- Meilisearch: treat as derived, export settings if needed and rehearse rebuilding from authoritative catalog. Test visibility filters and index task completion before switching traffic.
- Git/config: backup exact commit, lockfiles, secret variable *names* and provider setup procedures. Store actual credentials only in approved secure storage. Test recovery on a separate environment.

## Common failures

| Symptom | First checks |
|---|---|
| DB connection refused | Docker status, correct environment, internal DNS, port, readiness, credentials without logging values |
| Migration failure | Pinned version, schema history, permissions, duplicate migration runner; do not reset DB |
| Admin missing or fails | Built admin assets, server mode, configured route, exact CORS and cookie settings |
| Storefront empty | Publishable key, sales channel, region, product status, API URL and currency |
| Worker idle | Worker mode, shared Redis/DB, provider registration, queue/heartbeat, event trigger |
| Images broken | S3 endpoint, object key, proxy auth/read scope, browser URL, image host allowlist |
| Search stale | Async task status, worker event mapping, index permissions, channel filter, reindex |
| Payment mismatch | Test/live mode, webhook signature/route, event idempotency, order reconciliation |
| OAuth redirect error | Exact registered origin/callback, cookies, consent/test user, state validation |
| Email or shipping fails | Sandbox credentials, sender domain/parcel details, rate limits, retry/idempotency |
| Railway unhealthy | PORT/bind, build root/start script, health route, dependency readiness, migration logs |

## Safe stop and monitoring

`docker compose -p fuzzygloves-pro-local stop` is a proposed non-destructive local stop after confirming the target project and allowing jobs to finish. Never run `down -v`, `docker system prune --volumes`, production flush or destructive SQL as a generic fix. Track availability, latency, 5xx rate, worker backlog, retries, database disk/connections, storage usage, search index freshness and provider failures/spend. Choose alert thresholds from measured staging baseline, not invented production numbers. Document escalation and recovery ownership.
