// Chapter 3 — Technical Architecture

// ── Helper: screenshot placeholder (grey box) ──────────────────────────────
#let screenshot-placeholder(caption-text) = figure(
  rect(
    width: 100%,
    height: 8cm,
    fill: luma(230),
    stroke: luma(180),
    align(center + horizon,
      text(fill: luma(120), size: 10pt, caption-text),
    ),
  ),
  caption: caption-text,
)


= Technical Architecture

== Introduction

Technical architecture determines how a software system is built, how its components interact, and how it behaves under growth, failure, and change. These decisions, once codified, are among the most durable and consequential in a project's lifecycle, far more difficult to reverse than a feature choice or a UI design. Chapter 3 documents the architectural decisions made for the Marlon platform: why each technology was chosen, how the system's layers are composed, how data flows across components, and how security, deployment, and operations support the platform's goals.

#v(0.6em)

Marlon's architecture was shaped by three simultaneous pressures. The first is domain specificity: the platform must handle COD order management, Algerian address data (69 wilayas, thousands of communes), encrypted per-store delivery credentials, and a freemium billing model with masking mechanics, all of which require deliberate design rather than off-the-shelf configuration. The second is operational minimalism: as a project built by a small team, the architecture must minimize infrastructure management overhead. Every layer that does not require custom code should be delegated to a managed service. The third is correctness: multi-tenant platforms carry a non-negotiable requirement for tenant isolation. A bug that leaks one merchant's orders to another is not a product defect, it is a security incident.

#v(0.6em)

This chapter demonstrates that a purpose-built multi-tenant SaaS architecture can be operated without dedicated infrastructure teams by delegating infrastructure to managed services while maintaining tenant isolation through structural enforcement at the function level. The chapter is organized to follow the natural layers of the system. It begins with the development environment and toolchain, then covers technology selection decisions supported by comparative analysis, followed by deep coverage of the frontend, backend, authentication, delivery, billing, and mobile layers. It concludes with the security model, deployment infrastructure, and visual interface documentation. Where relevant, architectural decisions are accompanied by the trade-offs considered and the reasoning for the path chosen.

== Development Environment

=== Toolchain Overview

The Marlon development environment is designed for developer velocity and production parity. The web platform is a monorepo at the repository root, while the mobile application lives in a dedicated `apps/mobile/` subdirectory with its own `package.json` and Expo configuration. Both share the same Convex backend deployment.

#v(0.6em)

The primary tools in use are as follows:

#figure(
  table(
    columns: (1cm, auto, auto, 1fr),
    align: (center + horizon, left + horizon, center + horizon, left + horizon),
    table.header([*Logo*], [*Tool*], [*Version*], [*Role*]),
    [#image("../figures/logos/nodejs.svg", height: 0.5cm)],    [Node.js],     [LTS],      [JavaScript runtime for Next.js and Convex CLI],
    [#image("../figures/logos/bun.svg", height: 0.5cm)],       [Bun],         [Latest],   [Test runner (faster than Jest for unit tests)],
    [#image("../figures/logos/typescript.svg", height: 0.5cm)],[TypeScript],  [5.x],      [Static typing across web and mobile],
    [#image("../figures/logos/eslint.svg", height: 0.5cm)],    [ESLint],      [9.x],      [Linting (Next.js config)],
    [#image("../figures/logos/convex.svg", height: 0.5cm)],    [Convex CLI],  [bundled],  [Backend deployment and code generation],
    [#image("../figures/logos/expo.svg", height: 0.5cm)],      [Expo CLI],    [SDK 52],   [Mobile build toolchain],
    [#image("../figures/logos/eas.svg", height: 0.5cm)],       [EAS CLI],     [Latest],   [Expo Application Services for mobile builds],
  ),
  caption: "Development Toolchain",
)

Local development is started with `npm run dev:all`, which runs both the Next.js and Convex dev servers concurrently. For mobile development, use `npx expo start` from `apps/mobile/`.

=== Hardware Environment

The following minimum hardware specifications are recommended for local development of the Marlon platform:

#figure(
  table(
    columns: 2,
    align: (left, left),
    table.header([*Component*], [*Minimum Requirement*]),
    [CPU], [Modern multi-core processor (Intel Core i5 / AMD Ryzen 5 or equivalent)],
    [RAM], [8 GB minimum (16 GB recommended for running both web and mobile dev servers simultaneously)],
    [Storage], [256 GB SSD (NVMe recommended for faster dependency installation and build times)],
    [OS], [Windows 10/11, macOS 13+, or Linux (Ubuntu 22.04+)],
    [Display], [1920 × 1080 resolution minimum],
    [Network], [Broadband internet connection for npm package downloads and Convex cloud synchronization],
  ),
  caption: "Minimum Hardware Requirements",
)

These specifications ensure that the Next.js development server, Convex daemon, Android emulator (for mobile testing), and code editor can run concurrently without performance degradation.

=== Software Environment

The software environment consists of all non-code tools used during the development, design, modeling, and presentation phases of the project. Each tool was selected for its specific role in the workflow.

#figure(
  table(
    columns: (auto, 3fr, 1fr),
    align: (left + horizon, left + horizon, left + horizon),
    table.header([*Tool*], [*Why Chosen*], [*When Used*]),
    [#stack(dir: ltr, spacing: 0.4em, image("../figures/logos/vscode.svg", height: 0.5cm), [*VS Code* #text(size: 0.8em)[ v1.98]])],        [Lightweight performance, vast extension ecosystem, built-in terminal. Alternatives: WebStorm (paid, resource-heavy), Sublime Text (less extensible).],        [All development phases],
    [#stack(dir: ltr, spacing: 0.4em, image("../figures/logos/figma.svg", height: 0.5cm), [*Figma* #text(size: 0.8em)[ Latest]])],           [Real-time collaboration, component-based design system, developer handoff via inspect mode. Alternatives: Adobe XD (less collaborative, platform-locked), Sketch (macOS only).], [Design phase],
    [#stack(dir: ltr, spacing: 0.4em, image("../figures/logos/android-studio.svg", height: 0.5cm), [*Android Studio* #text(size: 0.8em)[ 2024.x]])], [Required for Android emulator and SDK management, no equivalent alternative for this role.],                                                         [Mobile development],
    [#stack(dir: ltr, spacing: 0.4em, image("../figures/logos/modelio.png", height: 0.5cm), [*Modelio* #text(size: 0.8em)[ v5.4.1]])],       [UML diagrams compliant with OMG standards. Alternatives: Draw.io (less UML-standard), Visual Paradigm (paid).],                                                   [Design phase (Chapter 2 UML)],
    [#stack(dir: ltr, spacing: 0.4em, image("../figures/logos/premiere-pro.svg", height: 0.5cm), [*Premiere Pro* #text(size: 0.8em)[ 2025]])],[Editing demo and promotional videos. Alternatives: DaVinci Resolve (steeper learning curve for simple edits).],                                                    [Post-development],
    [#stack(dir: ltr, spacing: 0.4em, image("../figures/logos/after-effects.svg", height: 0.5cm), [*After Effects* #text(size: 0.8em)[ 2025]])],[Animated demonstrations and presentation graphics. Alternatives: Blender (3D-focused, overkill for 2D motion graphics).],                                       [Post-development],
  ),
  caption: "Software Environment — Development Tools",
)

=== Frontend Framework: Next.js

Next.js is a React-based web framework developed by Vercel that provides server-side rendering, static site generation, and full-stack capabilities. It uses TypeScript and JavaScript as its primary languages.

#figure(
  table(
    columns: 3,
    align: (center, left, left),
    table.header([*Logo*], [*Version*], [*What it is*]),
    [#image("../figures/logos/nextjs.svg", height: 1cm)], [16], [React-based web framework with SSR, SSG, and full-stack capabilities],
  ),
  caption: "Next.js Overview",
)

Next.js was chosen over plain React or SvelteKit because it is the only framework that simultaneously satisfies Marlon's three frontend requirements: server-side rendering for public storefront SEO, React ecosystem compatibility for the interactive merchant dashboard, and seamless deployment on Vercel.

#figure(
  table(
    columns: 6,
    align: (left, left, left, center, center, center),
    table.header([*Name*], [*Type*], [*Language*], [*SSR*], [*React Ecosystem*], [*Vercel Deploy*]),
    [Next.js 16], [Full-stack framework], [TypeScript / JavaScript], [Native (RSC)], [Native], [Zero-config],
    [React], [UI library only], [TypeScript / JavaScript], [Requires extra setup], [Native], [Manual config],
    [SvelteKit], [Full-stack framework], [TypeScript / JavaScript], [Native], [No (Svelte ecosystem)], [Supported],
  ),
  caption: "Frontend Framework Comparison",
)

Next.js was the clear choice because the public storefront must produce fully server-rendered HTML for search engine visibility, while the merchant dashboard requires real-time React Client Components. No other framework supports both modes in the same routing tree with Convex's official SDK.

=== Backend Platform: Convex

Convex is a managed backend platform that combines a real-time database, serverless function runtime, file storage, and scheduled jobs into a single service. It uses TypeScript for all function definitions with end-to-end type generation.

#figure(
  table(
    columns: 3,
    align: (center, left, left),
    table.header([*Logo*], [*Version*], [*What it is*]),
    [#image("../figures/logos/convex.svg", height: 1cm)], [Latest], [Managed backend platform with real-time database and serverless function runtime],
  ),
  caption: "Convex Overview",
)

Convex was chosen over a traditional backend stack (Express.js + MongoDB) because its native real-time subscriptions eliminate the need for WebSocket infrastructure, its generated types enforce schema consistency across the entire stack, and its fully managed model eliminates operations work entirely, no servers to provision, no infrastructure to maintain.

#figure(
  table(
    columns: 3,
    align: (left, left, left),
    table.header([*Criterion*], [*Convex*], [*Express + MongoDB*]),
    [Real-time data], [Native subscriptions, query-reactive], [Manual: Socket.io + change streams],
    [TypeScript safety], [End-to-end generated from schema], [Manual validation (Zod, Joi)],
    [Operations overhead], [Zero ops, fully managed], [Self-hosted: server provisioning, DB admin, scaling],
    [Development speed], [Schema-driven, auto-generated APIs], [Manual routes, controllers, middleware, models],
    [Vendor lock-in], [High (proprietary platform)], [Low (open-source, fully portable)],
  ),
  caption: "Backend Platform Comparison — Convex vs.\ Express + MongoDB",
)

The trade-off is vendor lock-in, Convex has no self-hosting option. This risk was accepted because the operational simplicity benefit allows the project to prioritize feature development over infrastructure work.

=== Authentication: Clerk

Clerk is a hosted authentication platform providing pre-built sign-in UI, multi-factor authentication, social OAuth, and organization management. It supports web (React/Next.js) and mobile (React Native/Expo) from a single configuration.

#figure(
  table(
    columns: 3,
    align: (center, left, left),
    table.header([*Logo*], [*Version*], [*What it is*]),
    [#image("../figures/logos/clerk.svg", height: 1cm)], [Latest], [Hosted auth platform with MFA, social OAuth, and organization management],
  ),
  caption: "Clerk Overview",
)

Building authentication from scratch was considered and rejected. The comparison below shows the reasoning, Clerk eliminates an entire category of risk and development time at the cost of a managed dependency.

#figure(
  table(
    columns: 3,
    align: (left, left, left),
    table.header([*Criterion*], [*Build from Scratch*], [*Clerk*]),
    [Development time], [2--4 weeks (MVP phase)], [1--2 days (SDK integration)],
    [Security audit burden], [Full responsibility: JWT signing, session rotation, CSRF, XSS prevention, password hashing, rate limiting], [Managed: Clerk handles all auth security],
    [Multi-platform support], [Custom token bridge needed for web + mobile], [Single SDK: web + Expo mobile],
    [Maintenance cost], [Ongoing: security patches, dependency updates, vulnerability monitoring], [Zero: fully managed],
    [Pricing], [Free (engineering time = cost)], [Free tier, then per-MAU],
  ),
  caption: "Authentication Approach Comparison — Build vs.\ Clerk",
)

From a startup perspective, the decision was straightforward: building auth correctly is hard, and getting it wrong means leaking user accounts. Clerk eliminates roughly 100+ hours of development work and an entire category of security risk for a predictable monthly cost.

=== Billing: Polar and Chargily Pay

Marlon's free tier limits a store to 5 orders per day. To remove that limit, a merchant pays a monthly subscription. Two payment providers handle this upgrade — one for Algerian merchants paying in local currency, and one for everyone else.

#v(0.6em)

*Chargily Pay*

#figure(
  table(
    columns: (1cm, auto, 1fr),
    align: (center + horizon, left + horizon, left + horizon),
    table.header([*Logo*], [*Version*], [*What it is*]),
    [#image("../figures/logos/chargily.png", height: 0.5cm)], [Latest], [Algerian payment gateway supporting CIB, EDAHABIA, Visa, and Mastercard],
  ),
  caption: "Chargily Pay — Overview",
)

Chargily Pay is Algeria's leading payment platform. It supports the two cards that Algerian merchants actually have in their wallets: CIB (the standard Algerian bank card) and EDAHABIA (the Algeria Post card). International cards like Visa and Mastercard are also accepted.

#v(0.6em)

In Marlon, Chargily handles the upgrade payment for Algerian merchants. When a merchant clicks "Pay 2 000 DA", they are sent to a Chargily-hosted checkout page. Once payment goes through, Chargily sends a notification back to Marlon, which verifies it and activates the store. The price is fixed at *2 000 DZD per month* — no hidden fees, no dollar conversion.

#v(0.6em)

*Polar*

#figure(
  table(
    columns: (1cm, auto, 1fr),
    align: (center + horizon, left + horizon, left + horizon),
    table.header([*Logo*], [*Version*], [*What it is*]),
    [#image("../figures/logos/polar.png", height: 0.5cm)], [Latest], [Developer-first billing platform built on Stripe for SaaS subscription management],
  ),
  caption: "Polar — Overview",
)

Polar is a subscription billing platform built for software products. It handles the full payment flow: displaying a checkout page, charging the card, managing renewals, and notifying the application when a payment succeeds or fails. Under the hood it runs on Stripe, which means it supports credit cards from most countries.

#v(0.6em)

In Marlon, Polar handles the upgrade payment for international merchants — those who prefer to pay in USD with a foreign credit card. The flow is identical to Chargily: the merchant clicks "Upgrade for \$15", pays on a Polar-hosted page, and Marlon activates their store automatically once the payment is confirmed.

#v(0.6em)

Both providers follow the same pattern inside Marlon: the merchant expresses intent, pays on an external page, and Marlon receives a signed notification to confirm the payment before activating anything. Neither provider ever shares a card number or sensitive data with Marlon directly.

== High-Level Architecture Diagram

Marlon uses four layers separated by deployment boundaries: Client (user device), Frontend (Vercel), Backend (Convex Cloud), and External Services (third-party SaaS).

#figure(
  image("../figures/ch3-arch-overview.png", width: 85%),
  caption: "High-Level Architecture Diagram",
)

Each layer has one job. The Client renders UI and calls Convex functions. The Frontend handles routing, SSR, and session gating. The Backend holds business logic and data access. External Services are third-party APIs.

== Frontend Architecture

=== App Router Structure

Marlon's routing creates a hard boundary between public and protected surfaces. Everything under `[slug]/` is the public storefront, accessible without authentication. Everything under `editor/`, `orders/`, and `analytics/` is protected by Next.js middleware enforcing Clerk session validity.

```
app/
  layout.tsx                      # Root layout (Clerk provider, Convex provider)
  page.tsx                        # Landing page and store list

  [slug]/                         # Public storefront (customer-facing)
    layout.tsx                    # Storefront layout
    page.tsx                      # Store product catalog (SSR)
    product/[productId]/          # Product detail page (SSR)

  editor/[storeSlug]/             # Store editor dashboard (protected)
  orders/[storeSlug]/             # Order management (protected)
  analytics/[storeSlug]/          # Analytics dashboard (protected)
  oboarding/                      # First-time setup flow (protected)
  invites/[inviteId]/             # Team invite acceptance (protected)
  request-access/[storeSlug]/     # Store access request flow (protected)

  api/                            # API routes
    webhooks/clerk/               # Clerk user-sync webhook
    polar/webhook/                # Polar billing webhook
    polar/create-checkout/        # Polar checkout session creation
    orders/create/                # Manual order creation
    delivery/create-order/        # Delivery provider dispatch
    pre-signup/google-sheet/      # Pre-signup form integration
```

=== Server Components for Storefront SEO

The storefront pages under `[slug]/` are React Server Components. The Next.js server fetches the product catalog from Convex, renders it to complete HTML, and delivers it in the first response — no client-side JavaScript is needed to display the catalog. This makes merchant storefronts fully indexable by search engines and fast on first load.

=== Component Architecture

The component tree is split into two layers with a clear contract between them.

```
components/
+-- flows/
|   +-- storefront/          # Customer browsing & checkout
|   +-- editor/              # Merchant product & store management
|   +-- orders/              # Order processing
|   +-- billing/             # Subscription unlock
|   +-- onboarding/          # First-time merchant setup
|   +-- team/                # Team & permissions
|   +-- shared/              # Cross-flow domain components
|   +-- layout/              # App-wide layout wrappers
|   +-- providers/           # React context providers
+-- ui/
    +-- feedback/            # Badge, alerts
    +-- typography/          # Text utilities
    +-- *.tsx                # shadcn/ui primitives (Button, Sheet, Table...)
```

==== The `ui/` Layer

`components/ui/` contains stateless, domain-agnostic primitives: `Button`, `Input`, `Sheet`, `Table`, `Tabs`, `Skeleton`, `DestructiveDialog`, and similar elements. These are built on shadcn/ui (Radix UI accessibility primitives styled via Tailwind CSS 4). They carry no Marlon domain knowledge — design system changes (color, spacing, radius) are made here without touching business logic.

==== The `flows/` Layer

`components/flows/` contains all domain-aware components, organized by user scenario rather than by component type:

#figure(
  table(
    columns: 3,
    align: (left, left, left),
    table.header([*Flow Namespace*], [*User Scenario*], [*Example Components*]),
    [`flows/storefront/`], [Customer browsing and purchasing], [`ProductCard`, `CartSidebar`, `ProductGallery`, `VariantSelector`],
    [`flows/editor/`], [Merchant managing products and store settings], [`HeroEditor`, `NavbarEditor`, `ProductForm`, `DeliveryIntegrationSettings`],
    [`flows/orders/`], [Merchant processing orders], [`ListView`, `KanbanView`, `OrderDetails`, `BulkActionToolbar`],
    [`flows/billing/`], [Merchant initiating payment unlock], [`BillingSection`, `PaymentModal`],
    [`flows/onboarding/`], [New merchant first-time setup], [`OnboardingFlow`, `SignUpOverlay`, `NewStorePreview`],
    [`flows/team/`], [Owner managing team members], [Team invitation and permissions components],
    [`flows/shared/`], [Cross-flow reusable domain components], [`WilayaSelect`, `DeliverySettings`, `StoreCard`],
  ),
  caption: "Flow-Based Component Organization",
)

`flows/shared/` holds domain-aware components reused across flows. `WilayaSelect` (the Algeria wilaya/commune cascading selector), for example, appears in both the storefront checkout and the order detail panel. It lives in `shared/` rather than `ui/` because it carries Algerian geographic data and has no use outside the Marlon domain.

==== Route Files

Route files under `app/` only resolve store context, authorize the request, and compose the relevant flow component. No markup, business logic, or inline styles. This keeps every route file under ~50 lines.

== Backend Architecture (Convex)

=== Function Model

Convex (introduced in §3.2.3) exposes four function types, each with a distinct contract:

#figure(
  table(
    columns: 5,
    align: (left, left, center, center, left),
    table.header([*Function Type*], [*Access*], [*Transactional*], [*External APIs*], [*Usage in Marlon*]),
    [`query`], [Read-only], [Cached, reactive], [No], [Fetch orders, products, store settings; power real-time dashboard],
    [`mutation`], [Read + write], [Atomic], [No], [Submit orders, update status, change team membership, write billing state],
    [`action`], [Via internal calls], [No], [Yes], [Dispatch delivery shipments, call Polar API, process webhooks],
    [`internalMutation` / `internalQuery`], [Same as parent], [Same as parent], [No], [Scheduled tasks and helpers called only by other Convex functions],
  ),
  caption: "Convex Function Types and Their Contracts",
)

Mutations are atomic, all writes succeed together or none are applied. Actions can call external APIs but are not transactional; when an action needs to write to the database (e.g.\ recording a tracking number after a delivery API call), it does so through an `internalMutation`. This keeps every database write transactional regardless of what triggered it.

==== How Convex Works

#figure(
  image("../figures/ch3-convex-model.png", width: 90%),
  caption: "Convex Architecture — Clients, Frontend, Backend, and External Services",
)

Clients connect directly to Convex over a persistent WebSocket, not through Next.js. Next.js only calls Convex for server-side rendered pages (public storefront). All merchant dashboard data flows client → Convex SDK → function → database, bypassing Next.js entirely.

=== Codebase Structure

```
convex/
+-- schema.ts               # Database schema and indexes (source of truth)
+-- storeAccess.ts          # Centralized authorization helpers
+-- crons.ts                # Scheduled jobs (daily reset, overflow cleanup)
+-- auth.config.ts          # Clerk JWT configuration
+-- orders/                 # Order queries, mutations, checkout, timeline
+-- products/               # Product catalog, variants, projections
+-- billing/                # Subscription lifecycle, payments, overflow logic
+-- delivery/               # Credential crypto, dispatch, rate limiting
|   +-- adapters/           # Per-provider adapters (Yalidine, ZR Express...)
+-- storefront/             # Public storefront queries (no auth required)
+-- stores/                 # Store creation and access helpers
+-- teams/                  # Invites, roles, permissions, assignments
+-- users/                  # User sync, push tokens, preferences
+-- _generated/             # Auto-generated types from schema (do not edit)
```

== Authentication (Clerk)

=== Overview

Clerk (introduced in §3.2.4) is used on both web (`@clerk/nextjs`) and mobile (`@clerk/clerk-expo`) from a single configuration. Authentication is enforced at two levels: Next.js middleware redirects unauthenticated users at the route level (UX gate), and every Convex function independently verifies the Clerk JWT before touching data (security gate). The second gate holds even if the first is bypassed entirely.

=== Role Matrix

Marlon supports three merchant roles. Permissions are enforced server-side in every Convex function, the role is resolved from the `storeMemberships` table, never from a client-supplied claim.

#figure(
  table(
    columns: 4,
    align: (left, center, center, center),
    table.header([*Capability*], [*Owner*], [*Admin*], [*Staff*]),
    [View all orders], [Yes], [Configurable], [Assigned only],
    [Transition order status], [Yes], [Yes], [Yes],
    [Dispatch shipments], [Yes], [Yes], [Yes],
    [Log call attempts], [Yes], [Yes], [Yes],
    [Manage products], [Yes], [Yes], [No],
    [Edit store settings], [Yes], [Yes], [No],
    [Configure delivery credentials], [Yes], [Yes], [No],
    [Manage team members], [Yes], [Yes (limited)], [No],
    [Initiate billing unlock], [Yes], [Yes], [No],
    [Transfer store ownership], [Yes], [No], [No],
    [Delete Store], [Yes], [No], [No],
  ),
  caption: "Role-Based Access Control Matrix",
)

Staff members handle all order operations but have no access to store configuration or sensitive credentials. Admins have full management access but cannot transfer ownership. Ownership transfer is atomic, the mutation simultaneously downgrades the current owner and upgrades the target, so the store is never without an owner.

=== Google OAuth

Marlon supports a single sign-in method: Google OAuth. Email/password authentication is intentionally excluded, merchants are business operators who already have Google accounts, and delegating credential management to Google eliminates password reset flows, brute-force risks, and email verification overhead entirely.

#figure(
  image("../figures/ch3-auth-oauth.png", width: 85%),
  caption: "Google OAuth Authentication Flow — Two-Gate Security Model",
)

On mobile, the same flow runs via `@clerk/clerk-expo` using Expo's in-app browser (`expo-web-browser`) for the Google consent step. The resulting JWT is stored in Expo Secure Store, backed by iOS Keychain or Android Keystore, providing hardware-level session protection. The Convex backend validates Clerk JWTs identically regardless of whether they originate from a web browser or the mobile app.

== Delivery Integration

=== Overview

Marlon integrates two Algerian delivery providers, Yalidine and ZR Express, allowing merchants to dispatch shipments directly from the order management interface. Each provider requires its own API credentials, which the merchant configures once per store. The integration covers the full shipment lifecycle: credential storage, dispatch, and tracking number retrieval.

#v(0.6em)

*Credential Setup Architecture*

#figure(
  image("../figures/ch3-delivery-cred-setup.png", width: 75%),
  caption: "Delivery Credential Setup Architecture — AES-256-GCM Encryption Flow",
)

