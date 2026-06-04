// Chapter 2 - System Design

= System Design

== Introduction

This chapter specifies Marlon through three linked layers: user experience research establishing who the users are and what they need, product requirements formalizing those needs into a prioritized capability list, and information system modeling giving that specification structural form through UML artifacts. Together they form the blueprint from which the architecture and implementation in Chapter 3 were derived.

== User Experience

=== Research

Marlon's UX design was grounded in exploratory research with the target user population. We conducted semi-structured interviews with 12 active social commerce merchants in Algeria, each currently selling through Instagram or Facebook and processing at least 10 orders per week. Sessions lasted 45 to 60 minutes and used inductive thematic coding to identify recurring workflow patterns across participants. The discussion guide used in these sessions is reproduced in Section 2.2.2.

Thematic coding produced three recurring patterns. First, *order management fragmentation*: every participant operated across at least three disconnected tools -a messaging inbox for receiving orders, a notebook or spreadsheet for tracking them, and a carrier portal for creating shipments. No single surface held the full picture. Second, *mobile-only operation*: all 12 participants conducted their entire business from a smartphone; none used a desktop or laptop for daily operations. Third, *setup abandonment*: eight of the 12 had attempted to adopt an existing platform (Shopify, a custom site, or a SaaS tool) and stopped before going live, citing complexity and configuration overhead as the blocking factor.

These three patterns produced the design principles that governed every interface decision in Marlon:

*Simplicity over completeness.* Every screen exposes only what a merchant needs for the task at hand. A merchant opening Marlon for the first time should complete their first task without reading anything.

*Mobile-first without compromise.* Every feature was designed for a small screen before a large one. The mobile application is not a reduced version of the web platform. It is the primary interface, with full feature parity and a layout optimized for one-handed use.

*Zero learning curve onboarding.* A merchant should reach their first meaningful action (a live store, a published product, a received order) within minutes of signing up, with no documentation, no tutorial, and no support request required.

=== Discussion Guide

The following questions framed our informal conversations with merchants and were used as discussion prompts rather than as a formal interview instrument.

+ Walk me through how you handle an order today, from the moment a customer messages you to the moment it ships.
+ How many orders do you process in a day? How many do you lose track of?
+ Have you tried any tool to manage this before? What made you stop using it?
+ How do you currently create shipments with your delivery provider?
+ What would make you trust a new tool enough to run your real business on it?
+ What does a bad day look like operationally? What breaks, and what does it cost you?
+ If you could remove one thing from your daily workflow, what would it be?

=== User Personas

The personas below are composite profiles synthesized from the user research described in Section 2.2.1. Each represents a distinct merchant situation that shaped the product's feature priorities and design decisions.

==== Persona 1 - Selling Through Direct Messages

#table(
  columns: (3cm, 1fr),
  align: left,
  [*Name*],     [Serin, 26],
  [*Location*], [Boumerdes],
  [*Activity*], [Cosmetics and skincare reseller],
)

#v(0.5em)

Serin has been selling cosmetics through Instagram for two years. Every order comes in as a Direct Message: the customer asks about a product, Serin replies with the price, the customer sends their address in the chat, and Serin writes it down in a notebook to call them later. At 20 orders a day, this is no longer manageable. She misses messages, forgets call-backs, and re-enters customer data into Yalidine's portal one field at a time for every shipment. Her business works, but her tools do not scale with it.

*Goals*

- A real storefront link she can share in her Instagram bio to replace the DM flow
- All orders in one place with their status, so nothing falls through
- Dispatch to Yalidine without retyping data she already received from the customer
- Start without paying anything until her volume makes the cost obvious

*Frustrations*

- Customers hesitate to order through Direct Messages because it feels informal
- Tracking 20 orders in a notebook means missed confirmations and unhappy customers
- Every shipment requires opening Yalidine's portal and re-entering data she already has
- She has started setting up a proper store twice and abandoned it both times

*How Marlon solves this*

Serin creates a store in minutes and shares the link in her Instagram bio. Orders arrive in a real-time dashboard. She confirms them by phone, logs the outcome on the order, and dispatches to Yalidine in one click. The first five orders per day cost nothing. She subscribes only when her daily volume makes the 2,000 DA/month fee obvious.

#v(0.4em)
#line(length: 100%, stroke: 0.4pt)
#v(0.4em)

