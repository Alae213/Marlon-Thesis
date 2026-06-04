// Chapter 1 - Project Presentation

= Project Presentation

== Introduction

Digital transformation has changed how businesses sell, communicate, and operate. One of its most concrete outcomes is e-commerce, now a standard commercial infrastructure in most economies. Behind any functional online store sits a layer of connected tools: a payment processor, a logistics integration, an order management system. When that layer exists, launching an online business is accessible to nearly anyone. When it does not, the same activity becomes structurally out of reach regardless of how much demand exists.

#v(0.6em)

Algeria has demand. Online buying and selling has become a normal part of daily life, not a novelty. The cultural barrier that once made people reluctant to transact with strangers online has eroded, replaced by a generation that shops through Direct Messages and pays cash at the door without hesitation. The market is ready. The tools are not.

#v(0.6em)

Most Algerian online sellers operate the same way: a social media page, a phone full of unread messages, and a spreadsheet that is always one missed notification behind. At 40 orders a day, a merchant loses two or more hours daily just transferring customer data into a delivery portal, time that produces nothing except avoiding a worse kind of chaos. The natural escape would be a proper platform, but building one from scratch costs between 50,000 and 200,000 DA before the business is even validated. International alternatives like Shopify solve none of this: card payment processing does not exist in Algeria, local carriers are not integrated, and the monthly fee starts at 29 dollars for a tool that cannot complete a single transaction in this market.

#v(0.6em)

The consequence is not just inefficiency. It is a ceiling. Most Algerian online sellers cannot grow past a certain point not because their product fails, but because their tools do.

#v(0.6em)

This thesis presents Marlon, an all-in-one e-commerce tool built specifically for this context. It gives any merchant a complete toolkit: a store builder, an order management system, delivery integrations with local carriers, and team management, all in one place, free to start, and designed to run entirely from a phone. The goal is not to adapt an existing foreign platform to the Algerian market. It is to build from the actual constraints of that market outward.

== Problem Statement

=== The Algerian Digital Commerce Context

Algerian merchants are already selling online. Millions of transactions happen every year through social media, informal storefronts, and messaging apps. This is not a market waiting to be educated about e-commerce. It is a market that has been doing e-commerce without the tools for it. The gap between what merchants are doing and what they could be doing with proper infrastructure is the entire opportunity.

Three structural barriers have kept that gap open, and closing them is exactly what this project addresses.

=== Barrier 1, Setup Cost and Accessibility

Building an e-commerce store from scratch is a technical project, not a business decision. It requires a development team, months of work, hosting infrastructure, and ongoing maintenance, all before a single product is validated in the market. For a merchant testing a product idea, this is not a calculated risk. It is an unreasonable one.

The apparent alternative is an international CMS platform. These tools promise to remove the technical barrier, and in other markets they do. In Algeria they introduce a different problem. A basic functional setup requires the core platform subscription, a COD order management plugin, a wilaya-based address and lead form plugin, and additional configuration work to make these components function together. The combined monthly cost of a minimal viable setup represents a meaningful monthly cost for a small merchant before a single order is placed, with no guarantee the integrations work correctly for the Algerian context. Each plugin is purchased separately, configured independently, and maintained individually. When something breaks, and it does, the merchant is alone with a stack of third-party tools they did not build and cannot diagnose. The setup cost is not just financial. It is the hours spent learning a platform designed for a different market, configuring tools that partially fit, and discovering that the payment infrastructure the entire system depends on does not exist in Algeria.

=== Barrier 2, Order Management in a COD Market

In markets where card payment is standard, order management is simple. A customer pays online, the payment is confirmed automatically, and the order moves to fulfillment without human intervention. The merchant's operational role begins after the transaction is complete.

In Algeria, cash on delivery changes every step of this flow. An order placed online is not a confirmed order. It is a request that requires a phone call to verify the customer's intent, availability, and address before anything can be dispatched. If the customer does not answer, the order enters a hold state. If they confirm, the shipment must be created manually in the local delivery provider's portal: customer name, phone number, wilaya, commune, and order contents entered one field at a time, for every single order. If the delivery fails, the outcome must be recorded, the stock reconciled, and the return tracked. Every step in this flow requires a human decision and a manual action.

