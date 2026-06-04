// ═══════════════════════════════════════════════════════════════
//  thesis.typ  —  Marlon : All in One to Start an E-Commerce Business
//  UMBB — Faculté des Sciences — Département d'Informatique
//  Licence Professionnelle — Développement Web & Infographie
//  Année universitaire 2025–2026
// ═══════════════════════════════════════════════════════════════

#set document(
  title: "Marlon : All in One SaaS tool to Start an E-Commerce Business",
  author: "Alae Belkhiri",
)

// ── Font families ──────────────────────────────────────────────
#let body-font = ("Times New Roman",)
#let ar-font   = ("Times New Roman", "Arial")
#let mono-font = ("Courier New", "Consolas")

// ── Chapter counter ────────────────────────────────────────────
#let chapter-num = counter("chapter")

// ── Diagram placeholder ────────────────────────────────────────
#let diagram-placeholder(caption: "") = figure(
  rect(
    width: 100%, height: 6cm,
    stroke: 0.8pt + luma(175),
    fill: luma(243),
    radius: 3pt,
  )[
    #align(center + horizon)[
      #text(size: 10pt, fill: luma(135), style: "italic")[
        [ Diagram — #caption ]
      ]
    ]
  ],
  caption: caption,
  kind: image,
)

// ── Screenshot placeholder ─────────────────────────────────────
#let screenshot-placeholder(caption: "") = figure(
  rect(
    width: 100%, height: 7cm,
    stroke: 0.8pt + luma(175),
    fill: luma(237),
    radius: 3pt,
  )[
    #align(center + horizon)[
      #text(size: 10pt, fill: luma(135), style: "italic")[
        [ Screenshot — #caption ]
      ]
    ]
  ],
  caption: caption,
  kind: image,
)

// ═══════════════════════════════════════════════════════════════
//  GLOBAL TYPOGRAPHY
// ═══════════════════════════════════════════════════════════════

#set text(font: body-font, size: 12pt, lang: "en")
#set par(leading: 0.9em, spacing: 2.4em, justify: true, first-line-indent: 0em)
#set block(spacing: 1.4em)
#set heading(numbering: "1.1")

// ── Chapter (Level 1) — Classic centered ──────────────────────
#show heading.where(level: 1): it => {
  chapter-num.step()
  pagebreak(weak: true)
  v(2.5cm)
  context align(center)[
    #text(size: 11pt, weight: "bold", tracking: 3pt)[
      CHAPTER #chapter-num.display()
    ]
    #v(0.5cm)
    #text(size: 16pt, weight: "bold")[#it.body]
    #v(0.25cm)
    #line(length: 45%, stroke: 0.8pt)
  ]
  v(1.2cm)
}

// ── Section (Level 2) ─────────────────────────────────────────
#show heading.where(level: 2): it => {
  v(0.8cm)
  text(size: 13pt, weight: "bold")[#it]
  v(0.3cm)
}

// ── Subsection (Level 3) ──────────────────────────────────────
#show heading.where(level: 3): it => {
  v(0.5cm)
  text(size: 12pt, weight: "bold")[#it]
  v(0.2cm)
}

// ── Sub-subsection (Level 4) ──────────────────────────────────
#show heading.where(level: 4): it => {
  v(0.3cm)
  text(size: 12pt, style: "italic", weight: "bold")[#it]
  v(0.1cm)
}

// ── Code blocks ───────────────────────────────────────────────
#show raw.where(block: true): it => block(
  width: 100%,
  fill: luma(245),
  stroke: 0.5pt + luma(200),
  radius: 4pt,
  inset: 12pt,
)[
  #set text(size: 9.5pt, font: mono-font)
  #it
]

// ── Inline code ───────────────────────────────────────────────
#show raw.where(block: false): it => box(
  fill: luma(245),
  stroke: 0.4pt + luma(200),
  radius: 2pt,
  inset: (x: 3pt, y: 1pt),
)[
  #set text(size: 10.5pt, font: mono-font)
  #it
]

// ── Global table style ─────────────────────────────────────────
#set table(stroke: 0.5pt, inset: 7pt, align: left)