==== Persona 2 - Paid a Developer to Build a Store

#table(
  columns: (3cm, 1fr),
  align: left,
  [*Name*],     [Bilal, 28],
  [*Location*], [Annaba],
  [*Activity*], [Sports equipment and clothing],
)

#v(0.5em)

Bilal invested 80,000 DA to have a developer build him a custom online store. It works, but it is a dependency he did not anticipate. Every time he needs to add a product, change a price, or fix a broken page, he has to call his developer and wait. He cannot update anything himself, there is no mobile interface, and the delivery integration his developer promised was never finished. He is paying a maintenance cost every month for a tool he cannot operate independently.

*Goals*

- Full control over his store without calling a developer for every change
- Update products, prices, and delivery settings from his phone
- A delivery integration that actually works with Yalidine, not a half-built one
- Stop paying for maintenance on something he cannot manage himself

*Frustrations*

- Cannot add or update products without going through his developer
- No mobile access to his store at all
- Delivery integration was promised and never delivered
- The 80,000 DA spent is a sunk cost on a tool he does not fully control

*How Marlon solves this*

Bilal creates a new store on Marlon, imports his products, and configures his Yalidine integration himself in under an hour. He manages everything from his phone. No developer, no maintenance cost, no dependency. When he needs to change something, he changes it himself.

#v(0.4em)
#line(length: 100%, stroke: 0.4pt)
#v(0.4em)

==== Persona 3 - Tried an International CMS Platform

#table(
  columns: (3cm, 1fr),
  align: left,
  [*Name*],     [Jalil, 30],
  [*Location*], [Oran],
  [*Activity*], [Cooking tools and restaurant equipment],
)

#v(0.5em)

Jalil tried Shopify after seeing it recommended in an e-commerce group. He spent a weekend setting it up. Then he discovered that Algerian card payment processing does not work on the platform, that Yalidine and ZR Express are not integrated, and that the COD checkout requires a third-party plugin that costs extra. He was paying \$29 per month for a store that could not complete a single transaction in his market. He canceled after two months.

*Goals*

- A store that works for cash on delivery without plugins or workarounds
- Native integration with local carriers, not a manual portal every time
- A pricing model that reflects his market, not a dollar-denominated subscription
- Launch without weeks of configuration before serving a single customer

*Frustrations*

- Shopify's card payment infrastructure does not function in Algeria
- COD support required an extra plugin with its own configuration and cost
- Yalidine and ZR Express have no official integration on any international platform
- Spent \$58 and two weekends on a store that never processed a real order

*How Marlon solves this*

Jalil creates a Marlon store and starts accepting COD orders on day one. The checkout is built around cash on delivery. Yalidine and ZR Express are integrated natively. The monthly fee is 2,000 DA, not \$29. Everything he could not get from Shopify is the default on Marlon.

=== User Stories

==== Actor: Solo Merchant (Store Owner)

