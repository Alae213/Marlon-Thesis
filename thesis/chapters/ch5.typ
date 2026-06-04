// Chapter 5 — Business Plan

// Highlight box helper for the TAM/SAM/SOM emphasis lines
#let hl(body) = align(center)[
  #block(width: 92%, inset: 9pt, radius: 4pt, fill: luma(244), stroke: 0.5pt + luma(205))[
    #set text(weight: "bold")
    #body
  ]
]

// Competitor logo box + profile row
#let clogo(p) = box(width: 2.6cm, height: 1.4cm, inset: 3pt)[
  #align(center + horizon)[#image(p, width: 100%, height: 100%, fit: "contain")]
]
#let profile(logo, body) = {
  grid(columns: (2.8cm, 1fr), column-gutter: 12pt, align: horizon,
    clogo(logo), body)
  v(0.5em)
}

= Business Plan

== Introduction

A working product is not yet a business. Marlon is built to operate as a company
after graduation, which means the platform and the business model were designed
together rather than in sequence. This chapter sets out that business case.

#v(0.6em)

It does not repeat the market analysis of Chapter 1. The demand, the four
structural barriers, the comparison of existing solutions, and the target
personas are established there and are taken as given here. This chapter builds
on those findings to answer the questions a business plan must answer: how large
is the opportunity, who else competes for it, where Marlon stands against them,
how the company itself is structured, how it creates and captures value, how it
acquires and keeps customers, and where it goes after launch.

== Market Sizing

Chapter 1 established _that_ the Algerian market is underserved and _why_. This
section quantifies the opportunity. Because merchant populations are not reported
on a consistent basis across North African countries, the total market is
estimated *top-down from e-commerce transaction volume (GMV)* and cross-checked
bottom-up from merchant counts. The unit of revenue throughout is Marlon's
subscription: *24,000 DA per store per year* (2,000 DA/month ~ \$15), equal to
roughly *\$180/year* at the May 2026 official rate of ~133 DA/USD.

=== TAM, Total Addressable Market (Maghreb core)

The total addressable market is the three Maghreb markets whose commerce shares
Marlon's defining condition, cash-on-delivery, physical-goods sales: *Algeria,
Morocco, and Tunisia*. Combined 2025 e-commerce GMV is approximately *\$3.6
billion*:

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (left, left, left),
    table.header([*Market*], [*2025 e-commerce GMV*], [*Source*]),
    [Algeria], [~\$1.72B], [Statista, _eCommerce -- Algeria_ (2025)],
    [Morocco], [~\$1.66B], [Morocco World News / CMI Observatory (2025)],
    [Tunisia], [~\$0.22B], [Statista, _eCommerce -- Tunisia_ (2025)],
    [*Total*], [*~\$3.60B*], [],
  ),
  caption: "Maghreb-core e-commerce GMV, 2025",
)

The addressable revenue for a store-enablement platform is the share of that GMV
merchants spend on the software that runs their store. Anchoring this on observed
Algerian economics, average annual GMV per merchant ~ \$1.72B / 200,000 ~
*\$8,600*, against which Marlon's \$180 fee is *~2%*, gives a software-wallet
share of *2% of GMV*:

#hl[TAM ~ 2% × \$3.6B ~ \$72M/year (~9.7 billion DA/year).]

A bottom-up cross-check converges: an estimated ~418,000 online merchants across
the three markets × \$180 ~ *\$75M*, validating the top-down figure.

=== SAM, Serviceable Available Market (Algeria)

Marlon can serve today only the market where its delivery integrations (Yalidine,
ZR Express) are live and its wilaya/commune address model applies: *Algeria*. Of
Algeria's ~200,000 online merchants (North Africa Journal, 2025; UNCTAD eTrade
Readiness Assessment, 2025), not all fit the model. The serviceable subset is
merchants who (a) sell physical goods, (b) use COD, (c) sell on a recurring
basis, and (d) generate enough volume to reach the paid threshold. Estimated at
*45%* of the total:

#hl[SAM ~ 45% × 200,000 = 90,000 merchants × 24,000 DA ~ 2.16 billion DA/year (~\$16M/year).]

=== SOM, Serviceable Obtainable Market (Year 1)

The obtainable market is what the go-to-market plan can realistically convert in
the first year, given a seed-and-agency motion. The target is *500 paying stores*:

#hl[SOM (Year 1) = 500 stores × 24,000 DA = 12 million DA/year (~\$90,000/year) = 0.56% of SAM.]

A capture of well under 1% of the serviceable market is a deliberately
conservative first-year goal, consistent with a lean launch and the freemium
funnel, most stores remain free, and 500 cross the paid threshold.

=== Summary

#figure(
  image("../figures/tam-sam-som.svg", width: 95%),
  caption: "Marlon market sizing: TAM (Maghreb commerce enablement), SAM (model-fit Algerian merchants), SOM (Year-1 paying stores).",
)

#figure(
  table(
    columns: (auto, 1fr, auto, auto),
    align: (left, left, center, center),
    table.header([*Layer*], [*Definition*], [*Merchants*], [*Annual value*]),
    [*TAM*], [Maghreb online commerce enablement], [-- (~\$3.6B GMV)], [*~9.7B DA (~\$72M)*],
    [*SAM*], [Algeria, model-fit merchants], [90,000], [*~2.16B DA (~\$16M)*],
    [*SOM*], [Year-1 obtainable (paying)], [500], [*~12M DA (~\$90K)*],
  ),
  caption: "TAM / SAM / SOM summary",
)

*Stated assumptions.* Software-wallet share = 2% of GMV (derived from the
Algerian ARPU-to-GMV ratio); SAM filter = 45% of Algerian merchants; ARPU =
24,000 DA/store/year flat; USD converted at 133 DA. TAM uses 2025 GMV with no
growth applied, the market is expanding rapidly (Morocco ~30%+/yr; Algerian
registered merchants +92%/yr since 2020), so these figures are a conservative
present-day floor rather than a projection.

#v(0.4em)

*Sources.* Statista, _eCommerce -- Algeria_ and _eCommerce -- Tunisia_ (2025);
Morocco World News / CMI, _Morocco's E-Commerce Market Nears \$1.7 Billion in
2025_ (Dec 2025); Wafir.ma, _Observatoire E-commerce Maroc 2020--2026 (CMI)_;
North Africa Journal, _Algeria's E-Commerce Growth Signals New Phase for Regional
Trade_ (2025); UNCTAD, _Algeria: eTrade Readiness Assessment_ (2025).

== Competitive Analysis

Chapter 1 compared the four _categories_ of solution available to an Algerian
merchant. This section is narrower and concrete: it profiles the specific
platforms Marlon competes against, scores them on a common set of criteria, and
maps where Marlon sits relative to them.

#v(0.6em)

The competitors fall into two groups, and each group fails in a different way.
*Global platforms* are well-built but adapted to Algeria only with difficulty ,
they need plugins and configuration to handle COD and local delivery. *Local
platforms* are built for Algeria and fit the market on features, but are weak in
execution: dated, hard-to-use interfaces and restrictive or absent free tiers.

=== Global Platforms

#profile("../figures/logos/shopify.png")[
*Shopify.* The global reference for hosted e-commerce: comprehensive
infrastructure, a large app ecosystem, integrated payments, and strong analytics.
In Algeria its strengths become liabilities. It is built around card payment and
foreign currency, neither widely usable locally; COD requires third-party apps;
advanced configuration needs technical skill; entry pricing starts at
*\$29/month* and there is no local support. A merchant assembles a stack rather
than getting a working store.
]

#profile("../figures/logos/youcan.png")[
*YouCan.* The closest direct competitor, a regional, no-code, COD-native store
builder strong in Morocco and growing in Algeria (171 live Algerian stores, +43%
year-over-year in 2025). It handles COD checkout and shipping zones well. But it
has *no free tier* (plans run *\$29 / \$49 / \$89 / \$187 per month*), it *takes a
commission even on COD* (0.5% under \$5K in sales, 0.25% above), and its logistics
are Morocco-centric (YouCanShip), it does not natively integrate Algeria's
carriers the way Marlon integrates Yalidine and ZR Express.
]

#profile("../figures/logos/woocommerce.png")[
*WooCommerce.* Free to install and fully controllable, with a large community.
The cost is operational: it requires WordPress knowledge, manual
hosting/security/updates, and plugin configuration for COD. There is no built-in
mobile management app and no local support. It suits a technical user, not the
beginner Marlon targets.
]