This is not a process that social media tools or generic order management systems were designed to handle. Merchants managing this through messaging applications have no order history, no status visibility, and no way to know at any given moment how many orders are confirmed, how many are pending a callback, how many are in transit, and how many have been returned. At low volumes this is manageable with effort. As volume grows, information starts falling through the gaps. Customers who confirmed are forgotten. Returns are not tracked. Delivery outcomes are lost. The operational cost of this disorder is not just time. It is lost revenue from returns that could have been avoided, customers who were never called back, and inventory that is unaccounted for.

=== Barrier 3, Paying Before Proving Value

Every existing platform requires a financial commitment before a merchant has evidence their product sells. A monthly subscription, plugin costs, and setup time are all spent upfront, on a product idea that has not yet generated a single confirmed order. For a merchant just starting out, this is not a minor friction point. It is a reason not to start at all. The risk is real: invest in infrastructure, discover the product has no market, and absorb a loss before revenue ever existed. International CMS platforms compound this with customer support that was not designed for the Algerian context. When a merchant encounters a problem specific to local payment methods or delivery workflows, the support documentation does not cover it and the support team cannot help.

=== Barrier 4, The User Experience of Local Alternatives

Local alternatives to international platforms exist. They address some of the market-specific requirements: COD is supported, local delivery providers are sometimes integrated, and the pricing is more accessible. The problem is the experience of using them.

These platforms were built to solve a functional problem, not to be used. Onboarding requires navigating multi-step forms with no guidance. Creating a product listing involves more fields than necessary with no indication of which matter. Order management dashboards present information in ways that require training to interpret. There is no onboarding flow, no contextual help, and no design logic that reduces the learning curve for a merchant with no technical background. Every action requires more steps than it should. Every screen asks for more information than the task requires. The concept of progressive disclosure, revealing complexity only when needed, is absent. The result is a category of tools that technically exist but practically go unused, because the experience of using them is more frustrating than continuing to manage orders through a messaging application.

User experience is not a cosmetic concern in this context. It is the difference between a merchant adopting a tool and abandoning it after two days. A platform that solves the right problems but cannot be used by the people it targets has not solved anything.

=== Comparative Evaluation of Existing Solutions

The following table evaluates the four categories of solutions currently available to an Algerian merchant against the requirements of the Algerian commercial context.

#let c-good = table.cell.with(fill: rgb("#c8e6c9"))
#let c-warn = table.cell.with(fill: rgb("#fff9c4"))
#let c-bad  = table.cell.with(fill: rgb("#ffcdd2"))

#figure(
  table(
    columns: (1.6fr, 1fr, 1fr, 0.8fr, 1fr),
    align: (left, center, center, center, center),
    table.header(
      [*Requirement*],
      [*International CMS*],
      [*Custom Development*],
      [*Social Commerce*],
      [*Marlon*],
    ),
    [No technical setup required],
      c-bad[No], c-bad[No], c-good[Yes], c-good[Yes],
    [COD as primary checkout method],
      c-bad[No (plugins required)], c-warn[Possible (custom)], c-bad[Manual only], c-good[Yes, native],
    [Algerian delivery integration],
      c-bad[No (plugins required)], c-warn[Custom per provider], c-bad[No], c-good[Yes],
    [Wilaya/commune address model],
      c-bad[No (plugins required)], c-warn[Custom], c-bad[No], c-good[Yes],
    [Real-time order management dashboard],
      c-bad[No], c-warn[Possible], c-bad[No], c-good[Yes],
    [Free tier to validate demand],
      c-bad[No], c-bad[No], c-good[Yes (free)], c-good[Yes (5 orders/day)],
    [Monthly cost (entry level)],
      c-bad[\$60+/month], c-bad[50,000–200,000 DA setup], c-good[Free], c-good[Free forever; 2,000 DA/month to unlock],
    [Team access with roles],
      c-good[Yes], c-warn[Possible], c-bad[No], c-good[Yes],
    [Mobile app for store management],
      c-bad[No], c-warn[Custom], c-bad[No], c-good[Yes],
    [Mobile app for COD order operations],
      c-bad[No], c-warn[Custom], c-bad[No], c-good[Yes],
  ),
  caption: [Comparative evaluation of existing solutions against Algerian market requirements],
  kind: table,
)

The table makes the gap visible. International CMS platforms cover the general requirements but break on the two things that matter most in this market: payment and delivery. Custom development can satisfy every requirement on paper but at a cost and timeline no small merchant can justify before proving their product sells. Social commerce is free and accessible but provides nothing beyond reach: no storefront, no order management, no delivery coordination, no data, no foundation to build on.