#figure(
  table(
    columns: (1.5cm, 1fr),
    align: left,
    table.header([*\#*], [*User Story*]),
    [US-01], [As a merchant, I want to create a store with a name and URL slug, so that I have a real, shareable storefront -not a DM thread.],
    [US-02], [As a merchant, I want to add products with images, variants, and pricing, so that customers can self-serve instead of asking me for every detail.],
    [US-03], [As a merchant, I want to set delivery fees by wilaya, so that pricing is transparent at checkout and I stop losing orders to surprise costs at delivery.],
    [US-04], [As a merchant, I want to see new orders in real time without refreshing the page, so that I respond to demand as it happens, not hours later.],
    [US-05], [As a merchant, I want to move an order from "pending" to "confirmed" after calling the customer, so that my team has a single source of truth on what is ready to ship.],
    [US-06], [As a merchant, I want to log call attempts on an order, so that every contact attempt is on record and no one can claim an order was ignored.],
    [US-07], [As a merchant, I want to dispatch a shipment to Yalidine or ZR Express directly from the order, so that fulfillment takes one click instead of a separate portal session.],
    [US-08], [As a merchant, I want to see which orders are masked due to the daily free limit, so that I understand exactly what I am getting before I pay anything.],
    [US-09], [As a merchant, I want to customize my storefront's navbar and hero section, so that my store carries my brand and not a generic template.],
    [US-10], [As a merchant, I want to unlock unlimited orders for 2,000 DA/month, so that I can scale without the free tier becoming a ceiling on my revenue.],
  ),
  caption: [User stories -Solo Merchant],
  kind: table,
)

==== Actor: End Customer

#figure(
  table(
    columns: (1.5cm, 1fr),
    align: left,
    table.header([*\#*], [*User Story*]),
    [US-14], [As a customer, I want to browse a product catalog without creating an account, so that I can shop immediately -the same friction I expect from a DM, but with a real storefront.],
    [US-15], [As a customer, I want to select product variants and add items to a cart, so that I order exactly what I want without back-and-forth messages over size or color.],
    [US-16], [As a customer, I want to enter my name, phone, wilaya, and commune at checkout -nothing else -so that placing an order takes under a minute.],
    [US-17], [As a customer, I want to receive an order confirmation with a reference number immediately after submitting, so that I have proof the order exists before the merchant calls me.],
  ),
  caption: [User stories -End Customer],
  kind: table,
)

==== Actor: Store Admin / Staff

#figure(
  table(
    columns: (1.5cm, 1fr),
    align: left,
    table.header([*\#*], [*User Story*]),
    [US-11], [As a staff member, I want to update order statuses and log call notes under my own account, so that every action is traceable to me -not to a shared login.],
    [US-12], [As an admin, I want to invite team members by email and assign scoped roles, so that access is earned, not handed out as a full credential.],
    [US-13], [As an admin, I want to configure delivery integration credentials once, so that the team can dispatch shipments without ever seeing the underlying API keys.],
  ),
  caption: [User stories -Store Admin / Staff],
  kind: table,
)


== Product Requirements

=== Functional Requirements

Priority is marked as *Must* (system is unusable without it) or *Nice* (high value, ships in v1, not a blocker).

==== Store & Storefront

A merchant's entire public presence lives here -from the URL they share in their Instagram bio to the checkout form their customers complete. This domain is the entry point for every other requirement.

#figure(
  table(
    columns: (1.5cm, 1fr, 1.5cm),
    align: left,
    table.header([*ID*], [*Requirement*], [*Priority*]),
    [FR-01], [Users can register and sign in via email or OAuth.], [Must],
    [FR-02], [An authenticated user can create one or more stores.], [Must],
    [FR-03], [Each store has a unique URL slug that serves as its public address.], [Must],
    [FR-04], [Merchants can create products with title, description, price, images, and variants.], [Must],
    [FR-05], [Merchants can configure per-wilaya delivery pricing across all 69 wilayas.], [Must],
    [FR-06], [Each store has a live public storefront at `/[slug]`, server-side rendered.], [Must],
    [FR-07], [The storefront displays a product catalog with variant selection and add-to-cart.], [Must],
    [FR-08], [Checkout requires only name, phone, wilaya, and commune -no account creation.], [Must],
    [FR-24], [Merchants can customize the storefront navbar and hero section.], [Nice],
  ),
  caption: [Functional requirements -Store & Storefront],
  kind: table,
)

==== Orders

Order management is the daily surface merchants live in. Every interaction from the moment a customer submits to the moment a parcel ships runs through this domain.

#figure(
  table(
    columns: (1.5cm, 1fr, 1.5cm),
    align: left,
    table.header([*ID*], [*Requirement*], [*Priority*]),
    [FR-09], [Every submitted order is recorded and an immediate confirmation is returned to the customer.], [Must],
    [FR-10], [New orders appear in the merchant dashboard in real time, without a page refresh.], [Must],
    [FR-15], [Merchants can move orders through a defined lifecycle: pending → confirmed → dispatched → delivered.], [Must],
    [FR-16], [Merchants can log call attempts and attach notes to any order.], [Must],
    [FR-28], [Every order status change is recorded in an append-only audit trail.], [Must],
  ),
  caption: [Functional requirements -Orders],
  kind: table,
)

==== Billing & Free Tier

The freemium model serves as the primary acquisition mechanism. Merchants use Marlon with real volume before committing to a paid plan -the daily cap surfaces the upgrade decision at the point where value is already demonstrated.

#figure(
  table(
    columns: (1.5cm, 1fr, 1.5cm),
    align: left,
    table.header([*ID*], [*Requirement*], [*Priority*]),
    [FR-11], [Free tier stores are capped at 5 orders per day.], [Must],
    [FR-12], [Orders above the cap are accepted and recorded, but their data is masked in the dashboard.], [Must],
    [FR-13], [The daily order counter resets at 00:00 Africa/Algiers timezone.], [Must],
    [FR-14], [Masked overflow records are permanently deleted after 5 days if the store has not been unlocked.], [Must],
    [FR-22], [The system processes webhook events from Polar and Chargily Pay to activate store subscriptions.], [Must],
    [FR-23], [Webhook signatures (Polar HMAC-SHA256 and Chargily Pay HMAC-SHA256) are verified before any payment event is processed.], [Must],
  ),
  caption: [Functional requirements -Billing & Free Tier],
  kind: table,
)

==== Team & Access

A merchant who grows hires staff. A staff member who has their employer's login credentials is an audit and trust problem. This domain exists to make delegation safe.

#figure(
  table(
    columns: (1.5cm, 1fr, 1.5cm),
    align: left,
    table.header([*ID*], [*Requirement*], [*Priority*]),
    [FR-17], [The system enforces three roles: owner, admin, and staff -with server-side scope enforcement.], [Must],
    [FR-18], [Store owners can invite team members by email and assign roles.], [Nice],
    [FR-27], [Staff can request access to a store; admins approve or reject.], [Nice],
    [FR-29], [All team actions are recorded in a per-store activity log.], [Nice],
  ),
  caption: [Functional requirements -Team & Access],
  kind: table,
)