#hl[Common gap of global platforms: they require plugins or configuration to fit Algerian reality (COD, wilaya-based delivery), assume card payment, and offer little or no local support.]

=== Local Platforms

#profile("../figures/logos/ayor.png")[
*Ayor.* Funnel-oriented: landing pages, checkouts, inventory, analytics,
real-time order notifications, and embedded AI assistants for marketing and
pricing, with Arabic support and local customer service. Its weaknesses are
practical: a complex interface, and a restrictive free plan on which neither
delivery integration nor full order visibility is available, making it hard to
evaluate before paying.
]

#profile("../figures/logos/setshop.png")[
*SetShop.* Provides an AI studio for generating product and landing pages,
Algerian-market optimization, and dedicated local support. But its free plan is
capped (~12 products, 2 stores), it charges a per-sale commission (~0.3%),
advanced features sit behind a subscription, and it has no mobile management app.
]

#profile("../figures/logos/flexdz.png")[
*Flex DZ.* Algerian-optimized with customizable subscription tiers and native
marketing-pixel integration (Facebook, TikTok). Its accessibility is the problem:
only a *2-day free trial* before a paid plan is forced, no English-language
support, a difficult interface for non-technical users, and no mobile app.
]

#hl[Common gap of local platforms: they fit the market on features but are weak on UI/UX and ease of use, and offer no genuine free tier, only short trials or crippled free plans.]

=== Competitive Matrix

Marlon and global-platform cells reflect publicly available information as of May
2026; local-platform cells reflect this project's own competitor study. "--"
marks a point that could not be reliably verified.

#figure(
  text(size: 7.5pt)[
    #table(
      columns: 8,
      inset: 4pt,
      align: (left, center, center, center, center, center, center, center),
      table.header([*Criterion*], [*Marlon*], [*Shopify*], [*YouCan*], [*WooComm.*], [*Ayor*], [*SetShop*], [*Flex DZ*]),
      [Local-market fit], [High], [Low], [Medium], [Low], [High], [High], [High],
      [Modern UI / UX], [High], [High], [High], [Low], [Low], [Low], [Low],
      [Genuine free tier], [Yes (5/day)], [No], [No], [Partial], [Restricted], [Restricted], [No (2-day)],
      [No-code], [Yes], [Partial], [Yes], [No], [Yes], [Yes], [Yes],
      [COD-native], [Yes], [Plugin], [Yes], [Plugin], [Yes], [Yes], [Yes],
      [DZ delivery (Yalidine+ZR)], [Yes], [No], [No], [No], [Paid only], [Partial], [Partial],
      [Mobile app], [Yes], [Yes], [Partial], [No], [--], [No], [No],
      [Local support], [Yes], [No], [Limited], [No], [Yes], [Yes], [Yes],
      [Commission on sales], [No], [Txn fees], [0.25--0.5%], [No], [--], [~0.3%], [--],
      [Entry monthly cost], [Free / 2,000 DA], [\$29+], [\$29--187], [~\$10--50], [Paid], [Paid], [Paid],
    )
  ],
  caption: "Competitive matrix, Marlon vs. global and local platforms",
)

=== Strategic Positioning

Plotting the competitors on two axes, *local-market fit* and *UX &
accessibility* (modern interface, ease of use, and a real free start), reveals
why the market is open. Global platforms cluster on the low-fit side; local
platforms cluster on the low-UX/low-accessibility side. No incumbent occupies the
*local-fit and accessible* quadrant.

#figure(
  image("../figures/positioning-map.svg", width: 85%),
  caption: "Competitive positioning: Marlon occupies the otherwise-empty top-right quadrant (high local fit + high UX/accessibility).",
)

That empty quadrant is Marlon's position. It is the only platform that is
simultaneously built for Algerian reality (native COD, Yalidine/ZR integration,
wilaya/commune model, local support) and genuinely accessible (modern UX,
no-code, mobile-first, and a free tier that lets a merchant prove demand before
paying). The competitive advantage is not a single feature but this combination
, global players will not economically rebuild for Algeria's market size, and
local players have not invested in the product quality and free-start model that
adoption requires.

== SWOT Analysis

The positioning above is favourable, but a business plan must also examine the
project honestly from the inside and against external forces it does not control.
This section presents Marlon's strengths and weaknesses (internal) and the
opportunities and threats it faces (external), then derives concrete strategies
from their intersection.

