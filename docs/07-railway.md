# 07 — Railway staging to production (phases 9–10)

## A. Prepare staging

Do not deploy the two pending production screenshot changes yet. Confirm current Railway project/service settings privately. Create a separate staging environment with no live volumes, buckets, Redis or payment credentials; inspect any duplicated variables before deployment. Use the same pinned application commit and compatible data-service versions as local. Keep staging access limited and non-indexable.

| Railway resource | Source / configuration | Ingress |
|---|---|---|
| PostgreSQL | Managed/template image, compatible pinned version; volume and backup plan | Private |
| Redis | Compatible image; credentials and persistence policy | Private |
| Object storage | Separate private Railway S3 bucket or approved equivalent | Authenticated API only |
| Meilisearch | Pinned image, master secret, persistent index volume | Private |
| Medusa Backend | Actual application root/Dockerfile, server mode | HTTPS API and authenticated admin |
| Medusa Worker | Same image/commit, worker mode, Admin disabled | No public ingress |
| Media Proxy | Reviewed proxy implementation/image, scoped bucket credential | HTTPS catalog media |
| FuzzyGloves.com | Actual Next.js root and build/start scripts | HTTPS storefront |
| Stripe / Google / Resend / Shippo / Analytics / Search Console | Configure in application and provider dashboards | External APIs; no placeholder services required |

## B. Wire configuration

- Use Railway variable references for private DB/Redis endpoints and bucket credentials, checking exact resource variable names in the UI. Map to the names actually read by `medusa-config`, providers and storefront. Avoid printing resolved secret values. Internal DNS is for service-to-service traffic only; browser-facing API and images use public HTTPS URLs.
- Backend and worker share DB, Redis, JWT/cookie secrets and relevant provider config within the same environment. Never share them across environments. Bind HTTP services to `0.0.0.0` and the assigned `PORT`; verify platform healthcheck and app route. A worker should use a job heartbeat/log test rather than a fake HTTP healthcheck unless it deliberately implements one.
- Set per-service source/root and build/start commands. For monorepos inspect how shared dependencies and lockfiles are copied. Build both backend and worker from the same artifact if possible. Set one migration runner (e.g. backend pre-deploy command) and prevent parallel schema changes. Confirm worker and previous server remain compatible during rolling migration or schedule maintenance. Do not automatically seed production.
- Staging public origins and OAuth/webhook callbacks are separate from production. Secure cookies, exact CORS, TLS, auth and rate limits. Confirm private services have no public TCP proxy.

## C. Deploy in dependency order

1. Data services and bucket; verify readiness and test credentials.
2. Migration runner/backend; confirm migration exit status, health and Admin authentication.
3. Worker; verify actual job execution and Redis-backed infrastructure.
4. Media proxy and search index initialization; verify access limits and image/search functionality.
5. Storefront; verify API connectivity, browser URLs, cart and checkout.
6. Configure sandbox provider webhooks, OAuth, mail and shipping; run G01–G08 tests on staging where applicable. Rehearse backup restore and rollback. Record commit, service settings and budget/resource measurements.

## D. Production change window

- Obtain explicit approval, choose exact tested commit and define rollback criteria. Record previous deployment IDs, health baseline, database/schema version and restorable DB/bucket backups. Test restoration in an isolated environment. Assess compatibility before migrations; reverting code alone cannot reverse schema/data changes safely.
- Deploy reviewed changes incrementally in the same dependency order. Use actual live domains only after confirmation (currently storefront fuzzygloves.com and API api.fuzzygloves.com were shown). Verify DNS/TLS, trusted origins, publishable key, provider callbacks and no secret leaks. Never replace live data with fixtures. Use maintenance window when schema compatibility requires it.
- Test permitted smoke checks: storefront/API, product display, media, search, admin, worker, non-destructive order checks. Enable live provider settings only after approval; verify payment webhook signatures and operational alerts. Submit sitemap in Search Console and verify analytics consent behavior.
- Monitor errors, worker queue age, payment reconciliation, database capacity, memory, response latency and provider spending. Halt rollout on predefined failures. Rollback compatible app deployments; for incompatible migrations use a reviewed forward fix or tested restore plan with explicit approval and consideration of orders since backup.

**G09:** Staging acceptance and recovery rehearsal. **G10:** Owner-approved production changes verified. This documentation does not authorize actual Railway mutations.