*Shipment Dispatch Architecture*

#figure(
  image("../figures/ch3-delivery-dispatch.png", width: 85%),
  caption: "Shipment Dispatch Architecture — Decryption and Provider Adapter Flow",
)

=== Provider Adapter Pattern

Each delivery provider has a dedicated adapter file in `convex/delivery/adapters/`. All adapters implement the same TypeScript interface, exposing a `createShipment` method that accepts a normalized order payload and returns a tracking number. The dispatch function calls the correct adapter for the store's selected provider without knowing anything about that provider's specific API format or authentication scheme.

#figure(
  table(
    columns: (1cm, auto),
    align: (center + horizon, left + horizon),
    table.header([*Logo*], [*Provider*]),
    [#image("../figures/logos/yalidine.png",  height: 0.8cm)], [Yalidine],
    [#image("../figures/logos/zrexpress.png", height: 0.8cm)], [ZR Express],
    [#image("../figures/logos/noest.png",     height: 0.8cm)], [Noest],
    [#image("../figures/logos/anderson.png",  height: 0.8cm)], [Anderson],
  ),
  caption: "Supported Delivery Providers",
)

Adding a new provider requires only a new adapter file implementing the shared interface, no changes to the dispatch logic or the credential storage model.

=== Credential Security

Provider API keys are sensitive: a leaked key allows the holder to create shipments billed to the merchant's account. Two controls protect them.

#v(0.6em)

*AES-256-GCM encryption at rest.* Credentials are never stored in plaintext. The Convex mutation encrypts each key with a unique initialization vector before writing it to the database. The encryption key lives exclusively as a Convex environment variable, never in the database, never in any client response, never logged. At dispatch time, the action decrypts the credential in memory, uses it for the API call, then immediately discards the plaintext.

#v(0.6em)

*Write-only UI.* The settings page never returns the stored key to the merchant. After saving, the UI shows only "Configured" or "Not configured". The credential fields are always blank on return visits. A compromised session cannot extract the key through the UI because no query ever returns it.

== Billing Integration

=== Overview

Both billing providers (introduced in §3.2.7) implement the same unlock pattern: intent recording, webhook-based event delivery, HMAC signature verification, and idempotent processing via the `paymentEvidence` table.

#figure(
  image("../figures/ch3-billing-overview.png", height: 16cm),
  caption: "Billing Architecture Overview — Dual-Provider Unlock Flow",
)

=== Polar & Chargily Subscription Integration

Both providers follow the same flow: the merchant clicks an upgrade button, the platform records the intent, and the merchant is redirected to a hosted checkout page — either Polar ("Upgrade for \$15") for international cards, or Chargily ("Pay 2000 DA — CIB / EDAHABIA") for Algerian payments. Once payment is completed, the provider sends a signed webhook notification. The handler verifies the signature, checks that the event has not already been processed, then activates the store for a 30-day billing period. The store is never activated on intent alone — only a verified payment notification triggers activation. Both providers share the same activation function, so the billing outcome is identical regardless of which one was used.

=== Freemium Overflow Model

Every store operates under a daily order cap of *5 orders per day*, resetting at midnight Africa/Algiers time. Stores with an active subscription bypass this cap entirely. For stores without a subscription, orders above the cap are stored but locked — the merchant can see they exist but cannot access customer details until they upgrade.

#figure(
  image("../figures/ch3-billing-overflow.png", width: 80%),
  caption: "Freemium Overflow Model — Order Cap, Locking, and Retention Flow",
)

The overflow model has three mechanics:

*Masking.* Locked orders are visible in the dashboard — the merchant can see how many exist — but all customer details are hidden until the store is unlocked.

*Retention window.* Overflow orders are permanently deleted after 5 days if the store remains on the free tier. This gives the merchant a clear window to upgrade before the data is lost.

*Daily reset.* The free order counter resets at midnight Algiers time, opening a fresh 5-order window each day.

#v(0.6em)

The billing state machine has four states: `unlock_pending` (new store, no subscription), `active` (subscription valid), `overflow_locked` (free cap reached, subscription lapsed), and `archived` (store deactivated).


== Mobile Application (React Native + Expo)

=== Architecture

The Marlon mobile application is built with Expo SDK 52 and lives in `apps/mobile/`. It connects directly to the same Convex backend as the web application — no separate mobile API layer, no business logic duplication.

#figure(
  image("../figures/ch3-mobile-arch.png", width: 85%),
  caption: "Mobile Application Architecture — Expo, Clerk, Convex, Push Notifications",
)