==== Integrations & Dispatch

Manually re-entering customer data into a carrier portal is the single most cited operational frustration among Algerian merchants. One-click dispatch is not a convenience feature -it is the reason Serin stops maintaining two parallel systems.

#figure(
  table(
    columns: (1.5cm, 1fr, 1.5cm),
    align: left,
    table.header([*ID*], [*Requirement*], [*Priority*]),
    [FR-19], [Each store can configure its own delivery integration with ZR Express or Yalidine.], [Nice],
    [FR-20], [Delivery credentials (ZR Express and Yalidine API keys) are encrypted server-side per store, scoped to that store only, and never included in any client-facing API response.], [Must],
    [FR-21], [Merchants can dispatch a shipment to ZR Express or Yalidine in one click from the order view.], [Nice],
    [FR-25], [A mobile companion app (React Native/Expo) supports order management on the go.], [Nice],
    [FR-26], [The mobile app delivers push notifications for new orders.], [Nice],
    [FR-31], [The mobile app presents a 4-question pre-signup onboarding questionnaire to new users; answers are persisted to the user record after authentication.], [Nice],
  ),
  caption: [Functional requirements -Integrations & Dispatch],
  kind: table,
)

==== Analysis & Reports

Store performance visibility gives merchants the data they need to make operational decisions -which products to promote, when demand peaks, and how delivery costs affect margins.

#figure(
  table(
    columns: (1.5cm, 1fr, 1.5cm),
    align: left,
    table.header([*ID*], [*Requirement*], [*Priority*]),
    [FR-30], [Store owners and admins can view dashboard statistics including order volume trends, conversion rate, popular products, and revenue summary.], [Nice],
  ),
  caption: [Functional requirements -Analysis & Reports],
  kind: table,
)

=== Non-Functional Requirements

These are the constraints that determine whether merchants can trust Marlon with their business -not just use it.

#figure(
  table(
    columns: (1.5cm, 1fr, 1.5cm),
    align: left,
    table.header([*ID*], [*Requirement*], [*Priority*]),
    [NFR-01], [Store data is fully isolated between merchants -one account can never see another's.], [Must],
    [NFR-02], [The entire platform is operable without any technical knowledge from the merchant.], [Must],
    [NFR-03], [Public storefronts are server-side rendered so they are discoverable and indexable by search engines.], [Must],
    [NFR-04], [New orders appear in the merchant dashboard within 1 second of submission; all pages must be usable on a 4G mobile connection.], [Must],
    [NFR-05], [All security-sensitive data is securely encrypted on the server and never returned to the browser.], [Must],
    [NFR-06], [All calls to delivery provider APIs originate from server functions -never from the browser.], [Must],
    [NFR-07], [Webhook handlers are idempotent -the same payment event cannot be processed twice.], [Must],
    [NFR-08], [The platform fails gracefully during delivery provider outages -dispatch errors are surfaced, nothing is lost.], [Nice],
    [NFR-09], [The architecture supports unlimited stores per account without structural changes.], [Nice],
    [NFR-10], [A customer can complete checkout within 3 page loads.], [Nice],
    [NFR-11], [All authentication is handled by Clerk -no custom password storage, no session management.], [Must],
    [NFR-12], [Concurrent order submissions do not produce race conditions on the daily cap counter.], [Must],
  ),
  caption: [Non-functional requirements],
  kind: table,
)

