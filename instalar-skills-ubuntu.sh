#!/usr/bin/env bash
# Instala en el Ubuntu nuevo los mismos marketplaces y plugins (skills) que tenías
# en el portátil Windows. Ejecutar DESPUÉS de instalar Claude Code.
#
# Uso:
#   chmod +x instalar-skills-ubuntu.sh
#   ./instalar-skills-ubuntu.sh

set -e

echo "== 1/2: Añadiendo marketplaces =="
claude plugin marketplace add alirezarezvani/claude-skills || echo "  (ya estaba añadido, sigo)"
claude plugin marketplace add anthropics/claude-code || echo "  (ya estaba añadido, sigo)"
claude plugin marketplace add https://github.com/affaan-m/ECC.git || echo "  (ya estaba añadido, sigo)"
claude plugin marketplace add bradautomates/claude-video || echo "  (ya estaba añadido, sigo)"

echo ""
echo "== Marketplaces registrados ahora =="
claude plugin marketplace list

echo ""
echo "== 2/2: Instalando plugins (91) =="

PLUGINS=(
  a11y-audit@claude-code-skills
  aeo@claude-code-skills
  agent-harness@claude-code-skills
  agenthub@claude-code-skills
  agile-product-owner@claude-code-skills
  andreessen@claude-code-skills
  apple-hig-expert@claude-code-skills
  arquiteto-de-empresa@claude-code-skills
  autoresearch-agent@claude-code-skills
  behuman@claude-code-skills
  business-growth-skills@claude-code-skills
  business-investment-advisor@claude-code-skills
  business-operations-skills@claude-code-skills
  c-level-agents@claude-code-skills
  c-level-skills@claude-code-skills
  capture-skill@claude-code-skills
  caveman@claude-code-skills
  chaos-engineering@claude-code-skills
  chief-ai-officer-advisor@claude-code-skills
  chief-customer-officer-advisor@claude-code-skills
  chief-data-officer-advisor@claude-code-skills
  claude-coach@claude-code-skills
  code-to-prd@claude-code-skills
  code-tour@claude-code-skills
  collab-proof@claude-code-skills
  commercial-skills@claude-code-skills
  compliance-os@claude-code-skills
  compliance-team-eu-ai-act@claude-code-skills
  compliance-team-iso42001@claude-code-skills
  data-quality-auditor@claude-code-skills
  deep-research@claude-code-skills
  deep-work@claude-code-skills
  demo-video@claude-code-skills
  docker-development@claude-code-skills
  dossier@claude-code-skills
  ecc@ecc
  email-pair@claude-code-skills
  engineering-advanced-skills@claude-code-skills
  engineering-skills@claude-code-skills
  executive-mentor@claude-code-skills
  fable-goal@claude-code-skills
  feature-flags-architect@claude-code-skills
  finance-skills@claude-code-skills
  frontend-design@claude-code-plugins
  general-counsel-advisor@claude-code-skills
  google-workspace-cli@claude-code-skills
  grants@claude-code-skills
  grill-me@claude-code-skills
  grill-with-docs@claude-code-skills
  handoff-engineering@claude-code-skills
  handoff-productivity@claude-code-skills
  helm-chart-builder@claude-code-skills
  karpathy-coder@claude-code-skills
  kubernetes-operator@claude-code-skills
  landing@claude-code-skills
  litreview@claude-code-skills
  llm-cost-optimizer@claude-code-skills
  llm-wiki@claude-code-skills
  markdown-html-skills@claude-code-skills
  marketing-skills@claude-code-skills
  meetings@claude-code-skills
  notebooklm@claude-code-skills
  patent@claude-code-skills
  pm-skills@claude-code-skills
  product-skills@claude-code-skills
  prompt-governance@claude-code-skills
  pulse@claude-code-skills
  pw@claude-code-skills
  ra-qm-skills@claude-code-skills
  reflect-skill@claude-code-skills
  research-ops-skills@claude-code-skills
  research-orchestrator@claude-code-skills
  research-summarizer@claude-code-skills
  roast@claude-code-skills
  security-guidance@claude-code-skills
  self-improving-agent@claude-code-skills
  skillopt-sleep@claude-code-skills
  slo-architect@claude-code-skills
  snowflake-development@claude-code-skills
  statistical-analyst@claude-code-skills
  syllabus@claude-code-skills
  terraform-patterns@claude-code-skills
  universal-scraping-architect@claude-code-skills
  video-content-strategist@claude-code-skills
  vpe-advisor@claude-code-skills
  watch@claude-video
  weekly-review@claude-code-skills
  workflow-builder@claude-code-skills
  write-a-skill@claude-code-skills
  youtube-full@claude-code-skills
  zero-hallucination-coder@claude-code-skills
)

FALLOS=()
for p in "${PLUGINS[@]}"; do
  echo "  -> instalando $p"
  if ! claude plugin install "$p"; then
    FALLOS+=("$p")
  fi
done

echo ""
if [ ${#FALLOS[@]} -eq 0 ]; then
  echo "Listo: los 91 plugins se instalaron sin errores."
else
  echo "Terminado con algunos fallos (revisa el nombre del marketplace con 'claude plugin marketplace list'):"
  printf '  - %s\n' "${FALLOS[@]}"
fi
