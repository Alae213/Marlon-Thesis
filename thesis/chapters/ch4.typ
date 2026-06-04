// Chapter 4 — Brand Identity

// ── Helper: brand image placeholder ──────────────────────────────────────
#let brand-placeholder(caption-text) = figure(
  rect(
    width: 100%, height: 6cm,
    fill: luma(230),
    stroke: luma(180),
    align(center + horizon,
      text(fill: luma(120), size: 10pt, caption-text),
    ),
  ),
  caption: caption-text,
)


= Brand Identity

== Introduction

Brand identity is the visual system that makes a product recognizable and
trustworthy before a user reads a single word. For Marlon, we designed that
system from the ground up.

#v(0.6em)

The target user is an Algerian merchant who already sells offline and wants to
move online. That person knows how to sell. The technology side creates
hesitation. Most e-commerce tools look and feel like they were built for
developers. The Marlon brand was designed to communicate something different
from the first glance.

#v(0.6em)

The logo starts with a deliberate break from the category. Every competing
platform uses a bag, a cart, or a store icon. Marlon uses sunglasses. The
choice is functional: sunglasses are an everyday object, something anyone can
buy, something people already notice and remember in real life. That familiarity
acts as a memory trigger. It also removes the technical weight that makes
merchants hesitate.

#v(0.6em)

This chapter documents the full identity system: logo primary, logo variations,
clear space rules, color palette, typography, iconography, and brand
applications across the platform and marketing materials.

== Logo Primary

The Marlon logo consists of two elements: a sunglasses icon on the left and
the wordmark "Marlon" on the right. The horizontal lockup is the primary
arrangement used across all main touchpoints.

#v(0.6em)

The icon is a flat pair of sunglasses — two lens shapes joined at the bridge,
straight bottom edge, minimal geometry. It exists in two forms: a bare mark on
a transparent background, and the same mark placed inside a white
rounded-square container. The container version is used for the mobile app
icon. The bare version is used everywhere else.

#v(0.6em)

The wordmark is set in Inter SemiBold, mixed case, in black. Inter was selected
for its legibility at small sizes and its clean geometric structure that holds
contrast against the icon without competing with it.

#v(0.6em)

Naming the platform followed the same constraints as the icon. The name had to
be short, easy to pronounce in Arabic, French, and English, and carry meaning
without explanation. Marlon means "little warrior" — someone with no experience
who still executes at a high level. That meaning maps directly to the target
user: an offline merchant with no technical background, launching online for
the first time.

#v(0.6em)

The sunglasses icon comes from our own story. The first e-commerce business we
ran was selling glasses online. That experience put us face to face with every
problem small sellers in Algeria encounter — fragmented tools, unreliable
logistics, no unified management interface. We built Marlon to solve those
problems. The icon carries that origin, and as a universally recognized
everyday object, it also works as a memory trigger that keeps the brand visible
beyond the screen.

#brand-placeholder("Marlon Primary Logo")

== Logo Variations

The primary lockup is not the only form the Marlon logo takes. Variations exist
to keep the brand consistent across different contexts, surfaces, and
constraints — without compromising recognition.

=== Variant Colors

The Marlon logo is not locked to black and white. The icon adapts to any color,
which means the brand can match any business style, tone, or industry without
losing its identity. A fashion store, a tech shop, a food brand — the mark
holds across all of them. The only constraint is contrast. Whatever color is
used, the logo must remain clearly legible against its background.

#brand-placeholder("Logo Color Variants")

=== Horizontal

The standard lockup — icon on the left, wordmark on the right. Used as the
first introduction of the brand on any surface: website header, email
signature, social media profile, printed materials.

#brand-placeholder("Horizontal Lockup")

=== Symbol Only

The bare sunglasses mark without the wordmark. Used once the brand is already
established in context — app icon, favicon, loading states, stickers, and any
placement where the wordmark would be too small to read.

#brand-placeholder("Symbol Only")

=== Reversed

White logo on a dark background. Used for dark mode interfaces, dark
merchandise, and dark signage. Applies to both the horizontal lockup and the
symbol-only mark.

#brand-placeholder("Reversed Logo")