// ═══════════════════════════════════════════════════════════════
//  COVER PAGE  (no numbering, no header)
// ═══════════════════════════════════════════════════════════════

#set page(
  paper: "a4",
  margin: 3cm,
  numbering: none,
  header: none,
  footer: none,
)

#align(center)[

  #text(size: 11pt, weight: "bold")[
    République Algérienne Démocratique et Populaire
  ] \
  #text(size: 10pt)[
    Ministère de l'Enseignement Supérieur et de la Recherche Scientifique
  ]

  #v(0.4cm)
  #line(length: 80%, stroke: 0.4pt)
  #v(0.4cm)

  #text(size: 11pt, weight: "bold")[
    Université M'Hamed Bougara — Boumerdès (UMBB)
  ] \
  #text(size: 10pt)[Faculté des Sciences — Département d'Informatique]

  #v(0.8cm)

  #grid(
    columns: (1fr, 1fr, 1fr),
    align(center)[#image("figures/Asset 2@4x.png", height: 2cm)],
    align(center)[#image("figures/logo-umbb.png", height: 2cm)],
    align(center)[#image("figures/Asset 5@4x.png", height: 2cm)],
  )

  #v(0.8cm)
  #line(length: 80%, stroke: 0.4pt)
  #v(0.5cm)

  #text(size: 13pt, style: "italic")[*Mémoire de Fin d'Études*] \
  #v(0.2cm)
  #text(size: 11pt)[Licence Professionnelle — Développement Web & Infographie]

  #v(0.5cm)
  #line(length: 80%, stroke: 0.4pt)
  #v(0.8cm)

  #text(size: 18pt, weight: "bold")[
Marlon : All in One SaaS tool to Start an E-Commerce Business
  ]

  #v(0.5cm)

  #text(size: 11pt, style: "italic")[
    Design and Implementation of a Multi-Tenant E-Commerce SaaS Platform \
    for the Algerian Market
  ]

  #v(1.5cm)

  #grid(
    columns: (1fr, 1fr),
    gutter: 1cm,
    align(left)[
      #text(weight: "bold")[Présenté par :] \
      #v(0.2cm)
      Belkhiri Abdessamad \
      Amin Toubal Sghir \
      Bougandoura Abdelhak
    ],
    align(right)[
      #text(weight: "bold")[Encadreur :] \
      #v(0.2cm)
      Mr. SIACI Redouane
    ],
  )

  #v(1cm)
  #line(length: 80%, stroke: 0.4pt)
  #v(0.4cm)

  #text(weight: "bold")[Jury :]
  #v(0.3cm)

  #table(
    columns: (3.5cm, 1fr),
    [*Role*],        [*Name*],
    [Examinateur],   [Dr. BOUSTIL Amel],
    [Examinateur],   [Dr. DJERBI Rachid],
    [Encadreur],     [Mr. SIACI Redouane],
  )

  #v(1cm)

  #text(weight: "bold")[Année universitaire :] 2025 – 2026 \
  #v(0.2cm)
  #text(size: 10pt)[Date de soutenance : 17 Juin 2026]
]

#pagebreak()

// ═══════════════════════════════════════════════════════════════
//  FRONT MATTER  (roman numerals  i, ii, iii …)
// ═══════════════════════════════════════════════════════════════

#set page(
  numbering: "i",
  number-align: center,
  header: [
    #set text(size: 10pt)
    #align(right, emph[Marlon — Mémoire de Licence, UMBB 2025–2026])
    #v(-0.3cm)
    #line(length: 100%, stroke: 0.4pt)
  ],
  footer: none,
)
#counter(page).update(1)

// ── Front matter section title helper ─────────────────────────
#let fm-title(t) = {
  align(center)[
    #v(1cm)
    #text(size: 15pt, weight: "bold")[#t]
    #v(0.2cm)
    #line(length: 35%, stroke: 0.7pt)
    #v(0.8cm)
  ]
}

// ── Acknowledgements ──────────────────────────────────────────

#fm-title[Acknowledgements]

We would like to express our sincere gratitude to our supervisor,
*Mr. SIACI Redouane*, for his guidance, valuable advice, and availability
throughout the realization of this project.

