# 01 — Target architecture

## Baseline from the supplied Railway screenshot (historical, not live verification)

| ID | Component | Railway screenshot | Local target | Production boundary |
|---|---|---|---|---|
| C01 | FuzzyGloves.com | Online | Next.js storefront, host port 8000 suggested | Public HTTPS storefront |
| C02 | Medusa Backend | Online | Medusa API/Admin, 9000 | Public HTTPS API; authenticated Admin |
| C03 | PostgreSQL | Online | Dedicated local DB, 5432 in network | Private service + persistent storage |
| C04 | Redis | Online | Redis, 6379 in network | Private service; production infrastructure modules |
| C05 | Medusa Worker | Creation pending | Same backend image in worker mode | Private background process, no public URL |
| C06 | Object storage | Empty | S3-compatible local storage, private bucket | Private Railway bucket or approved S3 provider |
| C07 | Media-Proxy | Offline | Authenticated origin access; public catalog-only route, 8081 suggested | Public image endpoint, private bucket credentials |
| C08 | Meilisearch | Creation pending | Private search engine, 7700 in network | Private index, server-side query route |
| C09 | Stripe | Offline placeholder | Test mode integration | External payment API + signed webhook |
| C10 | Google OAuth | Offline placeholder | Dev OAuth client | External identity service + exact redirect URI |
| C11 | Resend | Offline placeholder | Test/allowlisted mail integration | External mail API; verified sender |
| C12 | Shippo | Offline placeholder | Test shipping API/provider | External shipping API; test before buying labels |
| C13 | Analytics | Offline placeholder | Dev GA4 property or debug mode (proposed) | Client/server measurement with privacy controls |
| C14 | Search Console | Offline placeholder | Validate robots, sitemap and canonical locally | External site ownership and index monitoring |

Four online services in the screenshot only indicate platform state, not proven integration. The two pending changes are not authorized by this reference. Local verification status for every component is initially unknown.

## Design contracts

- Backend and worker use the same code/version, DB, Redis and relevant storage/search/provider configuration. Server mode handles requests; worker handles background events, workflows and scheduled jobs as supported by the chosen release. Run database migrations once per deployment under coordination.
- PostgreSQL is the commerce source of truth. Search indexes are derived and rebuildable. Redis is not a substitute for durable order records.
- Private S3 objects are not automatically public. The media proxy publishes only permitted catalog images; private files stay private. Store stable public image URLs or an explicit key-to-URL mapping.
- Search is queried through a backend-controlled endpoint. No master key in browsers. Index only published, permitted product fields and apply sales-channel visibility rules.
- Six external integrations are configuration/code integrations, not six always-running empty Railway services. Keep their labels in the architecture. An additional process is justified only by an explicit technical requirement.
- TCD Medusa Control Center is a local management tool outside the runtime stack; it is not an Internet-facing service.

## Environment boundaries

| Environment | Data | Credentials | Deployment source |
|---|---|---|---|
| Local | Synthetic fixtures only | Local-only and sandbox accounts | Reviewed development branch |
| Railway staging | Separate synthetic/staging database, Redis, bucket and search | Separate test credentials | Tested commit |
| Railway production | Real commerce data | Live secrets stored by Railway/provider | Approved exact commit |

Only storefront/API/media require public ingress in the proposed design. Never expose the DB, Redis, Meilisearch admin or object-storage console publicly. Network hostnames in Compose are service names; Railway private hostnames must be resolved inside the environment; browser clients need public or local reachable URLs instead.