Expo was chosen over bare React Native because it eliminates native build toolchain management, SDK updates, build configuration, and device-specific quirks are handled by Expo's managed infrastructure. This allows the project to share the same TypeScript codebase, design tokens, and Tailwind CSS classes (via NativeWind) between web and mobile, reducing maintenance surface.

```
apps/mobile/
+-- app/                     # Expo Router screens (file-based navigation)
|   +-- _layout.tsx          # Root layout (Clerk + Convex providers)
|   +-- (tabs)/              # Tab navigator group
|   |   +-- orders.tsx       # Order list screen
|   |   +-- analytics.tsx    # Analytics screen
|   |   +-- settings.tsx     # Settings screen
|   +-- onboarding.tsx       # Pre-signup questionnaire
|   +-- order/[id].tsx       # Order detail (dynamic route)
+-- components/              # Shared UI components
|   +-- ui/                  # NativeWind primitives (matching web design system)
|   +-- flows/               # Domain components (order cards, charts...)
+-- convex/                  # Convex client configuration
|   +-- auth.config.ts       # Clerk JWT config for mobile
+-- hooks/                   # Custom React hooks
+-- app.json                 # Expo configuration
+-- package.json             # Dependencies (Expo SDK, Convex, Clerk...)
+-- tailwind.config.ts       # NativeWind / Tailwind config
```