We also thank the entire teaching and administrative staff of the
*University M'Hamed Bougara of Boumerdès*, and in particular the
Department of Computer Science, for the solid training provided to us
during these years of study.

#pagebreak()

// ── Abstract — English ────────────────────────────────────────

#fm-title[Abstract]

Marlon is a multi-tenant Software-as-a-Service (SaaS) e-commerce platform
designed for the Algerian market. It allows Commerce Businesses to launch
and manage professional online stores without any technical knowledge.
Many sellers in Algeria face common questions: How to create an e-commerce
website? How to manage local Cash on Delivery orders with delivery
integrations? How do they pay for these tools? Marlon provides an
e-commerce website builder tool that answers all three. It includes store
creation, product management, real-time order operations, COD-native
checkout, Algerian delivery integrations (ZR Express, Yalidine), team
collaboration, and a freemium billing model, all within a single hosted
platform. This thesis documents the problem context, the architectural
decisions, the technology stack, the security model, and the engineering
decisions made during the design and implementation of the system.

#v(0.5cm)
*Keywords:* SaaS, multi-tenant, e-commerce, COD, Algeria, Convex,
Next.js, serverless, delivery integration, freemium.

#pagebreak()

// ── Résumé — Français ─────────────────────────────────────────

#fm-title[Résumé]

Marlon est une plateforme SaaS (Software-as-a-Service) de commerce
électronique multi-tenant conçue spécifiquement pour le marché algérien.
Elle permet aux petites et micro-entreprises de créer et gérer des
boutiques en ligne entièrement fonctionnelles sans aucune compétence
technique ni infrastructure propre. La plateforme répond à trois obstacles
structurels du commerce numérique en Algérie : la prédominance du paiement
à la livraison (COD) comme seul moyen de paiement pratique, l'absence
d'intégrations avec les prestataires de livraison locaux, et le coût élevé
du développement d'une solution e-commerce personnalisée. Marlon offre la
création de boutiques, la gestion des produits, la gestion des commandes en
temps réel, un parcours d'achat natif COD, des intégrations avec les
transporteurs algériens (ZR Express, Yalidine), la collaboration en équipe,
et un modèle freemium — le tout au sein d'une seule plateforme hébergée.
Ce mémoire documente le contexte du problème, les décisions architecturales,
la pile technologique, le modèle de sécurité et les compromis techniques
effectués lors de la conception et de l'implémentation du système.

#v(0.5cm)
*Mots-clés :* SaaS, multi-tenant, e-commerce, COD, Algérie, Convex,
Next.js, serverless, intégration livraison, freemium.

#pagebreak()

// ── ملخص — Arabic (RTL) ───────────────────────────────────────

#fm-title[#text(font: ar-font)[ملخص]]

#block(width: 100%)[
  #set text(dir: rtl, lang: "ar", font: ar-font)
  #set par(leading: 0.9em)
  #set block(spacing: 1.4em)

  مارلون هي منصة تجارة إلكترونية متعددة المستأجرين (Multi-Tenant SaaS)
  مصممة خصيصاً للسوق الجزائرية. تتيح للشركات الصغيرة والمصغّرة إنشاء
  وإدارة متاجر إلكترونية متكاملة دون الحاجة إلى أي معرفة تقنية أو بنية
  تحتية خاصة. تعالج المنصة ثلاثة عوائق هيكلية في التجارة الرقمية
  بالجزائر: هيمنة الدفع عند الاستلام (COD) باعتباره الوسيلة العملية
  الوحيدة للدفع، وغياب التكاملات مع شركات التوصيل المحلية، والتكلفة
  المرتفعة لبناء حل تجارة إلكترونية مخصص. تقدم مارلون إنشاء المتاجر،
  وإدارة المنتجات، وإدارة الطلبات في الوقت الفعلي، ومسار دفع مدمج للدفع
  عند الاستلام، وتكاملات مع شركات التوصيل الجزائرية (ZR Express وYalidine)،
  والتعاون الجماعي، ونموذج مجاني مع اشتراك مدفوع — كل ذلك ضمن منصة واحدة
  مستضافة. يوثّق هذا المذكرة سياق المشكلة، والقرارات المعمارية، والمنظومة
  التقنية، ونموذج الأمان، والمقايضات الهندسية التي أُجريت خلال تصميم
  وتنفيذ النظام.

  #v(0.5cm)
  *الكلمات المفتاحية:* SaaS، متعدد المستأجرين، تجارة إلكترونية، COD،
  الجزائر، Convex، Next.js، serverless، تكامل التوصيل، freemium.
]

