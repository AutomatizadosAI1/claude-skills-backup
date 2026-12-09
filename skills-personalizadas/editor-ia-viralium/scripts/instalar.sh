#!/usr/bin/env bash
# Instalador del Editor IA Viralium (Mac y Linux).
#   bash instalar.sh              instala herramientas + skills
#   bash instalar.sh --verificar  solo comprueba qué hay instalado
#   bash instalar.sh --solo-skills  no toca programas del sistema, solo las skills
#
# Códigos de salida: 0 todo bien · 1 falló algo (ver log) · 3 necesita contraseña / Homebrew (lo hace la persona)
set -u

SKILLS_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
ESTADO_DIR="${EDITOR_IA_HOME:-$HOME/.editor-ia-viralium}"
LOG="$ESTADO_DIR/instalacion.log"
MODO="instalar"
case "${1:-}" in
  --verificar) MODO="verificar" ;;
  --solo-skills) MODO="solo-skills" ;;
esac

REPO_REELS="https://github.com/itpartypattaya/reels-montage.git"
REPO_HF="https://github.com/heygen-com/hyperframes.git"
REPO_REMOTION="https://github.com/remotion-dev/skills.git"
HF_CORE="hyperframes hyperframes-cli hyperframes-registry media-use"
PY_PKGS="faster-whisper Pillow opencv-python-headless"

mkdir -p "$ESTADO_DIR" "$SKILLS_DIR"
: > "$LOG.tmp" && mv "$LOG.tmp" "$LOG"

ok()   { printf '  \033[32m✔\033[0m %s\n' "$1"; }
warn() { printf '  \033[33m!\033[0m %s\n' "$1"; }
err()  { printf '  \033[31m✘\033[0m %s\n' "$1"; }
paso() { printf '\n\033[1m%s\033[0m\n' "$1"; }
run()  { echo "\$ $*" >> "$LOG"; "$@" >> "$LOG" 2>&1; }

OS="$(uname -s)"
FALLOS=0

# ---------- verificación ----------
verificar() {
  paso "Programas"
  local t
  for t in git ffmpeg ffprobe node npm npx python3 yt-dlp; do
    if command -v "$t" >/dev/null 2>&1; then ok "$t"; else err "$t no está"; FALLOS=$((FALLOS+1)); fi
  done
  if command -v node >/dev/null 2>&1; then
    local major; major="$(node -p 'process.versions.node.split(".")[0]' 2>/dev/null || echo 0)"
    if [ "${major:-0}" -lt 18 ]; then err "Node.js $major es antiguo (hace falta 18+)"; FALLOS=$((FALLOS+1)); fi
  fi
  paso "Librerías de Python"
  local mod
  for mod in faster_whisper PIL cv2; do
    if python3 -c "import $mod" >/dev/null 2>&1; then ok "$mod"; else warn "$mod no está (opcional pero recomendado)"; fi
  done
  paso "Skills en $SKILLS_DIR"
  local s
  for s in it-reelsmaker captions-overlay $HF_CORE remotion-best-practices remotion-captions remotion-render; do
    if [ -f "$SKILLS_DIR/$s/SKILL.md" ]; then ok "$s"; else err "$s no está"; FALLOS=$((FALLOS+1)); fi
  done
}

if [ "$MODO" = "verificar" ]; then
  verificar
  echo
  if [ "$FALLOS" -eq 0 ]; then echo "Todo listo."; exit 0; else echo "Faltan $FALLOS piezas."; exit 1; fi
fi

# ---------- 1. programas del sistema ----------
instalar_programas() {
  paso "1/3 Programas (git, ffmpeg, Node.js, Python, yt-dlp)"
  local falta=()
  command -v git     >/dev/null 2>&1 || falta+=(git)
  command -v ffmpeg  >/dev/null 2>&1 || falta+=(ffmpeg)
  command -v node    >/dev/null 2>&1 || falta+=(node)
  command -v python3 >/dev/null 2>&1 || falta+=(python)
  command -v yt-dlp  >/dev/null 2>&1 || falta+=(yt-dlp)
  if [ ${#falta[@]} -eq 0 ]; then ok "ya estaban todos"; return 0; fi

  if [ "$OS" = "Darwin" ]; then
    if ! command -v brew >/dev/null 2>&1; then
      for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$("$b" shellenv)"; done
    fi
    if ! command -v brew >/dev/null 2>&1; then
      err "Falta Homebrew (el instalador de programas de Mac). Necesita tu contraseña, así que hazlo tú:"
      echo
      echo '    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'
      echo
      echo "  Pégalo en la app Terminal, escribe tu contraseña (no se ve al escribir) y sigue lo que diga."
      echo "  Al terminar, vuelve a ejecutar este instalador."
      exit 3
    fi
    for p in "${falta[@]}"; do
      if run brew install "$p"; then ok "$p instalado"; else err "no se pudo instalar $p (ver $LOG)"; FALLOS=$((FALLOS+1)); fi
    done
  elif [ "$OS" = "Linux" ]; then
    local apt=() p
    for p in "${falta[@]}"; do
      case "$p" in node) apt+=(nodejs npm) ;; python) apt+=(python3 python3-pip python3-venv) ;; *) apt+=("$p") ;; esac
    done
    if command -v apt-get >/dev/null 2>&1 && sudo -n true 2>/dev/null; then
      run sudo apt-get update && run sudo apt-get install -y "${apt[@]}" && ok "instalados: ${falta[*]}" \
        || { err "falló apt-get (ver $LOG)"; FALLOS=$((FALLOS+1)); }
    else
      err "Necesito permisos de administrador. Ejecuta tú en una terminal:"
      echo
      echo "    sudo apt-get update && sudo apt-get install -y ${apt[*]}"
      echo
      exit 3
    fi
  else
    err "Sistema no reconocido ($OS). En Windows usa instalar.ps1."; exit 1
  fi
  hash -r
}