== Security Model

=== Security Enforcement Boundary

Authorization in Marlon is enforced at the data layer, not the UI layer (§3.6). The threat model below maps each risk to its specific control.

=== Threat Model and Controls

The platform faces four primary threats in a multi-tenant environment. Each is addressed by a specific control:

#figure(
  table(
    columns: 3,
    align: (left, left, left),
    table.header([*Threat*], [*What It Means*], [*How We Prevent It*]),
    [Cross-tenant leakage], [Merchant A sees Merchant B's orders or customer data], [Every database function verifies the caller's store membership before reading or writing data],
    [Credential exposure], [Delivery API keys (Yalidine, ZR Express) are leaked], [Keys are encrypted at rest, decrypted only in memory during a shipment dispatch, and never returned to the UI],
    [Payment bypass], [A store is unlocked without payment], [Billing state changes only on verified webhook events, never on client intent alone],
    [Privilege escalation], [A staff member performs an owner-only action], [Every restricted function checks the user's role server-side, the client cannot claim a role it does not have],
  ),
  caption: "Threat Model and Security Controls",
)

== Deployment Infrastructure

The platform runs on two managed services. No servers are provisioned or maintained directly.

*Vercel* hosts the Next.js frontend. It was chosen over alternatives (AWS, Netlify, DigitalOcean) because it requires zero configuration for Next.js and provides instant preview deployments for every pull request. Production traffic is served from the nearest CDN edge node.