=== Out of Scope

The following are not features Marlon is designed to support at any stage. They represent product-level exclusions, not deferred roadmap items.

- *Plugin or extension marketplace.* Marlon does not allow third-party code to be installed into stores. The platform manages its own feature set rather than outsourcing it to an uncontrolled ecosystem.
- *Theme marketplace.* Marlon is not a platform for selling or distributing storefront themes. Visual customization is built into the product.
- *Built-in card payment processing.* Marlon is designed around cash on delivery as the primary transaction model. It does not aim to be a card payment gateway for Algerian merchants.
- *Marlon as a shared marketplace.* Every store on Marlon is an independent storefront owned by one merchant. Marlon is the infrastructure, not the destination. There is no shared catalog, no Marlon-branded marketplace, and no competing listings between merchants.

== Information System Modeling

The models in this section are organized to cover Marlon from six complementary viewpoints: actors (who interacts with the platform), use cases (what each actor accomplishes), sequence diagrams (how key flows cross the presentation, application, and external service layers), a state machine (the legal transitions of an order), a class diagram (the logical data model), and an entity-relationship diagram (the database schema). Each viewpoint was chosen because it exposes a different class of design inconsistency: the actor model catches scope errors, the sequences validate that the use cases are actually implementable, and the data models expose missing entities or relationships that requirements alone do not reveal.

=== Actors

The Marlon system has three human actors and one system actor representing the platform itself for automated behaviors.

#figure(
  table(
    columns: (3.5cm, 1fr),
    align: left,
    table.header([*Actor*], [*Description*]),
    [*Store Owner / Admin*], [The merchant who created the store (Owner) or a trusted team member with elevated access (Admin). Both can manage all store settings, products, orders, and team members. The Owner holds the unique ability to delete the store and transfer ownership to another member; the Admin role exists specifically to allow ownership transfer without granting deletion rights.],
    [*Store Staff*],         [A team member with operational access; can process orders and log call attempts.],
    [*End Customer*],        [A shopper who visits the public storefront; no authentication required.],
    [*Platform*],            [The system itself; executes automated workflows such as payment processing and scheduled expiry.],
  ),
  caption: [System actors],
  kind: table,
)

=== Use Case Modeling

A use case diagram provides a graphical representation of the system's functional scope and the interactions between actors and the system. Each use case describes a meaningful outcome delivered to a specific actor. This section uses the following diagram elements:

- *Actor* -an external entity that interacts with the system to perform one or more tasks. Represented as a stick figure.
- *Use Case* -a functional interaction between an actor and the system that produces a measurable result. Represented as an ellipse.
- *Include relationship (`<<include>>`)* -a mandatory inclusion of one use case within another; the base use case always triggers the included one.
- *Extend relationship (`<<extend>>`)* -an optional or conditional extension of a base use case; added behavior occurs only under specific circumstances.

Where a use case is shared by multiple actors, it appears as a duplicated ellipse connected independently to each actor. This subsection is organized in three parts: a *General Use Case Diagram* presenting a domain-level overview, a set of *Detailed Use Case Diagrams* -one per functional domain -and *Use Case Descriptions* specifying each use case's objective, preconditions, main scenario, alternative scenario, and postconditions.

==== General Use Case Diagram

#figure(
  image("../figures/ch2-uc-general.png", height: 16cm),
  caption: "General Use Case Diagram",
)

==== Store Management

The foundation. A merchant cannot go live without completing at least UC1, UC4, and UC5.

#figure(
  image("../figures/ch2-uc-store-mgmt.png", height: 14cm),
  caption: "Store Management Use Case Diagram",
)

#v(0.3em)

*UC1 - Create Store* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor enters a store name and URL slug; system creates the store and redirects to the store editor.

