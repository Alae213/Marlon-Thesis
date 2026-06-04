// Back Matter — Conclusion, Future Work, References, Appendices

= Conclusion and Back Matter

== Conclusion

=== What Was Accomplished

The Marlon platform delivers a complete, deployable, commercially viable product
across the following dimensions:

*Technical accomplishments:*

- A multi-tenant SaaS architecture capable of serving unlimited independent
  merchant stores from a single deployment, with full tenant isolation enforced
  at the application layer. _[Codebase size: to be inserted]_
- A COD-native order management system with real-time updates, status lifecycle
  management, call logging, team collaboration, and append-only audit trails
 , designed around the actual operational workflows of Algerian commerce, not
  borrowed from card-first platforms. _[Components: to be inserted]_
- Integration with two Algerian domestic delivery providers (ZR Express and
  Yalidine), with encrypted per-store credential storage, server-side-only API
  dispatch, and a provider abstraction layer that accommodates API instability.
  _[Integration modules: to be inserted]_
- A freemium billing model with masked overflow records, time-bounded deletion
  pressure, and verified webhook-based subscription activation, implemented
  as a deliberate behavioral economics design, not a generic feature gate.
- A mobile companion application sharing the same Convex backend as the web
  platform, providing on-the-go order management with push notifications and
  role-appropriate access. _[Screens: to be inserted]_
- A security model covering cross-tenant isolation, AES-256-GCM credential
  encryption, HMAC-SHA256 webhook verification, idempotent payment processing,
  and a two-gate authentication architecture. _[Tests: to be inserted]_

*Academic accomplishments:*

- Applied software engineering methodology across requirements, design, and
  implementation, demonstrating use case analysis, UML modeling, architectural
  decision documentation, and security threat modeling in a real-world context.
- Technology selection with documented comparative reasoning, evaluating
  Next.js against alternatives, Convex against Supabase and Firebase, Clerk
  against NextAuth.js and Auth0, and Polar against direct Stripe integration.
- A business model designed and validated against real market conditions, with
  pricing calibrated to Algerian merchant economics and a competitive analysis
  grounded in the actual alternatives available to the target market.

=== Key Engineering Insights

Several engineering insights emerged from this work that extend beyond the
specific project:

*Purpose-built beats general-purpose at the edges.* Global platforms solve for
the average market. At the edges, Algeria's COD-dominant, wilaya-structured,
delivery-fragmented market, the average solution fails in multiple
simultaneous ways. A platform designed for the specific constraints of a market
can provide value that general-purpose tools cannot, not through superior
engineering but through relevant engineering.

*Constraints are features, not exceptions.* COD, wilaya addressing, and local
delivery carriers are not workarounds imposed by Algeria's development stage
, they are the actual mechanics of Algerian commerce. Designing the system
around these constraints rather than despite them produced a platform that
works with the market's grain, not against it.

*The security boundary is the data layer, not the UI.* One of the most
practically important insights from implementing a multi-tenant system is that
user interface visibility is never authorization. Every security property in
Marlon is enforced at the Convex function level, the point where data is
accessed or modified. The UI hides buttons from staff users; the server rejects
their calls. Both layers are necessary, but only one is the security boundary.

*Managed services compound developer leverage.* Convex's reactive query model,
Clerk's cross-platform session management, and Polar's subscription lifecycle
all eliminate entire categories of infrastructure work. At an early stage, each
managed service traded vendor dependency for weeks of implementation time. The
result is a feature-complete platform built by a small team, a ratio that
would not be possible in a self-hosted, self-operated infrastructure model.

=== Limitations

Honesty about the project's current limitations is part of a complete
assessment:

*Single-vendor backend dependency.* The entire backend layer is hosted on
Convex's proprietary platform. Migration away from Convex would require
rebuilding the database access layer, the subscription model, and the scheduled
job system. At the current project stage, this is an accepted risk; it would
become a more serious constraint as the platform scales.

*No external user validation.* The platform has undergone internal use by
the development team but has not been deployed with real merchants in a
production setting. While the design was informed by structured user research
(Section 2.2.1), the final product's usability, reliability, and value
proposition have not been empirically validated with the target user
population. This is the most significant gap between the current state and a
market-ready product.

*No production traffic data.* As an MVP at thesis completion, the platform has
not yet been subjected to sustained production traffic from real merchants.
Performance characteristics under load, particularly Convex's reactive
subscription model under many concurrent merchant sessions, have not been
validated empirically.

*Delivery provider API instability.* ZR Express and Yalidine's APIs have shown
undocumented changes during the development period. While the provider
abstraction layer mitigates the impact of such changes, the platform remains
dependent on providers whose API contracts are not formally stable.

== Future Work

The following directions represent the highest-priority areas for continued
development beyond the current MVP, organized by implementation horizon.

=== Short-Term (Next 3 Months)

*Arabic Language Support and Right-to-Left UI*

The platform currently operates in French and English. A significant portion of
Algerian merchants and their customers communicate primarily in Arabic. Adding
Arabic UI support, including full right-to-left layout in the merchant
dashboard and the public storefront checkout, would substantially expand the
accessible market. This is a complex frontend engineering task (Tailwind CSS 4
has limited built-in RTL support) but a high-value one.

=== Medium-Term (3--12 Months)

*CCP / Edahabia Payment Integration*

Cash-on-delivery dominates Algerian e-commerce because card-based online
payment infrastructure is not broadly accessible. However, the Edahabia
electronic wallet (operated by Algeria Post) and CCP online payment services
are evolving. If a reliable, programmable API becomes available for either
service, integrating it as an optional checkout method, alongside COD, not
replacing it, would allow merchants on Marlon to capture customers who
prefer digital payment. This feature is blocked by provider API availability,
not engineering readiness.