*Convex Cloud* hosts the backend, providing the database, serverless function runtime, file storage, and scheduled job execution. Deployment is through the Convex CLI; the dashboard provides execution logs and error monitoring.

=== Environment Model

The platform uses three environments, each with its own database and configuration:

#figure(
  table(
    columns: 4,
    align: (left, left, left, left),
    table.header([*Environment*], [*Frontend*], [*Backend*], [*Purpose*]),
    [Local development], [`localhost:3000`], [Convex dev], [Writing and testing code],
    [Preview], [Vercel preview URL], [Convex dev], [Reviewing pull requests],
    [Production], [Vercel production domain], [Convex production], [Live merchant traffic],
  ),
  caption: "Deployment Environment Model",
)

Sensitive secrets (API keys, webhook secrets, encryption keys) are stored only in the Convex environment, never in the frontend or mobile configuration. Client-safe values (public keys, deployment URLs) are the only values that reach the browser or the mobile app. This ensures that a compromised frontend build cannot leak server-side credentials.

== Visual Interface

=== Information Architecture

The Marlon platform serves two distinct user types: *end customers* who browse storefronts and place orders without authentication, and *merchants* who sign in to manage products, orders, analytics, and settings. The web and mobile applications share the same backend but present different navigation structures.

#v(0.6em)

*Web Application Sitemap*

#page(flipped: true)[
  #figure(
    image("../figures/ch3-sitemap-web.png", width: 100%),
    caption: "Web Application Sitemap — Public and Merchant Routes",
  )
]

Public routes (green) require no authentication. Merchant routes (orange) are protected behind Clerk authentication and Convex server-side role verification.

#v(0.6em)

*Mobile Application Sitemap*

#page(flipped: true)[
  #figure(
    image("../figures/ch3-sitemap-mobile.png", width: 100%),
    caption: "Mobile Application Sitemap — Tab-Based Store Navigation",
  )
]

The mobile app uses a tab-based navigation inside each store, providing quick access to orders, products, analytics, editing, and settings. Settings are organized as stacked sub-screens rather than a single modal dialog (as on web), following mobile platform conventions.

=== Core User Flows

==== Flow 1, Customer Purchase (Web)

*Goal*: Browse a merchant's public storefront, select a product, and complete a cash-on-delivery order without creating an account.

#figure(
  image("../figures/ch3-flow-customer.png", width: 75%),
  caption: "Customer Purchase Flow — Storefront to Order Confirmation",
)

*Screen 1, Storefront Catalog*

#screenshot-placeholder("Public storefront page — hero section, product grid, fixed navbar with cart icon")

_Goal_: Display the merchant's product catalog to potential customers.

_Actions_: Browse products, filter by category, tap a product card, or tap the cart icon.

_Outcome_: Customer selects a product and navigates to the product detail page, or views their current cart.

#v(0.6em)

*Screen 2, Product Detail and Checkout*

#screenshot-placeholder("Product detail page — image carousel, variant selector, checkout form with Algerian address fields, delivery method selector")

_Goal_: Present full product information and collect order details.

_Actions_: Browse product images, select variants, adjust quantity, fill in customer information (name, phone, Algerian wilaya and commune, address), choose delivery method (home delivery or stopdesk), and confirm the order.

_Outcome_: Order is submitted to the merchant. A confirmation dialog displays the order number.

==== Flow 2, Merchant Order Management (Web)

*Goal*: View incoming orders, process them through status stages, and dispatch them to a delivery provider.

#figure(
  image("../figures/ch3-flow-orders.png", width: 75%),
  caption: "Order Management Flow — List, Detail, Status Update, Dispatch",
)

*Screen 3, Order List*

#screenshot-placeholder("Orders page — search bar, status filter tabs, sort controls, order table with bulk action toolbar")

_Goal_: Provide an overview of all orders and enable batch processing.

_Actions_: Search by customer name or phone, filter by order status, sort by date or status, select individual or multiple orders, change order status, open order details.

_Outcome_: Merchant gains real-time visibility into order flow and can process orders efficiently.

#v(0.6em)

*Screen 4, Order Detail*

#screenshot-placeholder("Order detail slide-over panel — product list, customer info, risk flags, call log timeline, status actions")

_Goal_: Display full order information and enable detailed processing actions.

