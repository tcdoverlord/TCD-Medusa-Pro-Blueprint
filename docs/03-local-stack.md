# 03 — Local infrastructure, backend, and worker (phases 2–4)

This is an implementation sequence, not a prevalidated Compose file. Create the real Compose configuration in the application repository only after G01. See `templates/compose-contract.md` for the service contract.

## A. Isolate the environment

- Use a unique Compose project name, e.g. `fuzzygloves-pro-local`. Create local `.env` files from reviewed examples; keep them ignored. Generate independent JWT/cookie secrets and DB credentials, not reused production values.
- Inspect all connection strings and provider modes locally. Require a local-only database name and target hostname before migration, seed, reset or import. Never use a Railway tunnel for routine development.
- Choose version-compatible PostgreSQL, Redis, local S3-compatible storage (e.g. approved MinIO build or another compatible engine), and Meilisearch. Check licensing and exact pinned image versions. Persist named volumes, create private buckets, set explicit local credentials, and use loopback-only published ports where needed.
- Add readiness checks and dependency conditions. Redis/Postgres ready does not imply that migrations or storage initialization are complete.

## B. Start the foundation

From the real directory containing the reviewed Compose file:

```powershell
# These service names are the proposed contract; adapt if actual names differ.
docker compose -p fuzzygloves-pro-local config --quiet
if ($LASTEXITCODE -ne 0) { throw 'Invalid Compose config' }
docker compose -p fuzzygloves-pro-local up -d postgres redis object-storage meilisearch
if ($LASTEXITCODE -ne 0) { throw 'Infrastructure start failed' }
docker compose -p fuzzygloves-pro-local ps
```

Check PostgreSQL with `pg_isready` and a local test query; Redis with authenticated PING using the configured secret safely; S3 with put/get/delete of a synthetic object; Meilisearch with `/health` and authenticated index operations. Never print secrets or full resolved Compose config into public logs. Record volume persistence across a non-destructive restart.

## C. Build and configure Medusa

- Configure `projectConfig.databaseUrl`, Redis and worker mode according to the exact self-hosted Medusa version; use local service DNS inside containers. Configure Redis-backed caching, event bus, workflow engine and locking where supported/required, not only a `REDIS_URL` variable. Review module package names and any migrations by version.
- Set exact STORE_CORS, ADMIN_CORS and AUTH_CORS origins; no wildcard credentials. Set distinct JWT and cookie secrets; handle local HTTP cookies according to version, with secure HTTPS cookies in production.
- Build the backend using the lockfile and the actual package build command. The official `medusa build` convention creates `.medusa/server`; inspect the generated package, dependencies and startup command. Do not assume the source dev entrypoint is the production entrypoint.
- Run migrations once from the correct application runtime directory. For a version supporting them, representative commands are `npx medusa db:migrate` and `npx medusa user -e <local-admin-email> -p <local-password>`; verify CLI help and package scripts first, use the installed CLI (avoid downloading unexpected versions), and do not save passwords in shell history. Create only synthetic test records. Seed via the project's verified script, never against production. Configure regions, currencies, sales channels, stock locations, inventory, shipping profiles, taxes, publishable keys and test product variants.
- Start in shared mode first to isolate application errors if needed; final acceptance requires separate server/worker modes.
- Server and worker use the same image/commit, config contract, DB and Redis. Set server/worker mode using the env variable actually mapped in `medusa-config` (e.g. `MEDUSA_WORKER_MODE`); disable Admin in worker as supported. Do not route public traffic to worker. Do not run migrations in both entrypoints.

```powershell
docker compose -p fuzzygloves-pro-local up -d medusa-backend medusa-worker
docker compose -p fuzzygloves-pro-local ps
Invoke-WebRequest -UseBasicParsing 'http://localhost:9000/health'
```

Verify the health endpoint exists for the selected build; confirm Admin login at the configured route (often `/app`). Check logs locally, trigger a deterministic test event/job, demonstrate worker consumes it once, retry does not duplicate business effects, and check restart recovery. A running worker container alone is not a pass.

**G02:** Data services healthy and persistence tested. **G03:** Migration/seed and API/Admin pass. **G04:** Separate worker and Redis infrastructure verified. Record evidence in STATUS.
