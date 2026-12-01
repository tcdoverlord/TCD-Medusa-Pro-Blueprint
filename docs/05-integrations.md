# 05 — The six external integrations (phase 7)

Keep the six named integrations in the target. They are not six separate always-on containers. Each has its own account/configuration, code path, credentials, test plan and production gate. Implement one at a time on the isolated stack, then run an end-to-end purchase test.

## C09 — Stripe payments

1. Create/use a Stripe sandbox or test-mode account. Configure the version-matched Medusa Stripe payment provider with a test secret key and webhook signing secret; only the publishable test key reaches the browser.
2. Enable the provider in the correct Medusa regions; configure the storefront's payment flow and exact webhook route for the registered provider ID/version. For local webhook delivery, use a controlled Stripe CLI test forwarding session; never route test events to production.
3. Verify success, decline, authentication-required payment, abandoned checkout, webhook signature rejection, duplicate and reordered events, capture and refund. Verify order/payment status consistency, amounts and currency. Never log full card details.
4. Production gate: separate live keys, HTTPS webhook, provider dashboard settings, policy/tax review, explicit owner approval, controlled real payment/refund test if authorized.

## C10 — Google OAuth

1. Configure a separate development OAuth client in Google Cloud, consent configuration and test users. Use the exact local callback/origin supported by the selected Medusa auth provider and storefront. Determine callback from implementation; don't guess it.
2. Register Google authentication for customer accounts only unless a separate admin requirement is approved. Server keeps client secret; validate state, nonce/PKCE as applicable; use official provider flow. Restrict redirect targets; define safe existing-account linking behavior.
3. Test login, cancel, invalid state, expired callback, account linking, logout and cross-user access rejection. Verify cookies/CORS and HTTPS on staging.
4. Production gate: approved consent/privacy disclosures, separate client settings, exact production domains, verified redirect configuration and no dev callbacks.

## C11 — Resend transactional email

1. Configure a version-compatible notification provider following official Medusa guidance. Set a verified sending domain and from address, SPF/DKIM and applicable DMARC policy. Keep API key on backend/worker only.
2. Implement order confirmation, shipment, and any approved account emails using templates. Tie to durable business events with idempotency; local tests route only to a controlled allowlist or mock transport.
3. Test rendering, recipient filtering, success/failure, retry, duplicate events, bounce handling as applicable. Do not send synthetic messages to actual customers.
4. Production gate: domain verified, sender reputation and monitoring, recipient checks, approved templates and privacy handling.

## C12 — Shippo shipping

1. Obtain Shippo test credentials; review current API and the pinned Medusa Fulfillment Module contract. Evaluate compatible maintained adapters or build a custom provider. Do not assume a first-party drop-in Shippo plugin exists.
2. Implement rate calculation and fulfillment lifecycle: addresses, parcel dimensions/weight, service mapping, label generation, tracking, cancellation/refund where supported. Store provider IDs safely; verify webhook signatures or official equivalent mechanism and reconcile status.
3. Use test addresses/accounts and test labels only. Validate invalid address, no rates, shipping price/currency, retry/idempotency, duplicate label prevention, tracking, and failure recovery. Do not buy real labels locally.
4. Production gate: live credentials, carrier/account settings, shipping zones, price/return policy, approved controlled label test.

## C13 — Analytics (GA4 proposed)

1. Choose the approved analytics provider; GA4 is the proposed implementation. Create a separate dev property or debug mode. Configure consent and privacy requirements before firing tracking.
2. Instrument product view, add_to_cart, begin_checkout and purchase. Use stable transaction IDs; avoid duplicate purchase events on refresh. Never send email, address, payment details or other prohibited personal information.
3. Validate with debugging tools, currency/value/item consistency and consent opt-out; compare synthetic order IDs against test events. Document event schema and limitations.
4. Production gate: approved property/tag, consent policy, data retention, no dev traffic contamination.

## C14 — Google Search Console

1. Locally verify public storefront metadata, canonical URLs, sitemap.xml, robots.txt, product structured data and HTTP status codes. Keep dev and staging out of search indexes with authentication/noindex as appropriate; robots.txt alone is not access control.
2. In production only, verify the domain property via DNS or another supported method using authorized access. Submit the real sitemap; inspect public product URLs and monitor indexing errors. Do not publish DNS verification tokens to this blueprint.
3. Test production sitemap and canonical URLs, no leaked staging URLs, valid product pages and intended indexability. Search indexing is externally controlled; verification/submission is not a ranking guarantee.

**G07:** Six integration contracts tested where possible with sandbox credentials. Search Console domain verification is a staging/production external gate, not a localhost pass. Record any untested provider as blocked, not completed.