*UC2 - Edit Store Settings* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor modifies store name or settings; system saves and reflects the changes immediately.

*UC3 - Customize Storefront* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor edits the navbar and hero section; system updates the public storefront appearance for all visitors.

*UC4 - Manage Products* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor creates or edits a product with title, price, variants, and images; system saves it and makes it visible on the storefront.

*UC5 - Configure Delivery Pricing* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor sets a per-wilaya delivery fee; system applies it at checkout for customers selecting that wilaya.

*UC6 - Connect Delivery Integration* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor enters ZR Express or Yalidine credentials; system securely stores them and confirms the connection.

==== Team and Access

The controls that make delegation safe.

#figure(
  image("../figures/ch2-uc-team.png", width: 100%),
  caption: "Team and Access Use Case Diagram",
)

#v(0.3em)

*UC7 - Invite Team Member* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor enters an email and selects a role; system sends the invitation and creates a pending membership record.

*UC8 - Approve Access Request* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor reviews a pending access request and approves it; system creates a staff membership for that member.

*UC9 - Assign Role* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor changes a team member's role; system updates their permissions immediately.

*UC20 - Request Store Access* #h(0.3em) _(Store Staff)_ #h(0.5em) Staff member submits an access request with a reason; system forwards it to the admin for review.

==== Order Operations

The daily surface. Everything from order arrival to parcel dispatch.

#figure(
  image("../figures/ch2-uc-orders.png", width: 100%),
  caption: "Order Operations Use Case Diagram",
)

#v(0.3em)

*UC10 - Process Orders* #h(0.3em) _(Store Owner / Admin, Store Staff)_ #h(0.5em) Actor views real-time orders and transitions each one through the status lifecycle; system records every transition as an audit event.

*UC11 - Log Call Attempt* #h(0.3em) _(Store Owner / Admin, Store Staff)_ #h(0.5em) Actor logs a customer call with notes and outcome on the order; system appends the entry to the order timeline.

*UC12 - Dispatch Shipment* #h(0.3em) _(Store Owner / Admin, Store Staff)_ #h(0.5em) Actor clicks dispatch on a confirmed order; system sends the order data to the carrier API and attaches the returned tracking number to the order.

==== Public Storefront

No account, no card, no friction.

#figure(
  image("../figures/ch2-uc-storefront.png", width: 100%),
  caption: "Public Storefront Use Case Diagram",
)

#v(0.3em)

*UC15 - Browse Product Catalog* #h(0.3em) _(End Customer)_ #h(0.5em) Customer visits the store URL; system renders the full product catalog with variants and prices.

*UC16 - Add to Cart* #h(0.3em) _(End Customer)_ #h(0.5em) Customer selects a product variant and quantity; system adds the item to the cart.

*UC17 - Submit COD Order* #h(0.3em) _(End Customer)_ #h(0.5em) Customer enters name, phone, wilaya, and commune; system records the order and returns a reference number confirmation.

==== Analysis and Reports

#figure(
  image("../figures/ch2-uc-reports.png", width: 100%),
  caption: "Analysis and Reports Use Case Diagram",
)

#v(0.3em)

*UC21 - View Dashboard Statistics* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor opens the analytics dashboard; system renders order volume, conversion rate, top products, and revenue summary.

==== Billing

The mechanic that converts free-tier merchants into paying ones.

#figure(
  image("../figures/ch2-uc-billing.png", height: 12cm),
  caption: "Billing Use Case Diagram",
)

#v(0.3em)

*UC13 - Unlock Store Subscription* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor completes payment; system verifies the signature, activates the store, and unmasks all overflow orders.

*UC14 - Process Payment Event* #h(0.3em) _(Platform)_ #h(0.5em) System receives a webhook event, verifies its signature, and updates the store billing state to active.

*UC18 - Manage Multiple Stores* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor opens their store list, views key metrics for each store, and navigates into any one of them.

*UC19 - Accept Store Invitation* #h(0.3em) _(Store Owner / Admin)_ #h(0.5em) Actor accepts a pending invitation; system creates an admin membership for them in that store.

=== Sequence Diagrams

The following sequence diagrams describe the nine core interaction flows in the Marlon platform. Each diagram is validated against the actual `convex/` source files and covers one consolidated flow combining related sequences. All diagrams represent fully implemented features.