#figure(
  image("../figures/swot.svg", width: 95%),
  caption: "SWOT matrix: internal strengths/weaknesses and external opportunities/threats.",
)

=== Internal, Strengths & Weaknesses

*Strengths.*
- The only platform combining local-market fit, modern UX, and a genuine free tier, the empty quadrant above.
- Native Yalidine and ZR Express integration with a full COD order lifecycle and a wilaya/commune address model.
- A free-forever tier (5 orders/day) that removes adoption risk, no competitor offers this.
- Mobile-first design with full web/app feature parity.
- Flat per-store pricing with no commission on sales, unlike YouCan and SetShop.
- A production-ready MVP with a secure, modern architecture (multi-tenant, real-time, AES-256-GCM, verified webhooks).
- University-incubator backing under Ministerial Decree 1275 (Boumerdès incubator).

*Weaknesses.*
- Pre-revenue: the freemium-to-paid conversion rate is not yet proven with real data.
- A lean founding team must cover development, support, and sales simultaneously.
- A brand-new product with no track record or social proof yet.
- Dependence on third-party delivery-provider APIs (Yalidine, ZR) whose terms Marlon does not control.
- COD-only by design, no native CCP/Edahabia e-payment yet.
- Single-market concentration and usage-based infrastructure costs that grow with the free tier.

=== External, Opportunities & Threats

*Opportunities.*
- A large underserved beginner segment with no incumbent in the local-fit + accessible quadrant.
- Government support for digital transformation and university-led startups (Decree 1275).
- Rising smartphone penetration, favouring a mobile-first platform.
- Strategic partnerships with delivery companies, agencies, influencers, and entrepreneurship programs.
- Maghreb expansion (Morocco, Tunisia) extending the addressable market.
- Room for higher-value features (AI tools, advanced analytics, e-payment once provider APIs mature).

*Threats.*
- Limited or non-standardised carrier APIs, and the risk of changing terms, absent formal partnerships.
- Copycat competitors once Marlon proves the model.
- Well-resourced incumbents (notably YouCan) could add a free tier or Algeria-specific integrations.
- Regulatory changes in data protection, e-commerce, or digital payments.
- The urban/rural digital gap and uneven connectivity reducing reach in some regions.
- Currency and economic instability affecting merchants' willingness to spend.

=== TOWS, Strategic Cross-Analysis

A SWOT list is only useful if it produces decisions. The TOWS matrix pairs
internal and external factors to derive strategy.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, left, left),
    table.header([], [*Opportunities (O)*], [*Threats (T)*]),
    [*Strengths (S)*],
    [*SO, Attack.* Use the free tier, mobile-first UX, and native local integration to capture the underserved beginner segment quickly; leverage incubator backing to secure partnerships and credibility.],
    [*ST, Defend.* Use deep native integration and product quality as a moat against copycats; use flat, no-commission pricing as the answer if YouCan adds a free tier; convert API dependence into formal carrier partnerships.],
    [*Weaknesses (W)*],
    [*WO, Improve.* Offset the lean team with incubator resources and university talent; phase Maghreb expansion to reduce single-market risk; add e-payment when provider APIs mature.],
    [*WT, Survive.* Prove conversion fast to fund team growth before copycats scale; stay COD-focused to limit payment-regulation exposure; cap free-tier usage to control infrastructure cost while pre-revenue.],
  ),
  caption: "TOWS strategic cross-analysis",
)

The strategic priority is the *SO quadrant*, Marlon's strengths map directly
onto the market's largest opportunity, while the *WT quadrant* defines the
survival constraints that govern the first year: prove the conversion model,
control burn, and grow the team before the window closes.

== Company & Business Study

This section describes Marlon as a company: its legal form, its team, and what it
costs to run.

=== Legal Form & Structure

Marlon is structured to use Algeria's national startup framework. The project is
eligible under *Ministerial Decree 1275*, which supports university-led startup
initiatives, and is incubated through the *Boumerdès University incubator*. This
status provides three concrete advantages at the pre-revenue stage: partial or
full financial support, access to incubator facilities and mentoring, and
technical, legal, and administrative assistance.

#v(0.6em)

The intended legal path is to operate first under the *startup label* during
validation, then formally incorporate as an *EURL* or *SARL* at
commercialization, once revenue and team structure justify it. This sequencing
keeps administrative overhead and cost low while the freemium-to-paid model is
being proven. To date, beyond the incubator support, the project has been
financed by *personal contributions from the three co-founders*.