instalar_python() {
  paso "2/3 Librerías de Python (transcripción, imágenes, caras)"
  command -v python3 >/dev/null 2>&1 || { err "no hay python3"; FALLOS=$((FALLOS+1)); return; }
  # Python de Homebrew bloquea pip global (PEP 668): primero --user, luego --break-system-packages.
  if run python3 -m pip install --user --upgrade $PY_PKGS \
     || run python3 -m pip install --user --upgrade --break-system-packages $PY_PKGS; then
    ok "$PY_PKGS"
  else
    warn "no se pudieron instalar ($PY_PKGS). La edición funciona, pero sin transcripción local ni hojas de contacto. Ver $LOG"
  fi
}

# Copia una skill sustituyendo la versión anterior. Si había una carpeta que no instalamos nosotros, la respalda.
copiar_skill() {
  local origen="$1" nombre="$2" destino="$SKILLS_DIR/$2"
  [ -f "$origen/SKILL.md" ] || { err "$nombre: no encontré SKILL.md en el repo"; FALLOS=$((FALLOS+1)); return; }
  if [ -d "$destino" ] && [ ! -f "$destino/.editor-ia-viralium" ]; then
    local bk="$ESTADO_DIR/respaldo-$(date +%Y%m%d-%H%M%S)"
    mkdir -p "$bk" && mv "$destino" "$bk/" && warn "$nombre ya existía: copia de seguridad en $bk"
  fi
  rm -rf "$destino"
  cp -R "$origen" "$destino" && echo "instalada por editor-ia-viralium $(date +%F)" > "$destino/.editor-ia-viralium" && ok "$nombre"
}

instalar_skills() {
  paso "3/3 Skills (IT Reelsmaker, Embedded Captions, Remotion, HyperFrames, Media Use)"
  command -v git >/dev/null 2>&1 || { err "falta git"; FALLOS=$((FALLOS+1)); return; }
  local tmp; tmp="$(mktemp -d)"
  run git clone --depth 1 "$REPO_REELS" "$tmp/reels"       || { err "no pude descargar reels-montage"; FALLOS=$((FALLOS+1)); }
  run git clone --depth 1 "$REPO_HF" "$tmp/hyperframes"    || { err "no pude descargar hyperframes"; FALLOS=$((FALLOS+1)); }
  run git clone --depth 1 "$REPO_REMOTION" "$tmp/remotion" || { err "no pude descargar remotion skills"; FALLOS=$((FALLOS+1)); }

  [ -d "$tmp/reels" ] && copiar_skill "$tmp/reels/plugins/it-reelsmaker/skills/it-reelsmaker" it-reelsmaker
  if [ -d "$tmp/hyperframes" ]; then
    local s
    for s in $HF_CORE; do copiar_skill "$tmp/hyperframes/skills/$s" "$s"; done
    copiar_skill "$tmp/hyperframes/.claude/skills/captions-overlay" captions-overlay
  fi
  if [ -d "$tmp/remotion/skills" ]; then
    local d
    for d in "$tmp/remotion/skills"/*/; do copiar_skill "${d%/}" "$(basename "$d")"; done
  fi

  # versiones instaladas, para saber qué hay y poder actualizar
  {
    echo "{"
    echo "  \"fecha\": \"$(date +%F)\","
    for r in reels hyperframes remotion; do
      [ -d "$tmp/$r" ] && echo "  \"$r\": \"$(git -C "$tmp/$r" rev-parse --short HEAD 2>/dev/null)\","
    done
    echo "  \"skills_dir\": \"$SKILLS_DIR\""
    echo "}"
  } > "$ESTADO_DIR/versiones.json"
  rm -rf "$tmp"

  # deja el CLI de HyperFrames en caché (lo usan media-use y Embedded Captions para recortar el fondo)
  if command -v npx >/dev/null 2>&1; then
    run npx -y hyperframes --version && ok "CLI de HyperFrames listo" || warn "el CLI de HyperFrames se descargará la primera vez que se use"
  fi
}

marcar_instalado() {
  python3 - "$ESTADO_DIR/config.json" <<'PY' 2>>"$LOG" || true
import json, sys, pathlib
p = pathlib.Path(sys.argv[1])
cfg = json.loads(p.read_text()) if p.exists() else {}
cfg["instalado"] = True
p.write_text(json.dumps(cfg, ensure_ascii=False, indent=2))
PY
}

echo "Editor IA Viralium — instalador"
echo "Log detallado: $LOG"
[ "$MODO" = "instalar" ] && instalar_programas && instalar_python
instalar_skills
verificar

echo
if [ "$FALLOS" -eq 0 ]; then
  marcar_instalado
  echo "Instalación completa. Abre una sesión nueva de Claude para que cargue las skills."
  exit 0
else
  echo "Terminó con $FALLOS problema(s). Revisa $LOG"
  exit 1
fi