#pagebreak()

// ── Table of Contents ─────────────────────────────────────────

#{
  show outline.entry: set text(size: 10pt)
  show outline.entry: set par(leading: 0.4em)

  outline(
    title: text(size: 12pt, weight: "bold")[Table of Contents],
    indent: auto,
    depth: 2,
  )
}

#pagebreak()

// ── List of Figures ───────────────────────────────────────────

#outline(
  title: [List of Figures],
  target: figure.where(kind: image),
)

#pagebreak()

// ── List of Tables ────────────────────────────────────────────

#outline(
  title: [List of Tables],
  target: figure.where(kind: table),
)

#pagebreak()

// ── List of Abbreviations ─────────────────────────────────────

#fm-title[List of Abbreviations]

#columns(2, gutter: 1cm)[
  #set par(leading: 0.55em, spacing: 0.8em)
  #set text(size: 10.5pt)

  *API* — Application Programming Interface \
  *ARPU* — Average Revenue Per User \
  *BOFU* — Bottom of Funnel \
  *CAC* — Customer Acquisition Cost \
  *COD* — Cash on Delivery \
  *CRUD* — Create, Read, Update, Delete \
  *CSS* — Cascading Style Sheets \
  *DZD* — Algerian Dinar \
  *ER* — Entity-Relationship \
  *EURL* — Entreprise Unipersonnelle à Responsabilité Limitée \
  *GMV* — Gross Merchandise Value \
  *GTM* — Go-to-Market \
  *HTTP / HTTPS* — HyperText Transfer Protocol (Secure) \
  *ISR* — Incremental Static Regeneration \
  *JWT* — JSON Web Token \
  *LTV* — Lifetime Value \
  *MOFU* — Middle of Funnel \
  *MRR* — Monthly Recurring Revenue \
  *MVC* — Model-View-Controller \
  *PFE* — Projet de Fin d'Études \
  *REST* — Representational State Transfer \
  *SaaS* — Software as a Service \
  *SAM* — Serviceable Available Market \
  *SARL* — Société à Responsabilité Limitée \
  *SDK* — Software Development Kit \
  *SEO* — Search Engine Optimization \
  *SOM* — Serviceable Obtainable Market \
  *SSR* — Server-Side Rendering \
  *SWOT* — Strengths, Weaknesses, Opportunities, Threats \
  *TAM* — Total Addressable Market \
  *TOFU* — Top of Funnel \
  *TOWS* — Threats, Opportunities, Weaknesses, Strengths \
  *UI* — User Interface \
  *UML* — Unified Modeling Language \
  *UMBB* — Université M'Hamed Bougara de Boumerdès \
  *URL* — Uniform Resource Locator \
  *UX* — User Experience \
  *WebSocket* — Web Socket Protocol (full-duplex communication) \
]

#pagebreak()

// ═══════════════════════════════════════════════════════════════
//  MAIN CHAPTERS  (arabic page numbers  1, 2, 3 …)
// ═══════════════════════════════════════════════════════════════

#set page(
  numbering: "1",
  number-align: center,
  header: context {
    let h1s = query(heading.where(level: 1))
                .filter(h => h.location().page() <= here().page())
    if h1s.len() > 0 {
      let ch = h1s.last()
      set text(size: 10pt)
      align(right, emph[#ch.body])
      v(-0.3cm)
      line(length: 100%, stroke: 0.4pt)
    }
  },
  footer: none,
)
#counter(page).update(1)

#include "chapters/ch1.typ"
#include "chapters/ch2.typ"
#include "chapters/ch3.typ"
#include "chapters/ch4.typ"
#include "chapters/ch5.typ"

// ═══════════════════════════════════════════════════════════════
//  BACK MATTER
// ═══════════════════════════════════════════════════════════════

#include "chapters/backmatter.typ"