=== Team & Organisation

Marlon is built and run by *three co-founders*, with responsibilities split so
that the core functions, business, engineering, and product, each have a
clear owner. The flat, three-person structure keeps decisions fast and costs
minimal during the launch phase.

#figure(
  image("../figures/org-structure.svg", width: 90%),
  caption: "Founding team structure and planned post-traction hires.",
)

#figure(
  table(
    columns: (auto, 1fr),
    align: (left, left),
    table.header([*Role*], [*Responsibility*]),
    [*Amine Toubal Sghir*, CEO], [Business and operations, partnerships (delivery, agencies), billing, go-to-market],
    [*Belkhiri Abdessamad*, CTO], [Backend and infrastructure, delivery and payment integrations, security],
    [*Bougandoura Abdelhak*, Product & Design], [UI/UX, web and mobile frontend, the in-place-editing experience],
  ),
  caption: "Founding team roles",
)

Ownership will be formalised at incorporation (§5.5.1).

#v(0.4em)

As the platform gains traction, hiring is planned in the order the workload
demands it: *customer support and merchant onboarding* first (the activation
bottleneck), then *growth/sales and agency partnerships*, then *additional
engineering* for scaling and new features.

=== Cost Structure & Key Resources

Marlon's defining financial characteristic is how little capital it takes to
launch. The platform was built by the founders themselves, and the technology
stack (Convex, Vercel, Clerk, Polar) runs on free or usage-based tiers that cost
effectively nothing at low volume. The only unavoidable cash outlays are the
app-store registrations, a domain, and seed marketing.

#v(0.6em)

App-store fees are fixed in US dollars and paid by international card, so their
real cost is at the *parallel exchange rate (~238 DA/USD, Algiers, January 2026)*
, not the official ~133 DA/USD used for subscription pricing. This is why they
convert to higher dinar amounts than an official-rate conversion would suggest.

#figure(
  table(
    columns: (1fr, auto, 1.4fr),
    align: (left, right, left),
    table.header([*Expense*], [*Amount (DZD)*], [*Note*]),
    [Platform development (web + mobile)], [0], [Built in-house; market-equivalent ~50,000--200,000+ DA],
    [Brand & visual identity], [0], [Designed in-house],
    [Domain name (annual)], [~3,000], [.com (~\$12/yr)],
    [Google Play registration (one-time)], [~6,000], [\$25 one-time (× ~238)],
    [Apple Developer Program (annual)], [~23,500], [\$99/yr (× ~238)],
    [Cloud infrastructure (Convex/Vercel/Clerk)], [~0 at launch], [Free/usage-based tiers],
    [Initial marketing (flyers, ads, visuals)], [~40,000], [Estimated seed budget],
    [*Total cash to launch*], [*~72,500*], [~\$300, a fraction of a custom build],
  ),
  caption: "Initial investment to launch (cash)",
)

#figure(
  table(
    columns: (1fr, auto),
    align: (left, right),
    table.header([*Item*], [*Annual (DZD)*]),
    [Apple Developer Program], [~23,500],
    [Domain], [~3,000],
    [Cloud infrastructure (free tier at low volume)], [~0],
    [*Total fixed (pre-scale)*], [*~26,500*],
  ),
  caption: "Recurring fixed operating cost (pre-scale, per year)",
)

*Key resources.* The founding team's engineering and design capability; the
Marlon platform and codebase itself; the incubator's facilities, funding, and
legal/administrative support; and the integration relationships with delivery and
payment partners. The largest real investment is not cash but the founders'
contributed development labour, which the modern, low-cost stack converts into
a near-zero capital requirement to reach market.

#v(0.4em)

*Sources.* Google Play / Apple Developer fees: IconikAI (2026), passion.io
(2026); parallel exchange rate: Algeria News Gate, _Algeria Currency Rates_
(2026).

== Business Model

The Business Model Canvas (Osterwalder & Pigneur, 2010) summarises how Marlon
creates, delivers, and captures value in a single view. It also documents the
operational backbone, the partners and resources the platform runs on.

#figure(
  image("../figures/bmc.svg", width: 100%),
  caption: "Marlon Business Model Canvas.",
)