*Custom Domain Support*

Merchants who want to present their Marlon-powered store under their own domain
(e.g., `monboutique.dz` rather than `marlon.app/monboutique`) currently cannot
do so. Implementing custom domain support requires DNS verification
infrastructure, TLS certificate provisioning (via Let's Encrypt or a similar
service), and edge routing logic at the Vercel layer. This is an architecturally
feasible feature and a strong candidate for a premium tier offering.

*Advanced Analytics*

The current platform provides basic order counts and status breakdowns.
Merchants with established stores need richer analytics: conversion rates
(visitors to orders), average order value trends, best-performing products,
delivery success rates by wilaya, and peak ordering hours. Building this
analytics layer requires a reporting pipeline, potentially using Convex's
aggregation capabilities or an external analytics tool, and a dashboard
surface in the merchant editor.

=== Long-Term (12+ Months)

*North African Market Expansion*

The most significant long-term opportunity is extending the platform to
adjacent North African markets with similar COD-first commerce dynamics:
Morocco and Tunisia. Both markets have active domestic delivery providers
(Amana and Aramex in Morocco; delivery networks in Tunisia) and growing social
commerce ecosystems. The architectural groundwork for multi-market support ,
provider abstraction layers, per-store locale settings, currency configuration
, is already partially in place. Market expansion would require delivery
provider integrations, localized address models (Moroccan regions, Tunisian
governorates), and currency denomination support.

== References

=== Academic and Technical References

#figure(
  table(
    columns: (auto, 1fr),
    align: (left, left),
    [1.], [Kleppmann, M. (2017). _Designing Data-Intensive Applications: The Big Ideas Behind Reliable, Scalable, and Maintainable Systems_. O'Reilly Media.],
    [2.], [Evans, E. (2003). _Domain-Driven Design: Tackling Complexity in the Heart of Software_. Addison-Wesley Professional.],
    [3.], [Newman, S. (2021). _Building Microservices: Designing Fine-Grained Systems_ (2nd ed.). O'Reilly Media.],
    [4.], [Fowler, M. (2002). _Patterns of Enterprise Application Architecture_. Addison-Wesley Professional.],
    [5.], [Bass, L., Clements, P., & Kazman, R. (2021). _Software Architecture in Practice_ (4th ed.). Addison-Wesley Professional.],
    [6.], [Shostack, A. (2014). _Threat Modeling: Designing for Security_. Wiley.],
  ),
  caption: "Academic and Technical References",
)

=== Platform and Technical Documentation

#figure(
  table(
    columns: (auto, 1fr),
    align: (left, left),
    [7.],  [Convex, Inc. (2024). _Convex Developer Documentation_. https://docs.convex.dev],
    [8.],  [Vercel, Inc. (2024). _Next.js 15 Documentation, App Router_. https://nextjs.org/docs/app],
    [9.],  [Clerk, Inc. (2024). _Clerk Authentication Documentation_. https://clerk.com/docs],
    [10.], [Polar, Inc. (2024). _Polar Billing & Subscriptions Documentation_. https://polar.sh/docs],
    [11.], [Expo, Inc. (2024). _Expo SDK 52 Documentation_. https://docs.expo.dev],
    [12.], [Radix UI. (2024). _Radix Primitives Documentation_. https://www.radix-ui.com/primitives],
    [13.], [Tailwind Labs. (2024). _Tailwind CSS v4 Documentation_. https://tailwindcss.com/docs],
    [14.], [National Institute of Standards and Technology (NIST). (2001). _Advanced Encryption Standard (AES)_, FIPS PUB 197.],
    [15.], [Bellare, M., & Namprempre, C. (2000). _Authenticated Encryption: Relations among Notions and Analysis of the Generic Composition Paradigm_. ASIACRYPT 2000, Lecture Notes in Computer Science.],
  ),
  caption: "Platform and Technical Documentation",
)

=== Market and Industry References

#figure(
  table(
    columns: (auto, 1fr),
    align: (left, left),
    [16.], [International Telecommunication Union (ITU). (2023). _Measuring the Information Society Report_.],
    [17.], [UNCTAD. (2023). _Technology and Innovation Report: Opening Green Windows, Technological Opportunities for a Low-Carbon World_.],
    [18.], [We Are Social & Meltwater. (2024). _Digital 2024: Algeria Country Report_.],
  ),
  caption: "Market and Industry References",
)

=== Internal Project References

#figure(
  table(
    columns: (auto, 1fr),
    align: (left, left),
    [19.], [Marlon Source Code Repository, `convex/schema.ts`: Database schema (source of truth for all data models).],
    [20.], [Marlon Source Code Repository, `convex/storeAccess.ts`: Authorization helpers (source of truth for access control).],
    [21.], [Marlon Source Code Repository, `doc/developer/SECURITY.md`: Security requirements and enforcement rules.],
    [22.], [Marlon Source Code Repository, `lib/delivery-zr.ts`, `lib/delivery-yalidine.ts`: Delivery provider integration modules.],
  ),
  caption: "Internal Project References",
)

== Appendices

=== Appendix A, Full Database Schema (28 Tables)

_Content to be added._

=== Appendix B, Order Lifecycle State Machine

_Content to be added._

=== Appendix C, Security Controls Summary

_Content to be added._

=== Appendix D, Technology Stack Summary

_Content to be added._

=== Appendix E, Glossary

_Content to be added._