_Actions_: View customer details, review ordered products and totals, log call attempts (Answered, No Answer, Wrong Number, Refused), update order status, add admin notes, dispatch to courier.

_Outcome_: Order is processed from creation through to delivery dispatch, with a complete audit trail.

==== Flow 3, Merchant Store Setup (Web + Mobile)

*Goal*: Create a store, add products, customize the storefront appearance, and configure delivery and billing settings.

#figure(
  image("../figures/ch3-flow-store-setup.png", width: 75%),
  caption: "Store Setup Flow — Onboarding, Dashboard, Editor, Settings, Billing",
)

*Screen 5, Store Editor*

#screenshot-placeholder("Editor page — live storefront preview with product grid, customizable navbar, hero section, and toolbar")

_Goal_: Allow merchants to manage products and customize their storefront appearance.

_Actions_: Add new products (name, price, images, variants), edit existing products, archive or delete products, customize the navbar (logo, colors), edit the hero section (title, CTA, background image), preview changes in real time.

_Outcome_: Storefront is populated with products and visually customized to match the merchant's brand.

#v(0.6em)

*Screen 6, Settings Dialog*

#screenshot-placeholder("Settings modal — tab navigation (Delivery Pricing, Courier, Store Info, Billing, Teams, Notifications, Profile)")

_Goal_: Centralize all store configuration in a single interface.

_Actions_: Configure zone-based delivery pricing, connect courier API credentials (Yalidine, ZR Express), update store name and SEO metadata, manage subscription and billing, invite and manage team members, set notification preferences.

_Outcome_: Store is fully configured and operational. Settings persist across sessions and apply immediately.

=== Web Screen Catalog

==== Auth and Onboarding

*Onboarding Page (`/oboarding`)*

#screenshot-placeholder("Onboarding flow — multi-step questionnaire with radio options and progress indicator")

A four-step pre-signup questionnaire that collects context about the merchant's business before they create an account. Answers are stored and used to personalize the setup experience. After completion, a Clerk sign-up overlay is presented.

#v(0.6em)

*Sign-In (Clerk Modal)*

#screenshot-placeholder("Clerk-hosted sign-in modal with Google OAuth button, appearing as overlay on onboarding page")

Google OAuth is the only sign-in method. The modal is presented after the onboarding questionnaire (for new users) or when accessing a protected route without authentication.

==== Dashboard

*Store List Dashboard (`/`)*

#screenshot-placeholder("Dashboard — grid of store cards with name, slug, subscription badge, and pending order count")

The landing page after sign-in. Merchants see all stores they have access to. Each card provides a snapshot of the store's status. Tapping a card navigates to the editor for that store.

#v(0.6em)

*Create Store Modal*

#screenshot-placeholder("Create store modal — name input, auto-generated slug preview, logo upload area")

A dialog for creating a new store. The store name auto-generates a URL slug, which can be edited manually. Logo upload uses the Convex file storage system.

==== Public Storefront

*Storefront Page (`/[slug]`)*

#screenshot-placeholder("Full public storefront — hero section with background image, store title, CTA button, product grid, glassmorphic navbar")

The customer-facing storefront. Fully server-side rendered for SEO. Displays the store's branding (hero, navbar) and product catalog. No authentication required.

#v(0.6em)

*Product Detail and Checkout (`/[slug]/product/[productId]`)*

#screenshot-placeholder("Product detail — image carousel, variant selector, quantity control, checkout form, price breakdown")

Combines product display with a full checkout form. Includes order confirmation dialog on successful submission.

==== Merchant, Order Management

*Order List (`/orders/[storeSlug]`)*

#screenshot-placeholder("Order list view — search, filter tabs, sort controls, sortable table, bulk action toolbar")

The primary operational interface. Supports real-time updates via Convex subscriptions. Staff role users see only their assigned orders.

#v(0.6em)

*Order Detail (Slide-over Panel)*

#screenshot-placeholder("Slide-over panel — expanded order info, timeline with call log entries, status actions, courier dispatch options")

Opens as a sheet overlay from the order list. Provides full order context and all processing actions in one place.

==== Merchant, Store Editor

*Editor Page (`/editor/[storeSlug]`)*

#screenshot-placeholder("Editor workspace — live storefront preview, product cards with edit/archive/delete controls, AddProductTile, toolbar with store URL")

The product management and store customization hub. Changes are previewed in real time. Access is restricted to owner and admin roles only.

#v(0.6em)

*Settings Dialog (Modal)*

#screenshot-placeholder("Settings modal — 7 tabs displayed across the top, active tab showing content (e.g.\ Teams tab with member list)")

A comprehensive settings interface organized into 7 tabs. Unsaved changes trigger a confirmation dialog before closing.

==== Merchant, Analytics

*Analytics Dashboard (`/analytics/[storeSlug]`)*

#screenshot-placeholder("Analytics page — time window selector, KPI cards, trend line chart, wilaya distribution, top products, staff performance")

Business intelligence dashboard providing order trends, customer geography, product performance, and team metrics. Accessible to owner and admin roles only.

==== Utility Pages

*Invite Acceptance (`/invites/[inviteId]`)*

#screenshot-placeholder("Invite page — store name, offered role, Accept Invite button (or Sign In button for unauthenticated users)")

Handles team invitation acceptance. Validates the invite token server-side and redirects the user to the store on success.

#v(0.6em)

*Access Request (`/request-access/[storeSlug]`)*

#screenshot-placeholder("Access request page — store name, Request Access button (or Cancel Request if pending)")

Allows users to request membership to a store they do not currently have access to. Store owners receive the request in their settings panel.

=== Mobile Screen Catalog

==== Auth and Onboarding

*Sign-In Screen (`/auth/sign-in`)*

#screenshot-placeholder("Mobile sign-in — full-bleed background image with Marlon branding, Get Started CTA, returning user link")

The first screen unauthenticated users see. Provides a clear path forward: new users enter the onboarding flow, returning users proceed directly to Google OAuth.

#v(0.6em)

*Onboarding Screen (`/onboarding`)*

#screenshot-placeholder("Mobile onboarding — multi-step questionnaire with radio rows and dot progress indicator")