#figure(
  table(
    columns: (auto, 1fr),
    align: (left, left),
    table.header([*Block*], [*Content*]),
    [*Customer Segments*], [Solo merchants (resellers, artisans, fashion, cosmetics); micro-businesses (1--5 staff); social-media sellers; agencies managing multiple client stores],
    [*Value Propositions*], [Launch a professional store in minutes with no code or setup; COD-native checkout; native Algerian delivery (Yalidine/ZR); a free tier to validate demand before paying; mobile-first parity; a flat fee with no commission on sales],
    [*Channels*], [Word of mouth and merchant community groups; TikTok/Instagram content; agency partnerships; the mobile app and website],
    [*Customer Relationships*], [Self-serve onboarding; in-app and local-language support; community building around Algerian merchant success stories],
    [*Revenue Streams*], [Per-store subscription at *2,000 DA/store/month (flat, no sales commission)*; the free tier drives trial and conversion; future premium tiers (AI, analytics)],
    [*Key Resources*], [The SaaS platform and codebase; the founding team; partner integrations; Algerian wilaya/commune data; incubator support],
    [*Key Activities*], [Platform development and maintenance; delivery/payment integration; merchant onboarding; billing operations; support and community],
    [*Key Partners*], [Yalidine, ZR Express (delivery); Polar (billing); Clerk (authentication); Convex, Vercel (infrastructure); Boumerdès incubator; agencies and influencers (growth)],
    [*Cost Structure*], [Usage-based infrastructure (Convex/Vercel/Clerk); Polar transaction fees; app-store fees; founders' development labour; marketing and support, yielding ~88--95% gross margin per store],
  ),
  caption: "Marlon Business Model Canvas (detail)",
)

Two design choices distinguish this model from competitors. First, the *billing
unit is the store, not the account*: a merchant or agency with ten stores pays
per store, so revenue scales naturally with adoption rather than being capped per
customer. Second, the *fee is flat with no commission on sales*, unlike YouCan
or SetShop, Marlon does not take a cut of merchant revenue, which both simplifies
the value proposition and removes a disincentive to growing volume on the
platform.

== Pricing & Unit Economics

=== The Freemium Model

Marlon uses a *freemium model with a usage-gated upgrade trigger*, designed so a
merchant experiences real value before being asked to pay.

- *Free tier:* 5 orders per day, per store, resetting at midnight Africa/Algiers. A merchant under 5 orders/day pays nothing, indefinitely.
- *Overflow behaviour:* orders beyond the daily cap are still accepted, the customer gets a normal confirmation, but on the merchant's dashboard the overflow order data is masked. The order is visible but unreadable ("locked").
- *Upgrade trigger:* a masked order is a concrete signal, "I have demand I cannot access." This converts more effectively than an abstract feature gate because it shows specific lost revenue.
- *Unlock:* any store admin activates the subscription at 2,000 DA/month via Polar; the webhook unmasks all pending overflow orders.
- *Deletion pressure:* masked records not unlocked within 5 days are deleted by a scheduled function, time-bounded urgency without being aggressive.

=== Why 2,000 DA/Store/Month

The price is calibrated against three benchmarks: a merchant at 5+ orders/day and
AOV of 3,000--5,000 DA earns 450,000--750,000 DA/month, so 2,000 DA is *well under
0.5% of revenue*; it is far below international options (Shopify \$29+/mo) and,
unlike YouCan/SetShop, *takes no commission on sales*; and it is billed *per
store, not per account*, so the model scales with agencies and multi-store
merchants.

=== Unit Economics

Assumptions (stated for defensibility): ARPU = 2,000 DA/store/month;
infrastructure cost ~ 110 DA/store/month (conservative upper bound); monthly churn
~ 4% (so average customer lifetime ~ 25 months); blended CAC ~ 3,000--5,000 DA
(community/content-led, with some paid acquisition).

#figure(
  table(
    columns: (1fr, auto),
    align: (left, left),
    table.header([*Metric*], [*Value*]),
    [Monthly price (ARPU)], [2,000 DA/store],
    [Infrastructure cost / store], [~110 DA/month],
    [Contribution margin / store], [~1,890 DA/month (*~94%*)],
    [Customer lifetime (at 4% churn)], [~25 months],
    [*LTV* (margin × lifetime)], [~47,000 DA (~\$350)],
    [*CAC* (blended)], [~3,000--5,000 DA],
    [*LTV : CAC*], [*~9--15× (well above the 3× benchmark)*],
  ),
  caption: "Unit economics",
)