Every existing option forces a merchant to choose between what is accessible and what actually works. No option does both. That is the gap Marlon is built to close: a platform that is free to start, requires no technical knowledge, and is designed from the ground up around the constraints of this market, not adapted to them after the fact.

== Market Opportunity

=== The Underserved Segment

The primary segment is any merchant in Algeria selling physical products online. This is not a niche. It is the majority of online commercial activity in the country, currently happening through social media pages with no infrastructure behind it. These merchants are not waiting for e-commerce to arrive. They are already doing it, manually, inefficiently, and at a ceiling they cannot break through without better tools. They share one defining characteristic: they need a solution that works without requiring technical knowledge or a significant upfront investment.

The secondary segment is digital agencies and freelancers who manage online commercial presence for merchant clients. This segment has a multiplier effect that makes it strategically important. A single agency onboarding onto Marlon does not bring one store. It brings every client store they manage, simultaneously. Agencies are also faster to adopt structured tools because they feel the operational cost of informal selling more acutely than individual merchants do.

Both segments exist right now, at scale, with no adequate solution serving them.

=== Market Timing

The opportunity is not just that the market is underserved. It is that the conditions to serve it properly have only recently aligned.

Domestic delivery providers have reached full national coverage across all 69 wilayas and have built API-accessible shipment management systems. The physical infrastructure for e-commerce, the last-mile delivery layer that took years to develop, now exists and is programmatically accessible. Two years ago building a platform with native delivery integration was harder. Today it is a technical decision, not an infrastructure problem.

At the same time, the engineering cost of building a multi-tenant SaaS platform has dropped significantly. Modern backend infrastructure, managed authentication services, and mature frontend frameworks mean a small development team can ship a production-ready platform that would have required a much larger team and budget five years ago. The barrier to building this has never been lower.

The third condition is merchant readiness. A generation of sellers has been running their business through Facebook and Instagram for several years. They have hit the ceiling: no order history, no delivery coordination, no way to look professional to a customer who lands on their page. A meaningful segment of this population is not waiting to be convinced that a better solution exists. They are actively looking for one. The timing to give it to them is now.

#figure(
  image("../figures/fig1-1-ecommerce-market.png", width: 100%),
  caption: [Algeria e-commerce market revenue and registered merchant growth, 2020--2026. Sources: ECDB (2025); UNCTAD/DTL/ECDE/2025/3 (August 2025); Mezdad.com cited in News Tunisia (September 2025); North Africa Journal (2025). The 2026 figure is a projected estimate. The left axis (revenue, USD billions) and right axis (merchants, count) use independent scales.],
)

== Proposed Solution

=== Platform Overview

Marlon is a complete e-commerce toolkit built for the Algerian market. Not a single feature. A set of integrated tools that replace everything a merchant currently does manually, or simply cannot do at all. Each tool solves one specific operational problem.

*E-Commerce Website Builder.* Any merchant creates a live online store in minutes: unique URL, published product catalog, COD checkout ready. No developer, no hosting, no configuration required. The store is live on day one.

*Order Management System.* Every order moves through a structured workflow: placed, confirmed by call, dispatched, delivered or returned. A real-time dashboard gives the merchant and their team full visibility across every order, every status change, and every action taken, replacing spreadsheets, WhatsApp threads, and handwritten lists with a single source of truth.

*Team Role Management.* Store owners assign roles (owner, admin, or staff) with permissions applied across every operation. A merchant running a team of three people handling order confirmations, dispatch, and inventory no longer coordinates through a shared phone or a group chat.

*Delivery Integration: One-Click Sync.* Merchants connect their Yalidine or ZR Express account once. Every confirmed order is then dispatched to the carrier in a single click, with customer name, phone number, wilaya, commune, and order contents transferred automatically. The daily manual re-entry into carrier portals is eliminated entirely.

*Full-Featured Mobile Application.* Every tool is fully available on mobile. Store creation, product management, order tracking, delivery dispatch, and team management all work from a smartphone. For merchants whose primary device is a phone, this is not a convenience. It removes the last remaining barrier to starting.

The difference between the old way and Marlon is not incremental. It is the difference between running a business and managing a manual process.