==== Sequence 1 -Merchant Authentication, RBAC & Profile Management

_Purpose:_ Show the complete user identity lifecycle -Clerk-driven authentication, Convex role-based access control, and profile settings updates.

_Actors:_ Merchant Browser, Clerk, Convex, Next.js

#page(flipped: true)[
  #figure(
    rotate(90deg, reflow: true, image("../figures/ch2-seq-1.png", height: 20cm)),
    caption: "Sequence 1 - Merchant Authentication, RBAC & Profile Management",
  )
]

==== Sequence 2 -Storefront Browsing, COD Order Submission & Push Notification

_Purpose:_ Model the complete customer buying journey -from visiting a public storefront to receiving an order confirmation, including cap enforcement, rate limiting, idempotency, and push notification trigger.

_Actors:_ Customer Browser, Next.js, Convex, Mobile App (Expo Push)

#page(flipped: true)[
  #figure(
    rotate(90deg, reflow: true, image("../figures/ch2-seq-2.png", height: 20cm)),
    caption: "Sequence 2 - Storefront Browsing, COD Order Submission & Push Notification",
  )
]

==== Sequence 3 -Delivery Credential Encryption & Shipment Dispatch

_Purpose:_ Model the two-part delivery flow -securely saving provider credentials and dispatching an order to the carrier.

_Actors:_ Merchant Browser, Convex, Delivery API (ZR Express / Yalidine)

#page(flipped: true)[
  #figure(
    rotate(90deg, reflow: true, image("../figures/ch2-seq-3.png", width: 100%)),
    caption: "Sequence 3 - Delivery Credential Encryption & Shipment Dispatch",
  )
]

==== Sequence 4 -Store Unlock via Polar / Chargily Pay & Subscription Expiry Cron

_Purpose:_ Model the billing lifecycle -two parallel unlock paths (Polar for international cards, Chargily Pay for Algerian CIB/EDAHABIA) sharing the same intent-webhook-activation pipeline, plus the scheduled expiry cron.

_Actors:_ Merchant Browser, Next.js, Polar, Chargily Pay, Convex

#page(flipped: true)[
  #figure(
    rotate(90deg, reflow: true, image("../figures/ch2-seq-4.png", height: 20cm)),
    caption: "Sequence 4 - Store Unlock via Polar / Chargily Pay & Subscription Expiry Cron",
  )
]

==== Sequence 5 -Staff Order Operations: Status, Audit, Bulk & COD Reconciliation

_Purpose:_ Show the full order operations surface -single status transitions, assignment, timeline audit trail, bulk operations, and COD payment reconciliation.

_Actors:_ Merchant Browser, Convex

#page(flipped: true)[
  #figure(
    rotate(90deg, reflow: true, image("../figures/ch2-seq-5.png", height: 20cm)),
    caption: "Sequence 5 - Staff Order Operations: Status, Audit, Bulk & COD Reconciliation",
  )
]

==== Sequence 6 -Team Lifecycle: Invite, Request, Approve & Accept

_Purpose:_ Model the complete team member onboarding lifecycle -owner-initiated invite and staff-initiated access request, plus admin approval and membership creation.

_Actors:_ Owner/Admin Browser, Staff Browser, Convex

#page(flipped: true)[
  #figure(
    rotate(90deg, reflow: true, image("../figures/ch2-seq-6.png", height: 20cm)),
    caption: "Sequence 6 - Team Lifecycle: Invite, Request, Approve & Accept",
  )
]

==== Sequence 7 -Product Creation with Inline Variants

_Purpose:_ Model the product creation flow -including validation, inline variant storage, and read-optimized digest write.

_Actors:_ Merchant Browser, Convex

#page(flipped: true)[
  #figure(
    rotate(90deg, reflow: true, image("../figures/ch2-seq-7.png", height: 20cm)),
    caption: "Sequence 7 - Product Creation with Inline Variants",
  )
]

==== Sequence 8 -Mobile Onboarding: Pre-Signup Questionnaire & Account Creation

_Purpose:_ Model the mobile-only pre-signup flow -a 4-step questionnaire ending with inline Google OAuth and a Convex write that persists answers to the user's profile.

_Actors:_ Mobile App (Expo), AsyncStorage, Clerk, Convex