The high LTV:CAC reflects a low-cost, community-driven acquisition motion rather
than paid-ad dependence. The ~94% gross margin is typical for a SaaS on
usage-based infrastructure with no per-sale commission to fund.

=== Break-Even

Because fixed costs are minimal (~26,500 DA/year) and the contribution margin per
store is ~1,890 DA/month, *operational break-even* (covering infrastructure and
fixed costs, founders unpaid during incubation) is reached at only a handful of
paying stores. The meaningful threshold is *team-sustaining break-even* ,
covering modest founder salaries:

#figure(
  table(
    columns: (1fr, auto),
    align: (left, center),
    table.header([*Monthly team cost (3 founders)*], [*Break-even (paying stores)*]),
    [~150,000 DA (lean draw)], [~80 stores],
    [~200,000 DA], [~106 stores],
    [~370,000 DA (fuller salaries)], [~200 stores],
  ),
  caption: "Break-even sensitivity to team cost",
)

So the business sustains a lean founding team at roughly *80--110 paying stores*,
and fuller salaries at ~200, all well within the Year-1 target of 500.

=== Twelve-Month Revenue Projection

The projection ramps from 0 to the 500-store SOM over twelve months, following
the GTM phases: a slow seed start, an agency-driven middle, and content-led
acceleration.

#figure(
  image("../figures/revenue-projection.svg", width: 95%),
  caption: "Year-1 MRR ramp to 500 paying stores, with the team-sustaining break-even line.",
)

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    table.header([], [*M3*], [*M6*], [*M9*], [*M12*]),
    [Cumulative paying stores], [45], [155], [320], [500],
    [MRR (DZD)], [90,000], [310,000], [640,000], [1,000,000],
  ),
  caption: "Year-1 revenue milestones",
)

Exiting Year 1 at *500 paying stores = 1,000,000 DA/month MRR ~ 12,000,000
DA/year run-rate* (the SOM figure). Recognised revenue _during_ Year 1, since
stores join progressively, totals *~5.08 million DA*. Team-sustaining
break-even is crossed around month 4--5, after which the business is self-funding.

#v(0.4em)

*Stated assumptions.* Linear-to-S-curve adoption reaching 500 stores by M12;
churn already netted into the cumulative counts; no price changes; infrastructure
at the conservative 110 DA/store bound. These are planning estimates, not
guarantees.

== Go-to-Market Strategy

=== Positioning & Messaging

Marlon's position is the empty quadrant of the competitive analysis: *the only
platform that is both built for Algeria and genuinely accessible.* The brand
expresses this as _"your all-in-one e-commerce partner,"_ and the single message
that removes the adoption barrier is _"start building today, it's 100% free,"_
reinforced by _"pay only after you get paid."_ Messaging is segment-specific: for
the beginner, _launch with no code, no laptop, no risk_; for the informal seller,
_move off DMs and spreadsheets to one dashboard_; for the agency, _run every
client store from one place_.

=== Acquisition Funnel (TOFU / MOFU / BOFU)

The marketing activities are organised into a funnel so each one has a defined
job, moving a seller from never having heard of Marlon to a paying store.

#figure(
  image("../figures/funnel.svg", width: 80%),
  caption: "TOFU / MOFU / BOFU acquisition funnel with the retention loop.",
)

- *TOFU, Awareness.* Reach the existing social-commerce population where they already are: short-form TikTok/Instagram content, the one-minute animated explainer, SEO on terms like _online store builder Algeria_, field presence (QR stickers at courier pickup points, university and incubator events), and influencer reach. _Job: generate reach among social-commerce sellers._
- *MOFU, Consideration.* Convert attention into a created store: how-to tutorials, _"manual selling vs Marlon"_ comparison content, real merchant success stories, free store creation as the trial itself, agency outreach, and community engagement. _Job: sign-up and store creation (activation)._
- *BOFU, Conversion.* Turn an active free store into a paid one: the *freemium upgrade trigger* (masked overflow orders showing real lost demand), the pay-only-after-you-get-paid framing, the 5-day deletion urgency, and hands-on onboarding for early merchants. _Job: free to paid._

=== Channel Strategy by Phase