#figure(
  table(
    columns: (1fr, 1fr),
    align: left,
    table.header(
      [*Instead of...*],
      [*With Marlon*],
    ),
    [Paying 50,000–200,000 DA to a developer to build a store],
      [Build a professional online store for free, in minutes],
    [Entering customer name, phone, wilaya, and commune manually into a delivery portal for every order],
      [One-click dispatch: all order data syncs to the carrier automatically],
    [Tracking confirmations across WhatsApp threads and handwritten lists],
      [Real-time order dashboard with full status history and audit trail],
    [Sharing a single account password with the whole team],
      [Assign owner, admin, and staff roles with defined permissions per operation],
    [Needing a laptop and technical setup to start],
      [Launch and manage everything from a smartphone, on day one],
  ),
  caption: [What Marlon replaces for an Algerian merchant],
  kind: table,
)

=== Pricing Model

Marlon operates on a freemium model designed around one specific insight: the biggest barrier to adoption is not price, it is risk. A merchant who has never run a proper online store does not know if the investment will pay off. Asking them to pay before they have proof is asking them to absorb risk they cannot yet quantify.

Every Marlon store receives five free orders per day, permanently. No time limit, no credit card required. A merchant can launch a store, drive traffic, receive orders, confirm them by phone, and dispatch shipments, all without paying anything. When daily order volume exceeds five, the subscription becomes a natural next step: the merchant already has evidence their product sells, and 2,000 DA/month is a fraction of the revenue those orders represent. The free tier does not exist to be generous. It exists to turn adoption into a rational decision rather than a leap of faith.

When the daily limit is reached, overflow orders are still received but their customer data is masked on the dashboard, visible enough to confirm demand exists, locked until the subscription is activated. A merchant looking at three masked orders is not evaluating whether to buy software. They are looking at confirmed revenue they cannot access. At that point, 2,000 DA per month is not a cost. It is a switch.

=== Project Objectives

*Product.* Ship a complete, production-ready e-commerce toolkit that a real Algerian merchant can use on day one, from a phone, without technical knowledge, without paying anything upfront.

*Academic.* Apply software engineering methodology to a real problem. Requirements analysis, system modeling, architectural decisions, and security design are the process by which the product gets built correctly. This thesis documents that process in full.

*Commercial.* Validate the freemium model in the Algerian market: demonstrate that merchants who reach the five-order daily limit convert to paid subscriptions at a measurable rate.

*Long-term.* Launch Marlon as a real company after graduation. The codebase, architecture, and pricing model are all designed with that in mind from the start.

== Project Advantages

#figure(
  table(
    columns: (0.38fr, 1fr),
    align: (center + horizon, left),
    table.header(
      [*User*],
      [*What Marlon Makes Possible*],
    ),
    [*Beginner\ Entrepreneur*],
    [
      For a first-time seller, Marlon removes every barrier between a product idea and a live business. There is no developer to hire, no platform to configure, and no payment to make before the first order arrives. A merchant creates a store, lists products, shares the link, and starts receiving COD orders the same day, from a phone. As volume grows, the order management system replaces spreadsheets, delivery integration replaces manual portal entry, and team roles allow bringing in help without losing control of the account. Marlon does not ask a merchant to think like a software engineer. It only asks them to have something to sell.
    ],
    [*Agencies,\ Freelancers\ and Staff*],
    [
      Agencies, freelancers, and operational staff are not primarily Marlon's paying customers. They are the people who build and manage stores on behalf of merchants who become paying customers. A freelancer who onboards onto Marlon can offer "professional online store setup and management" as a service in a market where that category of work barely exists yet. Each client store they build is a real independent storefront. Each merchant they onboard is a Marlon subscriber. In this way, Marlon does not just serve the existing market. It creates a new one. Store setup services, order management outsourcing, and operational support for Algerian e-commerce merchants represent an entirely new service business category with no established providers today. Marlon gives the people who could fill those roles the tool to do it professionally, at no cost to themselves.
    ],
  ),
  caption: [Who Marlon serves and what it makes possible for each],
  kind: table,
)

== Conclusion

The Algerian e-commerce market has demand. What it has lacked is a tool built for it. This chapter identified four structural barriers (setup cost, COD order management, upfront payment risk, and the poor UX of local alternatives) and established Marlon as a direct response to each one. The chapters that follow document how it was designed and built.