== Clear Space

Every logo variation requires a protected zone around it. We defined a minimum
clear space equal to the height of the icon container. No text, graphic, or UI
element enters that zone on any side. The space scales with the logo — the
ratio stays constant regardless of size.

#v(0.6em)

This rule exists for one reason: the logo needs room to read. When other
elements crowd the mark, the eye loses the boundary between the logo and the
surrounding content. The clear space forces that separation at every scale.

#brand-placeholder("Clear Space Diagram")

== Incorrect Usage

The logo works because its proportions, colors, and geometry are precise. Any
modification — even a small one — breaks what makes it recognizable. The
following usages are prohibited:

#v(0.6em)

- Do not stretch or skew the logo in any direction
- Do not rotate the mark
- Do not apply strokes, outlines, shadows, or any visual effects
- Do not use colors that clash with the background or reduce legibility
- Do not place the logo on low-contrast or busy backgrounds
- Do not rearrange the symbol and wordmark positions

#brand-placeholder("Incorrect Usage Examples")

== Color Palette

The Marlon palette is built on two axes: blue and neutral. Blue carries the
brand energy — from the bright primary `#00ACFF` down to the deep navy
`#003D80`. Neutrals handle everything else — backgrounds, text, borders, and
surfaces — running from near-white `#FAFAFA` to pure black `#000000`.

#v(0.6em)

*Blues* — `#00ACFF` · `#0077CC` · `#003D80`

*Blue Tints* — `#F0F5FB` · `#D6E4FA` · `#B4CAF5` · `#7FA2F8` · `#4772FF`

*Neutrals* — `#FAFAFA` · `#EFEFEF` · `#D6D6D6` · `#9BA1A2` · `#757778` · `#353737` · `#1D1E1F` · `#131415` · `#000000`

#brand-placeholder("Color Palette")

== Typography

We chose Nunito as the Marlon typeface. Its rounded letterforms match the
brand's friendly character, and its full weight range covers every UI context
from captions to display headlines.

#v(0.6em)

The type scale has five levels, all implemented as semantic CSS classes:

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: (left, center, center, left),
    table.header([*Level*], [*Size*], [*Weight*], [*Usage*]),
    [Caption],      [12px],      [400], [Labels, badges, timestamps],
    [Body Small],   [14px],      [500], [Secondary body, form labels],
    [Body],         [16px],      [400], [Primary body copy],
    [Title],        [28.8px],    [700], [Section and page titles],
    [Display],      [56--72px],  [700], [Hero and marquee headlines],
  ),
  caption: "Type Scale",
)

#brand-placeholder("Typography Specimen")

== Iconography

Icons across the Marlon platform are drawn from the Hugeicons library. We
chose Hugeicons for its friendly, rounded style — the icons match the brand
tone without feeling corporate or heavy. Every icon in the interface comes from
the same library, which keeps the visual language consistent from the first
screen to the last.

#brand-placeholder("Iconography Set")

== Social Media Posters

We designed a set of social media posters to establish Marlon's presence before
launch. Each poster uses the same visual system — blue backgrounds, Nunito
typography, and the logo as the anchor. The goal was consistency: a user who
sees one poster and then visits the platform should recognize the same brand
immediately.

#brand-placeholder("Social Media Posters")

== Mockups Gallery

The mockups show the Marlon brand applied outside the platform — across
physical events, device surfaces, and marketing materials. Each application
uses the same visual system without modification. The brand holds at every
scale and in every context, which is the baseline requirement before any
go-to-market activity.

#brand-placeholder("Brand Mockup 1")

#brand-placeholder("Brand Mockup 2")

#brand-placeholder("Brand Mockup 3")

== Conclusion

Every element in this chapter was a decision. The name was chosen for how it
sounds across three languages and what it means. The sunglasses came from our
own experience as sellers. The colors came from a deliberate choice to use blue
as energy and neutrals as structure. The typeface was picked for its character,
not convenience. The icons came from a library that matched the brand, not the
first result in a search.

#v(0.6em)

A brand identity built this way holds. When every piece has a reason, the
system stays consistent under pressure — across screens, surfaces, team
members, and time.