The funnel is fed differently as the business grows, matching the three phases
of the Year-1 projection:

- *Phase 1, Seed (0--100 stores).* Direct outreach in Algerian e-commerce Facebook groups and merchant communities; free hands-on onboarding; early stores become the proof (real storefront URLs, real dashboards). Low cost, high touch.
- *Phase 2, Agency channel (100--500 stores).* Recruit agencies and freelancers who each bring 5--20 client stores at once; offer multi-store dashboard and client-invitation features as the incentive. This is the steep middle of the ramp.
- *Phase 3, Content & community (500+ stores).* Scale "here's how this merchant launched in 10 minutes" storytelling on TikTok/Instagram, plus the merchant community as a self-reinforcing referral engine.

=== Retention & Conversion Mechanics

Retention is built into the product, not bolted on afterward. *Operational
dependency*: a merchant whose team, deliveries, and store URL all live in Marlon
faces a high switching cost. *Data continuity*: order history, audit trails, and
customer records accumulate and become costly to abandon. *Per-store upgrade
path*: a merchant who unlocks their best store first has an understood case for
unlocking the next as it grows, expansion revenue without new acquisition.
*Local support and community* close the loop, turning satisfied merchants into the
word-of-mouth that refills the top of the funnel.

== Roadmap & Vision

The MVP is the starting point, not the destination. The roadmap is sequenced so
each phase serves a clear business goal: first prove and refine the core, then
deepen monetization, then expand the market, at which point the regional TAM
becomes reachable.

#figure(
  image("../figures/roadmap.svg", width: 100%),
  caption: "Phased roadmap from the completed MVP to Maghreb expansion.",
)

*Phase 0, MVP (completed).* Multi-tenant store creation, COD checkout with the
wilaya/commune model, Yalidine and ZR Express integration, real-time order
dashboard, team roles, freemium billing with masked overflow, Polar
subscriptions, the mobile app, and the security layer (AES-256-GCM, verified
idempotent webhooks).

#v(0.4em)

*Phase 1, Growth (v1.1).* Objective: raise activation and operational
efficiency. Storefront theme customization, bulk order operations, CSV export,
Arabic storefront, discount codes, in-app notifications, and CCP/Edahabia
integration when provider APIs allow.

#v(0.4em)

*Phase 2, Monetization Depth (v2).* Objective: increase revenue per account.
Custom domains, advanced analytics, inventory management, a customer-accounts
portal, a white-label agency plan, merchant API access, and a unified multi-store
dashboard.

#v(0.4em)

*Phase 3, Market Expansion (v3+).* Objective: extend beyond Algeria to adjacent
COD-first markets. Morocco (Amana, Aramex), Tunisia carriers, multi-currency (MAD,
TND), and full Arabic/RTL localization, the steps that convert the SAM
(Algeria) into the regional TAM (Maghreb).

== Conclusion

The business case for Marlon rests on a simple observation made measurable in this
chapter: the Algerian e-commerce market is large, underserved, and structurally
blocked by the absence of locally adapted infrastructure. The sizing quantifies it
, a regional TAM near 9.7 billion DA, a serviceable Algerian market around 2.16
billion DA, and a conservative first-year target of 500 paying stores. The
competitive analysis shows why the opportunity is open: global platforms sacrifice
local fit, local platforms sacrifice usability and a real free start, and no
incumbent occupies the quadrant Marlon was built for.

#v(0.6em)

The model that captures this is deliberately lean. A freemium structure removes
adoption risk; a flat per-store fee with no commission aligns Marlon's revenue
with merchant growth; a near-zero capital requirement and ~94% gross margin mean
the business sustains its founding team at roughly 80--110 paying stores, well
inside the Year-1 target. The SWOT and TOWS analysis is honest about the risks ,
an unproven conversion rate, a lean team, dependence on third-party APIs, and
defines the first-year priorities accordingly: prove conversion, control burn, and
grow only as revenue allows.

#v(0.6em)

What ties the product and the business together is specificity. No international
platform will rebuild for ZR Express and Yalidine, 69-wilaya delivery logic, and
COD-first workflows at Algeria's market size; no local incumbent has paired that
fit with the product quality and free-start model that adoption requires. That
combination is Marlon's durable advantage, and the roadmap turns it into a path
that begins with a working Algerian platform and ends with a regional one.