#page(flipped: true)[
  #figure(
    rotate(90deg, reflow: true, image("../figures/ch2-seq-9.png", height: 20cm)),
    caption: "Sequence 8 - Mobile Onboarding: Pre-Signup Questionnaire & Account Creation",
  )
]

==== State Machine -Order Lifecycle

The order lifecycle defines the valid status transitions an order passes through from submission to delivery. Each transition is initiated by an actor (merchant, staff, or system) and recorded as an append-only timeline event.

#figure(
  image("../figures/ch2-state-order.png", width: 75%),
  caption: "State Machine - Order Lifecycle",
)

#figure(
  table(
    columns: (3.5cm, 1fr),
    align: left,
    table.header([*Status*], [*Meaning*]),
    [`Pending`],        [Order received, awaiting merchant action],
    [`Confirmed`],      [Merchant verified the order with the customer via call],
    [`Dispatched`],     [Sent to carrier; tracking number assigned],
    [`Delivered`],      [Customer received the parcel],
    [`Cancelled`],      [Order voided before dispatch],
    [`Returned`],       [Carrier failed to deliver; parcel returned to sender],
  ),
  caption: [Order lifecycle status descriptions],
  kind: table,
)

=== Class Diagram

The class diagram presents the logical data model of Marlon, derived directly from the Convex schema (28 document types). The model is organized into four domain groups: *Commerce* (storefront, products, order pipeline), *Team & Access* (user identity, role management, team activity), *Billing* (subscription lifecycle, payment processing), and *Delivery* (carrier credential storage, dispatch tracking, analytics).

Several design patterns recur throughout the model: _digest tables_ (ProductDigest, OrderDigest) provide read-optimized denormalized views of primary entities for list rendering; _tenant isolation_ is enforced by a `storeId` field on every store-scoped document; _append-only event tables_ (OrderTimelineEvent, OrderCallEvent, StoreActivityEvent) preserve immutable histories for auditability and debugging; and _encrypted credential storage_ is used for third-party delivery API keys. Note that Convex uses a document model -relationships shown here represent logical references via foreign-key-style IDs, not physical constraint enforcement.

#figure(
  image("../figures/ch2-class.png", width: 100%),
  caption: "Class Diagram - Marlon Data Model (28 document types, 4 domain groups)",
)

=== Entity-Relationship Diagram

The entity-relationship diagram shows the full database schema derived from the same 28-table Convex schema. Relationships are expressed using standard crow's foot notation.

#figure(
  image("../figures/ch2-er.png", width: 100%),
  caption: "Entity-Relationship Diagram - Marlon Database Schema",
)

== Conclusion

This chapter answered three questions -who uses the system, what it must do, and how the pieces fit together -through three linked layers: user research, product requirements, and information system modeling.

#v(0.6em)

Research with 12 Algerian merchants revealed three patterns -order management fragmentation, mobile-only operation, and repeated setup abandonment -that shaped the design principles and the scope of the requirements. The three personas are composites grounded in observed workflows, ensuring every requirement traces to a documented user need. The sample is modest and convenience-recruited; findings should be validated against larger populations as the platform matures.

#v(0.6em)

Those insights were formalized into a ranked backlog of 31 functional and 12 non-functional requirements with an explicit out-of-scope list. Each exclusion -plugin marketplace, theme marketplace, built-in card payment processing, and a shared merchant catalog -was weighed against the v1 target of serving a solo merchant processing roughly 30 daily orders.

#v(0.6em)

The modeling section gave these requirements structural form: 4 actors, 21 use cases across 6 domains, 8 interaction sequences validating critical workflows, a state machine defining the 6-status order lifecycle, a class diagram of 28 document types across 4 domains, and an entity-relationship diagram showing their interconnections. Together these specify who, what, how, legality, and persistence.

#v(0.6em)

Key trade-offs include the digest pattern (read performance at the cost of data redundancy), the platform actor abstraction for payment processing (clean separation but added indirection), and deferring customer accounts and analytics dashboards. Each is a documented decision rather than an omission.

#v(0.6em)

These artifacts are not sequential deliverables but mutually constraining: research shaped requirements, requirements forced precision in the models, and the models exposed gaps fed back into requirements. They collectively form the blueprint for the architecture and implementation in Chapter 3.
