"""Genera un plano de vídeo con la API de Runway. Sin --yes solo calcula el coste.

Uso:
  runway_clip.py saldo
  runway_clip.py video --prompt "..." [--imagen foto.jpg|URL] [--modelo gen4_turbo] [--segundos 5] [--salida clip.mp4] [--yes]
"""
from __future__ import annotations

import argparse
import base64
import json
import mimetypes
import os
import pathlib
import sys
import time
import urllib.error
import urllib.request

API = "https://api.dev.runwayml.com/v1"
ENV = pathlib.Path(r"C:\Users\adria\Empresa\Proyectos\EmpireReels\backend\.env")
# créditos por segundo (docs.dev.runwayml.com/guides/pricing, revisado el 30/10/2026).
# Veo sin audio; con --audio cuesta más (veo3.1_fast 15/s, veo3.1 40/s).
COSTE = {"gen4_turbo": 5, "gen4.5": 12, "veo3.1_fast": 10, "veo3.1": 20}
COSTE_AUDIO = {"veo3.1_fast": 15, "veo3.1": 40}
SOLO_IMAGEN = {"gen4_turbo"}


def clave() -> str:
    k = os.environ.get("ER_RUNWAY_API_KEY")
    if not k and ENV.exists():
        for linea in ENV.read_text(encoding="utf-8").splitlines():
            if linea.startswith("ER_RUNWAY_API_KEY="):
                k = linea.split("=", 1)[1].strip()
    if not k:
        sys.exit(f"Falta ER_RUNWAY_API_KEY (entorno o {ENV})")
    return k


def llamar(metodo: str, ruta: str, cuerpo: dict | None = None) -> dict:
    req = urllib.request.Request(
        API + ruta, method=metodo,
        data=json.dumps(cuerpo).encode() if cuerpo is not None else None,
        headers={"Authorization": f"Bearer {clave()}", "X-Runway-Version": "2024-11-06",
                 "Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            return json.load(r)
    except urllib.error.HTTPError as e:
        sys.exit(f"Runway {e.code}: {e.read().decode(errors='replace')}")


def imagen_uri(valor: str) -> str:
    if valor.startswith(("http://", "https://", "data:")):
        return valor
    p = pathlib.Path(valor)
    tipo = mimetypes.guess_type(p.name)[0] or "image/jpeg"
    return f"data:{tipo};base64,{base64.b64encode(p.read_bytes()).decode()}"


def main() -> None:
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("saldo")
    v = sub.add_parser("video")
    v.add_argument("--prompt", required=True)
    v.add_argument("--imagen")
    v.add_argument("--modelo", default="gen4_turbo", choices=sorted(COSTE))
    v.add_argument("--segundos", type=int, default=5)
    v.add_argument("--ratio", default="720:1280")
    v.add_argument("--salida", default="runway_clip.mp4")
    v.add_argument("--yes", action="store_true", help="gastar créditos de verdad")
    v.add_argument("--audio", action="store_true", help="que Veo genere también audio (más caro)")
    a = ap.parse_args()

    saldo = llamar("GET", "/organization")["creditBalance"]
    if a.cmd == "saldo":
        print(f"Saldo: {saldo} créditos")
        return

    coste = (COSTE_AUDIO.get(a.modelo, COSTE[a.modelo]) if a.audio else COSTE[a.modelo]) * a.segundos
    print(f"{a.modelo}, {a.segundos} s → {coste} créditos (saldo {saldo}, quedarían {saldo - coste})")
    if a.modelo in SOLO_IMAGEN and not a.imagen:
        sys.exit(f"{a.modelo} necesita --imagen")
    if coste > saldo:
        sys.exit("Saldo insuficiente")
    if not a.yes:
        print("Simulación: no se ha gastado nada. Repite con --yes para generar.")
        return

    cuerpo = {"model": a.modelo, "promptText": a.prompt, "ratio": a.ratio, "duration": a.segundos}
    if a.modelo.startswith("veo"):
        cuerpo["audio"] = a.audio
    if a.imagen:
        cuerpo["promptImage"] = imagen_uri(a.imagen)
        tarea = llamar("POST", "/image_to_video", cuerpo)
    else:
        tarea = llamar("POST", "/text_to_video", cuerpo)
    print("Tarea", tarea["id"])
    while True:
        t = llamar("GET", f"/tasks/{tarea['id']}")
        if t["status"] == "SUCCEEDED":
            urllib.request.urlretrieve(t["output"][0], a.salida)
            print("Guardado en", pathlib.Path(a.salida).resolve())
            return
        if t["status"] in ("FAILED", "CANCELLED"):
            sys.exit(f"Falló: {t.get('failure') or t}")
        time.sleep(5)


if __name__ == "__main__":
    main()
