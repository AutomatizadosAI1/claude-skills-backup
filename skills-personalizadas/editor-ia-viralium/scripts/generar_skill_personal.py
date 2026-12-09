#!/usr/bin/env python3
"""Genera la skill personal "mi-editor-<slug>" a partir de perfil.json.

    python3 generar_skill_personal.py --perfil "<Editor IA>/perfil.json"

Escribe ~/.claude/skills/mi-editor-<slug>/SKILL.md (o en $CLAUDE_SKILLS_DIR) y marca
perfil_completo en ~/.editor-ia-viralium/config.json. Si la skill ya existía, guarda la anterior
como SKILL.anterior.md.
"""
import argparse
import json
import os
import re
import sys
import unicodedata
from pathlib import Path

SKILL_DIR = Path(__file__).resolve().parent.parent
POR_DEFECTO = "(sin definir: pregúntalo o sácalo de la guía)"


def slugify(texto: str) -> str:
    t = unicodedata.normalize("NFKD", texto).encode("ascii", "ignore").decode()
    return re.sub(r"[^a-z0-9]+", "-", t.lower()).strip("-") or "mi-marca"


def valor(v) -> str:
    if isinstance(v, list):
        v = ", ".join(str(x) for x in v if str(x).strip())
    v = str(v or "").strip()
    return v or POR_DEFECTO


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--perfil", required=True)
    a = ap.parse_args()

    perfil_path = Path(a.perfil).expanduser().resolve()
    p = json.loads(perfil_path.read_text(encoding="utf-8"))
    p["slug"] = slugify(p.get("slug") or p.get("marca") or p.get("nombre") or "")
    p.setdefault("espacio", str(perfil_path.parent))
    p.setdefault("guia_estilo", "Referentes/guia-de-estilo.md")
    if not p.get("marca"):
        p["marca"] = p.get("nombre") or p["slug"]
    if not p.get("nombre"):
        p["nombre"] = p["marca"]

    if str(p.get("idioma", "")).strip().lower() in ("", "es", "es-es", "español"):
        p["idioma"] = "español de España"

    plantilla = (SKILL_DIR / "templates" / "skill-personal.md").read_text(encoding="utf-8")
    if not str(p.get("usuario") or "").strip():  # sin @, fuera el paréntesis
        plantilla = plantilla.replace(" ({{usuario}})", "")
    texto = re.sub(r"\{\{(\w+)\}\}", lambda m: valor(p.get(m.group(1))), plantilla)
    # en la descripción del frontmatter no queremos el texto de relleno
    texto = texto.replace(f"cuando {POR_DEFECTO} diga", "cuando la persona diga")

    skills_dir = Path(os.environ.get("CLAUDE_SKILLS_DIR", Path.home() / ".claude" / "skills"))
    destino = skills_dir / f"mi-editor-{p['slug']}"
    destino.mkdir(parents=True, exist_ok=True)
    skill_md = destino / "SKILL.md"
    if skill_md.exists():
        skill_md.replace(destino / "SKILL.anterior.md")
    skill_md.write_text(texto, encoding="utf-8")

    estado = Path(os.environ.get("EDITOR_IA_HOME", Path.home() / ".editor-ia-viralium")) / "config.json"
    cfg = json.loads(estado.read_text(encoding="utf-8")) if estado.exists() else {}
    cfg.update({"perfil_completo": True, "slug": p["slug"], "skill_personal": str(destino), "espacio": p["espacio"]})
    estado.parent.mkdir(parents=True, exist_ok=True)
    estado.write_text(json.dumps(cfg, ensure_ascii=False, indent=2), encoding="utf-8")

    faltan = sorted({m for m in re.findall(r"\{\{(\w+)\}\}", plantilla) if not str(p.get(m) or "").strip()})
    print(f"Skill personal creada: {skill_md}")
    print(f"Nombre para invocarla: /mi-editor-{p['slug']}")
    if faltan:
        print("Campos vacíos en perfil.json (puedes completarlos y volver a ejecutar): " + ", ".join(faltan))
    guia = Path(p["espacio"]) / p["guia_estilo"]
    if not guia.exists():
        print(f"Aviso: todavía no existe la guía de estilo en {guia}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
