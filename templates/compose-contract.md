# Compose contract — not runnable configuration

Use actual paths and images after G01; do not rename existing services without recording the mapping.

| Proposed service name | Depends on | Host port (suggested) | Persistence |
|---|---|---|---|
| postgres | none | none, loopback only if needed | named data volume |
| redis | none | none, loopback only if needed | named volume if configured |
| object-storage | none | loopback 9001 if needed, avoid Medusa port conflict | named data volume |
| meilisearch | none | none, loopback only if needed | named index volume |
| medusa-backend | postgres, redis, object-storage | 127.0.0.1:9000 | stateless |
| medusa-worker | postgres, redis, object-storage, meilisearch | none | stateless; durable queues |
| media-proxy | object-storage | 127.0.0.1:8081 | optional cache |
| storefront | backend, media-proxy | 127.0.0.1:8000 | stateless |

Actual S3 API and console internal ports depend on selected image. Separate one-shot bucket initialization and migration tasks may be added. Use health checks, pinned images, local secret values, distinct volumes and isolated project name; build backend and worker from same image. Don't pass secret values as build args; use appropriate secure build/runtime mechanisms.

## Variable contract (logical, not drop-in)

`DATABASE_URL`, `REDIS_URL`, `JWT_SECRET`, `COOKIE_SECRET`, `STORE_CORS`, `ADMIN_CORS`, `AUTH_CORS`, `PORT`, worker-mode variable (verify mapping); storefront API base and publishable key; S3 endpoint/bucket/region/access key/secret; media URL and catalog prefix; Meilisearch URL/master/index/query credentials; Stripe test key/webhook/public key; Google client ID/secret/callback; Resend key/from/allowlist; Shippo test token; analytics property/debug flag; canonical storefront URL. Exact provider variable names and required options come from the pinned implementation. Public browser variables may only contain intentionally public values. Never share actual values here.
