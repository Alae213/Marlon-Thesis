#!/usr/bin/env bash
# render-diagrams.sh — Render all ch2 diagrams to PNG
# Run from the thesis/ directory:  bash render-diagrams.sh
#
# Requirements:
#   - Java + plantuml.jar  (for 8 use case diagrams)
#   - mmdc (Mermaid CLI)   (for 12 Mermaid diagrams)
#     Install:  npm install -g @mermaid-js/mermaid-cli
#               OR use:  npx @mermaid-js/mermaid-cli
#
# Set PLANTUML_JAR to the path of your plantuml.jar file:
PLANTUML_JAR="${PLANTUML_JAR:-$HOME/plantuml.jar}"

FIGURES_DIR="$(dirname "$0")/figures"

# ── Verify tools ─────────────────────────────────────────────────────────────

if [ ! -f "$PLANTUML_JAR" ]; then
  echo "ERROR: plantuml.jar not found at: $PLANTUML_JAR"
  echo "Download from https://plantuml.com/download and set PLANTUML_JAR=/path/to/plantuml.jar"
  exit 1
fi

if ! command -v mmdc &>/dev/null && ! command -v npx &>/dev/null; then
  echo "ERROR: mmdc (Mermaid CLI) not found."
  echo "Install with:  npm install -g @mermaid-js/mermaid-cli"
  exit 1
fi

# Use mmdc if available, otherwise fall back to npx
if command -v mmdc &>/dev/null; then
  MMDC="mmdc"
else
  MMDC="npx --yes @mermaid-js/mermaid-cli/src/cli.js"
fi

# ── PlantUML — 8 use case diagrams ───────────────────────────────────────────

echo "Rendering PlantUML diagrams..."

PUML_FILES=(
  "ch2-uc-general"
  "ch2-uc-store-mgmt"
  "ch2-uc-team"
  "ch2-uc-orders"
  "ch2-uc-storefront"
  "ch2-uc-reports"
  "ch2-uc-onboarding"
  "ch2-uc-billing"
)

for name in "${PUML_FILES[@]}"; do
  echo "  → $name.png"
  java -jar "$PLANTUML_JAR" \
    -tpng \
    "$FIGURES_DIR/$name.puml"
done

# ── Mermaid — 12 diagrams ─────────────────────────────────────────────────────

echo "Rendering Mermaid diagrams..."

MMD_FILES=(
  "ch2-seq-1"
  "ch2-seq-2"
  "ch2-seq-3"
  "ch2-seq-4"
  "ch2-seq-5"
  "ch2-seq-6"
  "ch2-seq-7"
  "ch2-seq-8"
  "ch2-seq-9"
  "ch2-state-order"
  "ch2-class"
  "ch2-er"
)

for name in "${MMD_FILES[@]}"; do
  echo "  → $name.png"
  PUPPETEER_EXECUTABLE_PATH="${CHROME_PATH:-/c/Program Files/Google/Chrome/Application/chrome.exe}" \
  $MMDC \
    --input "$FIGURES_DIR/$name.mmd" \
    --output "$FIGURES_DIR/$name.png" \
    --width 1600 \
    --backgroundColor white
done

# ── Mermaid — 13 ch3 diagrams ────────────────────────────────────────────────

echo "Rendering ch3 Mermaid diagrams..."

CH3_MMD_FILES=(
  "ch3-arch-overview"
  "ch3-convex-model"
  "ch3-auth-oauth"
  "ch3-delivery-cred-setup"
  "ch3-delivery-dispatch"
  "ch3-billing-overview"
  "ch3-billing-chargily"
  "ch3-mobile-arch"
  "ch3-sitemap-web"
  "ch3-sitemap-mobile"
  "ch3-flow-customer"
  "ch3-flow-orders"
  "ch3-flow-store-setup"
)

for name in "${CH3_MMD_FILES[@]}"; do
  echo "  → $name.png"
  PUPPETEER_EXECUTABLE_PATH="${CHROME_PATH:-/c/Program Files/Google/Chrome/Application/chrome.exe}" \
  $MMDC \
    --input "$FIGURES_DIR/$name.mmd" \
    --output "$FIGURES_DIR/$name.png" \
    --width 1600 \
    --backgroundColor white
done

# ── Done ──────────────────────────────────────────────────────────────────────

echo ""
echo "Done. Check thesis/figures/ for the 33 PNG files (20 ch2 + 13 ch3)."
echo "Next step: run 'typst compile thesis.typ thesis.pdf' to verify."
