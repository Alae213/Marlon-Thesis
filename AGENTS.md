# AGENTS.md — Marlon Thesis

## Project Overview

This is an academic thesis (Mémoire de Licence Professionnelle) for UMBB Algeria. It documents the design and implementation of **Marlon**, a multi-tenant SaaS e-commerce platform for the Algerian market. The entire thesis is written in Markdown (Obsidian vault), with no application source code in this directory.

## File Structure

```
00.FrontMatter.md      — Cover, abstracts (EN/FR/AR), TOC, figures/tables/abbreviations
01.ProjectPresentation.md  — Context, problem, solution, objectives, market opportunity
02.SystemDesign.md         — UX personas, requirements (MoSCoW), UML diagrams (use case, sequence, class, ER)
03.TechnicalArch.md        — Stack decisions, frontend/backend architecture, auth, security, deployment
04.BusinessPlan.md         — Market analysis, business model canvas, pricing, competitive analysis, roadmap
05.BackMatter.md           — Conclusion, future work, references, appendices (schema, state machine, glossary)
```

## Conventions

### File Naming
- `##.DescriptiveName.md` — two-digit chapter number + dot + PascalCase name
- Front matter is `00`, back matter is `05`
- No spaces in filenames

### Heading Hierarchy
- `#` = chapter title (only one per file)
- `##` = major section (e.g., `## 1.1 Introduction`)
- `###` = subsection (e.g., `### 1.3.2 Barrier 1`)
- `####` = sub-subsection (e.g., `#### Actor: Solo Merchant`)

### Formatting
- **Bold** for key terms and emphasis
- `code` for function names, file paths, table/field names
- Tables use GFM pipe syntax with alignment dashes
- Horizontal rules `---` between major sections
- Block quotes for persona descriptions, interview questions, and testable claims

### Citations & References
- Numbered inline style: `[1]`, `[2]`, `[3]`
- Full references in `05.BackMatter.md` under `## References`
- Subdivided by type: Academic/Technical, Platform Documentation, Market/Industry, Internal Project
- Include author, year, title, publisher/venue

### Figures & Tables
- Numbered per-chapter: `Figure 1.1`, `Figure 2.1`, `Table 3.1`
- Caption format: `**Figure X.Y — Description**` (bold, below the figure)
- Source attribution below caption in italics where applicable
- All figures and tables listed in `00.FrontMatter.md` under List of Figures / List of Tables

### Mermaid Diagrams
- Wrapped in ` ```mermaid ` blocks
- Use `graph TD` for use case diagrams, `sequenceDiagram` for sequences, `classDiagram` for class models, `erDiagram` for ER, `stateDiagram-v2` for state machines, `graph TB` / `graph LR` for architecture diagrams
- Participant names are short abbreviations (C, NJ, CV, M, P, DB, etc.)
- Alt/else blocks for conditional flows in sequence diagrams

### Language
- Primary: English (body text)
- Secondary: French (cover page, acknowledgements, résumé)
- Tertiary: Arabic (ملخص)
- Academic register: formal but clear, first-person acceptable (`I` / `we`)
- Technical terms in English preserved within French sections

### Abbreviations
- Defined once in `00.FrontMatter.md` under List of Abbreviations
- Spell out first use in each chapter, then use abbreviation

### Cross-References
- Internal: `Chapter X`, `Section X.Y.Z`, `Table X.Y`, `Figure X.Y`
- Forward references: `*Next: Chapter X — Title*` at chapter ends
- Backward: `(see Section X.Y.Z)` parenthetical

## Build / Lint / Test

This is a **plain Markdown (Obsidian) document collection** — there is no build system, no package.json, no tests, and no linting configuration. No commands are needed.

If converting to PDF/DOCX, use:
- **Pandoc**: `pandoc 00.FrontMatter.md 01.*.md 02.*.md 03.*.md 04.*.md 05.*.md -o thesis.pdf --pdf-engine=xelatex`
- **Obsidian**: Export individually or use a community plugin (e.g., PDF Export, Pandoc Plugin)

## Style Notes for AI Agents

- Preserve existing naming: `storeId`, `clerkUserId`, `StoreMembership`, `OrderDigest`, `paymentEvidence`, `deliveryCredentials` (camelCase for DB fields, PascalCase for table/class names)
- Keep Mermaid diagrams clean — minimize node labels, use short IDs
- Tables must have consistent column alignment throughout
- Do NOT use emojis anywhere in thesis text
- Never change file naming convention or heading hierarchy
- Maintain the three-language abstract format (EN → FR → AR) in FrontMatter
- Keep appendices lettered (Appendix A, B, C, D, E)
- Do not add inline comments or HTML comments to markdown files