Mirrors the web onboarding experience. Four questions about the merchant's business, followed by Google OAuth. In-progress answers are saved locally so the user can resume if they leave.

#v(0.6em)

*Profile Screen (`/profile`)*

#screenshot-placeholder("Profile screen — user avatar, display name, email, red Sign Out button")

Displays the authenticated user's information and provides sign-out functionality.

==== Home

*Store List Screen (`/`)*

#screenshot-placeholder("Mobile store list — store cards with name, subscription status badge, pending order count")

The landing screen after authentication. Selecting a store enters the tab-based store interface.

==== Merchant, Orders

*Order List Tab (`(tabs)/orders`)*

#screenshot-placeholder("Mobile order list — paginated FlatList of order cards, search bar, floating action button for new orders")

Paginated order list (25 items per page) with search, status filtering, date presets, and sort controls. Supports bulk selection and batch status updates.

#v(0.6em)

*Order Detail Screen (`/orders/[orderId]`)*

#screenshot-placeholder("Mobile order detail — products, customer info, risk flags, delivery tracking, totals, admin notes, status timeline")

Full order information with all processing actions: status changes, call logging, courier dispatch, tracking updates. Also handles locked order state with an unlock flow.

==== Merchant, Products

*Product Catalog Tab (`(tabs)/products`)*

#screenshot-placeholder("Mobile product catalog — FlatList with image, name, price, status indicator, filter tabs, search bar")

Product inventory view with filtering and search. Tapping a product navigates to its detail screen.

#v(0.6em)

*Product Detail Screen (`/products/[productId]`)*

#screenshot-placeholder("Mobile product detail — image carousel, product info, variant list, archive/delete actions")

Read-only product view with options to edit, archive, or delete.

#v(0.6em)

*New Product Screen (`/products/new`)*

#screenshot-placeholder("Mobile new product form — image picker grid, name/price fields, variant manager, save button")

Full product creation form with image upload, pricing, variant management, and visibility settings.

#v(0.6em)

*Edit Product Screen (`/products/[productId]/edit`)*

#screenshot-placeholder("Mobile edit product form — pre-filled ProductFormFields with image management, pricing, variants")

Same form layout as new product, pre-populated with existing data. Changes are saved via a Convex mutation.

==== Merchant, Analytics

*Analytics Tab (`(tabs)/analytics`)*

#screenshot-placeholder("Mobile analytics — time window selector, KPI cards, order trend chart, Algeria map, top products/wilayas/staff")

Mobile-optimized analytics dashboard. Includes an interactive Algeria map for geographic order distribution and a zero-orders checklist for new stores.

==== Merchant, Storefront Editor

*Editor Tab (`(tabs)/editor`)*

#screenshot-placeholder("Mobile editor — browser chrome frame with live storefront preview, popover sheets for editing navbar/hero/product")

Live storefront preview with inline editing. Tapping sections of the preview opens popover sheets with relevant editing controls.

==== Merchant, Settings

*Settings Menu Tab (`(tabs)/settings`)*

#screenshot-placeholder("Mobile settings menu — grouped card list: Store (Info, Delivery, Integration, Billing), Team (Teams), Account (Notifications, Profile)")

Navigation hub for all settings sub-screens. Options are grouped by category and filtered by user role.

#v(0.6em)

*Store Info Settings (`/settings/store-info`)*

#screenshot-placeholder("Store info settings — name, description, phone, address fields, SEO section, slug display, red Delete Store button")

Manages store identity and SEO metadata. Includes permanent store deletion with confirmation.

#v(0.6em)

*Delivery Pricing Settings (`/settings/delivery`)*

#screenshot-placeholder("Delivery pricing — scrollable list of 69 Algerian wilayas with home/stopdesk pricing inputs, sync from courier button")

Per-wilaya delivery cost configuration. Supports bulk sync from connected courier provider tariffs.

#v(0.6em)

*Delivery Integration Settings (`/settings/integration`)*

#screenshot-placeholder("Delivery integration — courier provider list (Yalidine, ZR Express) with credential inputs and a connection-check button")

Manages API credentials for each delivery provider. Uses write-only input fields (credentials confirmed by status indicator, never returned to the UI).

#v(0.6em)

*Billing Settings (`/settings/billing`)*

#screenshot-placeholder("Billing settings — current plan (Free/Pro), daily usage bar, subscription status, Polar management link")

Displays current subscription status, order cap usage, and provides access to Polar-hosted subscription management.

#v(0.6em)

*Team Settings (`/settings/teams`)*

#screenshot-placeholder("Team settings — tabbed interface with Members, Requests, Invites, Activity, Permissions tabs, member list with avatars and roles")

Full team management with five sub-tabs. Supports inviting members by email or by searching existing users, managing pending requests, and reviewing activity logs.

#v(0.6em)

*Notifications Settings (`/settings/notifications`)*

#screenshot-placeholder("Notifications settings — toggleable notification events (new order, confirmed, cancelled, COD collected, COD returned)")

Per-user push notification preferences. Five event types can be individually toggled.

#v(0.6em)

*Profile Settings (`/settings/profile`)*

#screenshot-placeholder("Profile settings — display name field, sign-out button, red delete account button with confirmation")

User profile management with display name editing, sign-out, and account deletion.

== Conclusion

This chapter documented the architecture of the Marlon platform across the frontend, backend, authentication, delivery, billing, mobile, security, and deployment layers.

#v(0.6em)

The architecture follows three consistent priorities. Operational complexity is reduced by delegating infrastructure to managed services, Vercel, Convex Cloud, Clerk, Polar, and Chargily Pay each replace a category of self-managed infrastructure. Type consistency is enforced through end-to-end TypeScript, from the database schema to the client. Security is enforced server-side at the function level, not through UI gating or perimeter controls.

#v(0.6em)

The primary architectural risk is vendor lock-in to Convex, a proprietary platform with no self-hosting option. This risk is accepted because the backend functions are written in standard TypeScript, only the database access layer would need replacement in a migration. The productivity gains from Convex's integrated model outweigh this risk at the current project stage.

#v(0.6em)

The system is deployed and operational without dedicated infrastructure support. Keeping operations lightweight was a design requirement, and the architectural choices described in this chapter were made to satisfy it.
