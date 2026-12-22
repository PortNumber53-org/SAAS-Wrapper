# SAAS Wrapper

## Goal

SAAS Wrapper is a reusable SaaS foundation built from a Go API, a Cloudflare Worker web app, and PostgreSQL. It gives a small team ready-made accounts, subscription billing, media storage, an AI chat agent, and Instagram publishing, so new products do not rebuild the same plumbing. It is aimed at developers and operators who want to launch or extend a hosted SaaS product quickly.

## Existing Features

- **Google sign-in and sessions**: OAuth login with Google, signed session cookies, session lookup, logout, and rate limiting on all authentication routes.

- **Subscription tiers**: public tier listing with price, billing interval, feature list, and limits for integrations, API calls, and storage. The Worker exposes subscribe, current plan, change tier, cancel, and reactivate routes.

- **Stripe billing**: creates and syncs Stripe products and prices for each paid tier, runs a background tier migration worker, records billing events, and shows plan details, billing history, auto-renew state, and cancel or reactivate controls on the billing page.

- **Stripe commerce tools**: per-user product and price management for one-time or recurring charges, Checkout session creation, and signed Stripe snapshot and thin webhooks.

- **Media storage**: image uploads up to 25 MB with content sniffing, generated 512 px thumbnails, file listing and deletion, and static media serving through the Go backend.

- **Instagram Business publishing**: supports direct Instagram Login and Facebook Page login, connects multiple accounts, syncs media, publishes single images after polling the media container, refreshes tokens, and unlinks accounts. Content and composer pages are included.

- **AI agent workspace**: stores a per-user Gemini API key, agent settings and model choices, and provides a chat endpoint plus Agent Chat and Agent Settings pages.

- **User workspace tools**: profile, settings, uploads, drafts, and saved integration records are exposed through Worker and backend routes with local Vite plus Wrangler development support.

- **Admin console**: checks administrator access and lets admins manage subscription tiers, prices, products, order, and active state.

- **Operations and tests**: request logging, rate limits, WebSocket billing update pushes, database migrations, BDD feature files for upload, delete, and media, and Instagram regression tests.

## Next Steps

1. **One-command project setup**: add a bootstrap script that deploys the Worker, applies migrations, syncs Stripe tiers, and creates the first admin, with a preflight check of every required secret. A fast, reliable start lowers the barrier to adopting the wrapper for each new product.

2. **Teams and workspaces**: add organizations, invitations, and role-based permissions so several users can share one account and its integrations. This turns a single-user starter into a product that can serve agencies and growing teams.

3. **Enforce usage limits**: count API calls, storage, integrations, and AI usage per user, compare them with the active tier, and show warnings and upgrade prompts near limits. Enforced limits turn the listed tier quotas into real upgrade reasons.

4. **Billing hardening**: add a Stripe Customer Portal link, downloadable invoices and receipts, payment failure emails, and tax handling. These basics reduce support requests and make paid plans trustworthy.

5. **Social publishing pipeline**: support scheduled posts and a content calendar, AI caption and hashtag generation, carousel and video publishing, and basic post analytics. This adds enough value for social-first users to pay for the product.

6. **Transactional email and notifications**: send welcome messages, receipts, limit warnings, failed-payment notices, and a weekly summary. Clear email communication improves retention and reduces failed subscriptions.

7. **Object storage for uploads**: move media from the backend disk to Cloudflare R2 or S3 with signed URLs, automatic resizing, and a cleanup job for unused files. Object storage removes the single-server disk limit and makes the app easier to scale.

8. **Extensible integrations and agent providers**: allow pluggable integrations, additional AI providers beyond Gemini, and personal API keys for external clients. A plugin-style model lets the wrapper serve several products without forking the codebase.
