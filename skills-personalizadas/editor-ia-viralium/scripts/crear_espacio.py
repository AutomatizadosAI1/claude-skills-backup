#!/usr/bin/env python3
"""Crea la carpeta de trabajo del Editor IA Viralium.

    python3 crear_espacio.py --base ~/Desktop [--nombre "Editor IA"]

Crea Material crudo/, Referentes/, Resultados/, el CLAUDE.md del proyecto y it-reelsmaker.json,
y guarda la ruta en ~/.editor-ia-viralium/config.json. No borra ni sobrescribe nada que ya exista.
"""
import argparse
import json
import os
import sys
from pathlib import Path

SKILL_DIR = Path(__file__).resolve().parent.parent
SUBCARPETAS = ["Material crudo", "Referentes", "Resultados"]


def estado_dir() -> Path:
    return Path(os.environ.get("EDITOR_IA_HOME", Path.home() / ".editor-ia-viralium"))


def guardar_config(cambios: dict) -> Path:
    p = estado_dir() / "config.json"
    p.parent.mkdir(parents=True, exist_ok=True)
    cfg = json.loads(p.read_text(encoding="utf-8")) if p.exists() else {}
    cfg.update(cambios)
    p.write_text(json.dumps(cfg, ensure_ascii=False, indent=2), encoding="utf-8")
    return p


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--base", required=True, help="carpeta donde crear el espacio (p. ej. ~/Desktop)")
    ap.add_argument("--nombre", default="Editor IA")
    a = ap.parse_args()

    base = Path(os.path.expanduser(a.base)).resolve()
    if not base.is_dir():
        print(f"No existe la carpeta {base}", file=sys.stderr)
        return 1
    espacio = base / a.nombre
    creadas = []
    for sub in SUBCARPETAS:
        d = espacio / sub
        if not d.exists():
            d.mkdir(parents=True)
            creadas.append(sub)

    claude_md = espacio / "CLAUDE.md"
    if not claude_md.exists():
        plantilla = (SKILL_DIR / "templates" / "CLAUDE.md").read_text(encoding="utf-8")
        claude_md.write_text(plantilla.replace("{{ESPACIO}}", str(espacio)), encoding="utf-8")
        creadas.append("CLAUDE.md")

    # it-reelsmaker lee sus ajustes de este archivo; rutas relativas a él
    reels_cfg = espacio / "it-reelsmaker.json"
    datos = json.loads(reels_cfg.read_text(encoding="utf-8")) if reels_cfg.exists() else {}
    datos.setdefault("project_root", ".")
    datos.setdefault("remotion_dir", "remotion")
    reels_cfg.write_text(json.dumps(datos, ensure_ascii=False, indent=2), encoding="utf-8")

    cfg = guardar_config({"espacio": str(espacio)})

    print(f"Espacio listo: {espacio}")
    for sub in SUBCARPETAS:
        print(f"  ├── {sub}/")
    print("  ├── CLAUDE.md\n  └── it-reelsmaker.json")
    print(f"Creado ahora: {', '.join(creadas) if creadas else 'nada (ya existía todo)'}")
    print(f"Configuración: {cfg}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
