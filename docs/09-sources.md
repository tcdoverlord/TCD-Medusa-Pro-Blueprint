# 09 — Official references

Reviewed for blueprint planning on 2026-11-30. Documentation is rolling; match it to the implementation release before copying code. The references support the general design, not proof of a working FuzzyGloves stack.

- [Medusa upstream source](https://github.com/medusajs/medusa)
- [Medusa configuration](https://docs.medusajs.com/learn/configurations/medusa-config)
- [Build Medusa](https://docs.medusajs.com/learn/build)
- [Self-hosted deployment guide](https://docs.medusajs.com/learn/deployment/general)
- [Worker modes](https://docs.medusajs.com/learn/production/worker-mode)
- [Next.js starter](https://docs.medusajs.com/resources/nextjs-starter)
- [Infrastructure modules](https://docs.medusajs.com/resources/infrastructure-modules)
- [S3 file provider](https://docs.medusajs.com/resources/infrastructure-modules/file/s3)
- [Meilisearch guide (deprecated from Medusa v2.21.1)](https://docs.medusajs.com/resources/integrations/guides/meilisearch)
- [Medusa Search Module](https://docs.medusajs.com/resources/infrastructure-modules/search)
- [Stripe provider](https://docs.medusajs.com/resources/commerce-modules/payment/payment-provider/stripe)
- [Resend integration](https://docs.medusajs.com/resources/integrations/guides/resend)
- [Fulfillment module](https://docs.medusajs.com/resources/commerce-modules/fulfillment)
- [Railway networking](https://docs.railway.com/networking/private-networking)
- [Railway buckets](https://docs.railway.com/storage-buckets)
- [Railway variables](https://docs.railway.com/variables)
- [Railway pre-deploy](https://docs.railway.com/deployments/pre-deploy-command)
- [Railway healthchecks](https://docs.railway.com/deployments/healthchecks)
- [Railway deployments](https://docs.railway.com/deployments)
- [Search Console debugging](https://developers.google.com/search/help/debug)

Provider starting points to consult during implementation: [Stripe docs](https://docs.stripe.com/), [Google OAuth](https://developers.google.com/identity/protocols/oauth2), [Resend docs](https://resend.com/docs), [Shippo docs](https://docs.goshippo.com/), [GA4 ecommerce](https://developers.google.com/analytics/devguides/collection/ga4/ecommerce), [Meilisearch docs](https://www.meilisearch.com/docs), [Docker Compose](https://docs.docker.com/compose/). Exact endpoints and provider credentials must be verified at implementation time.
