# 04 — Storefront, media proxy and Meilisearch (phases 5–6)

## Storefront (C01)

1. Preserve the existing storefront and its routes, branding and features. Inspect the lockfile and `.env` example. Configure backend server-side URL, browser-reachable API URL if needed, and a local Medusa publishable key associated with the right sales channel. Variable names vary by starter/version; `MEDUSA_BACKEND_URL` and `NEXT_PUBLIC_MEDUSA_PUBLISHABLE_KEY` are examples to verify. `NEXT_PUBLIC_*` values must never contain private credentials.
2. Configure Next image allowed hosts precisely and ensure browser URLs do not use inaccessible Compose DNS. Use local loopback storefront port 8000 if available; otherwise record actual port. Set backend CORS to actual origin. Build and start using the project's package scripts.
3. Verify home, category, product, variant, stock, price/currency, cart, address, shipping, checkout and order history. Verify draft products and unavailable sales-channel items are not exposed. Add checkout and error states, responsive and keyboard tests.

## Private S3 storage (C06) and Media Proxy (C07)

1. Configure the version-matched Medusa S3 file provider or a tested adapter. Review endpoint, bucket, region, path-style behavior and generated URL policy. Railway buckets are private; direct anonymous access is not the plan.
2. Create separate local and staging buckets with synthetic files. Give backend upload permissions and proxy read-only access to its catalog prefix. Use stable object keys; do not derive authorization from an arbitrary user URL.
3. Implement a dedicated proxy service or a separately deployable approved implementation, accepting known catalog object keys only. Reject path traversal, arbitrary URLs (SSRF), oversized payloads, untrusted types, and private prefixes. Limit transformations, request rates and concurrency. Add timeouts, cache headers and appropriate image content types. Never forward storage credentials to browsers. Treat private user/order files as a separate authorized flow.
4. Verify a product image upload through Admin, retrieval through the proxy, storefront rendering, replacement/invalidation, missing object 404, rejection of traversal/private files, and persistence across restart. Direct bucket access must remain private.

## Meilisearch (C08): explicit target, compatibility gate

The older official Medusa Meilisearch integration guide is marked deprecated as of v2.21.1. Do not blindly install its plugin or replace Meilisearch without owner approval. Inspect the pinned Medusa version, official Search Module and available adapters. Choose a maintained compatible provider or a custom integration using supported product events/workflows and an authenticated server API. Test a small prototype; record the decision, version and limitations before adopting it. Keep Meilisearch as the required target unless an approved ADR changes it.

- Store only approved public product fields. Use stable product IDs, normalized facets, relevant ranking rules, and per-channel filtering. Never index private customer/order data or drafts.
- Implement initial full reindex, incremental product create/update/delete/publish/unpublish, idempotent retry, and an authorized admin reindex action. Wait for asynchronous indexing tasks to complete before asserting success. Plan versioned index swaps where supported.
- Keep master/write keys server-side and query access scoped; public storefront talks to the authorized backend search endpoint. No unrestricted public Meilisearch port or master key.
- Verify search exact/typo, filters, pagination, zero results, update/delete/unpublish consistency, cross-channel visibility, worker restart, and rebuild from PostgreSQL-derived catalog. Define search outage fallback/error handling.

**G05:** Storefront and media end-to-end pass. **G06:** Search provider decision approved and Meilisearch tests pass.
