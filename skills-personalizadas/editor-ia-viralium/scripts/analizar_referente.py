#!/usr/bin/env python3
"""Mide un video de referencia para la guía de estilo (los números salen de aquí, no a ojo).

    python3 analizar_referente.py "Referentes/ref01.mp4" --salida "Referentes/_analisis"

Genera en <salida>/<nombre-del-video>/:
  metricas.json       duración, resolución, fps, cortes (tiempos), plano medio, cortes/min,
                      silencios, sonoridad LUFS, colores dominantes en hex
  gancho.png          hoja de contacto de los 3 primeros segundos (4 cuadros/s, en filas de 4)
  hoja_01.png …       hojas de contacto del video entero (1 cuadro/s, 16 por hoja, en filas de 4)
  transcripcion.txt   texto con tiempos [mm:ss.s] (si faster-whisper está instalado)
  transcripcion.json  palabras con inicio/fin

Solo necesita ffmpeg/ffprobe. faster-whisper es opcional (--sin-transcripcion para saltarlo).
"""
import argparse
import json
import re
import subprocess
import sys
from collections import Counter
from pathlib import Path


def sh(cmd, binario=False):
    r = subprocess.run(cmd, capture_output=True)
    return r if binario else subprocess.CompletedProcess(cmd, r.returncode, r.stdout.decode("utf-8", "replace"),
                                                         r.stderr.decode("utf-8", "replace"))


def info(video):
    r = sh(["ffprobe", "-v", "error", "-print_format", "json", "-show_format", "-show_streams", str(video)])
    if r.returncode:
        sys.exit(f"ffprobe no pudo leer {video}: {r.stderr.strip()}")
    d = json.loads(r.stdout)
    v = next((s for s in d["streams"] if s.get("codec_type") == "video"), {})
    num, _, den = (v.get("avg_frame_rate") or "0/1").partition("/")
    fps = round(float(num) / float(den or 1), 2) if float(den or 1) else 0
    w, h = v.get("width", 0), v.get("height", 0)
    rot = str((v.get("tags") or {}).get("rotate", ""))
    for sd in v.get("side_data_list", []) or []:
        rot = str(sd.get("rotation", rot))
    if rot.lstrip("-") in ("90", "270"):
        w, h = h, w
    return {
        "duracion_s": round(float(d["format"].get("duration", 0)), 2),
        "resolucion": f"{w}x{h}",
        "vertical": h > w,
        "fps": fps,
        "tiene_audio": any(s.get("codec_type") == "audio" for s in d["streams"]),
    }


def cortes(video, umbral):
    r = sh(["ffmpeg", "-hide_banner", "-nostats", "-i", str(video), "-an",
            "-vf", f"select='gt(scene,{umbral})',showinfo", "-f", "null", "-"])
    return [round(float(t), 2) for t in re.findall(r"pts_time:([\d.]+)", r.stderr)]


def silencios(video, ruido_db=-35, minimo=0.35):
    r = sh(["ffmpeg", "-hide_banner", "-nostats", "-i", str(video), "-vn",
            "-af", f"silencedetect=noise={ruido_db}dB:d={minimo}", "-f", "null", "-"])
    ini = [float(x) for x in re.findall(r"silence_start: ([\d.]+)", r.stderr)]
    dur = [float(x) for x in re.findall(r"silence_duration: ([\d.]+)", r.stderr)]
    return [{"inicio": round(a, 2), "duracion": round(b, 2)} for a, b in zip(ini, dur)]


def sonoridad(video):
    r = sh(["ffmpeg", "-hide_banner", "-nostats", "-i", str(video), "-vn",
            "-af", "ebur128=peak=true", "-f", "null", "-"])
    resumen = r.stderr.split("Summary:")[-1]
    lufs = re.search(r"I:\s+(-?[\d.]+) LUFS", resumen)
    pico = re.search(r"Peak:\s+(-?[\d.]+) dBFS", resumen)
    lra = re.search(r"LRA:\s+(-?[\d.]+) LU", resumen)
    return {
        "lufs_integrado": float(lufs.group(1)) if lufs else None,
        "pico_dbfs": float(pico.group(1)) if pico else None,
        "rango_lu": float(lra.group(1)) if lra else None,
    }


def colores(video, n=8):
    """Colores dominantes: 1 cuadro/s a 48x85 px, cuantizado a 4 bits por canal."""
    w, h = 48, 85
    r = sh(["ffmpeg", "-hide_banner", "-loglevel", "error", "-i", str(video),
            "-vf", f"fps=1,scale={w}:{h}", "-f", "rawvideo", "-pix_fmt", "rgb24", "-"], binario=True)
    data = r.stdout
    if not data:
        return []
    cubos, sumas = Counter(), {}
    for i in range(0, len(data) - 2, 3):
        rr, gg, bb = data[i], data[i + 1], data[i + 2]
        k = (rr >> 4, gg >> 4, bb >> 4)
        cubos[k] += 1
        s = sumas.setdefault(k, [0, 0, 0])
        s[0] += rr; s[1] += gg; s[2] += bb
    total = sum(cubos.values())
    out = []
    for k, c in cubos.most_common(n):
        s = sumas[k]
        hexa = "#{:02X}{:02X}{:02X}".format(*(round(x / c) for x in s))
        out.append({"hex": hexa, "porcentaje": round(100 * c / total, 1)})
    return out


def hojas(video, destino, duracion):
    destino.mkdir(parents=True, exist_ok=True)
    sh(["ffmpeg", "-hide_banner", "-loglevel", "error", "-y", "-t", "3", "-i", str(video),
        "-vf", "fps=4,scale=270:-2,tile=4x3:padding=4:color=white", "-frames:v", "1",
        str(destino / "gancho.png")])
    sh(["ffmpeg", "-hide_banner", "-loglevel", "error", "-y", "-i", str(video),
        "-vf", "fps=1,scale=270:-2,tile=4x4:padding=4:color=white", str(destino / "hoja_%02d.png")])
    return sorted(p.name for p in destino.glob("*.png"))


def transcribir(video, destino, modelo):
    try:
        import numpy as np
        from faster_whisper import WhisperModel
    except ImportError:
        return None, "faster-whisper no está instalado"
    try:
        # el audio lo decodifica ffmpeg: el decodificador interno (PyAV) falla con algunas versiones de Python
        r = sh(["ffmpeg", "-hide_banner", "-loglevel", "error", "-i", str(video), "-vn", "-ac", "1", "-ar", "16000",
                "-f", "f32le", "-"], binario=True)
        audio = np.frombuffer(r.stdout, dtype=np.float32)
        if not audio.size:
            return None, "no se pudo extraer el audio"
        m = WhisperModel(modelo, device="auto", compute_type="int8")
        segs, meta = m.transcribe(audio, word_timestamps=True, vad_filter=True)
        palabras, lineas = [], []
        for s in segs:
            lineas.append(f"[{int(s.start // 60):02d}:{s.start % 60:04.1f}] {s.text.strip()}")
            for w in s.words or []:
                palabras.append({"palabra": w.word.strip(), "inicio": round(w.start, 2), "fin": round(w.end, 2)})
        (destino / "transcripcion.txt").write_text("\n".join(lineas) + "\n", encoding="utf-8")
        (destino / "transcripcion.json").write_text(
            json.dumps({"idioma": meta.language, "palabras": palabras}, ensure_ascii=False, indent=1), encoding="utf-8")
        return {"idioma": meta.language, "palabras": len(palabras)}, None
    except Exception as e:  # el análisis visual sigue siendo útil sin transcripción
        return None, f"falló la transcripción: {e}"


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("video")
    ap.add_argument("--salida", required=True)
    ap.add_argument("--umbral-corte", type=float, default=0.3, help="sensibilidad de detección de cortes (0–1)")
    ap.add_argument("--modelo", default="small", help="modelo de faster-whisper (tiny, base, small, medium)")
    ap.add_argument("--sin-transcripcion", action="store_true")
    a = ap.parse_args()

    video = Path(a.video).expanduser().absolute()  # sin resolve(): un enlace conserva su nombre (ref01_…)
    if not video.is_file():
        sys.exit(f"No existe {video}")
    destino = Path(a.salida).expanduser().resolve() / video.stem
    destino.mkdir(parents=True, exist_ok=True)

    m = {"video": video.name, **info(video)}
    c = cortes(video, a.umbral_corte)
    planos = len(c) + 1
    m["cortes_s"] = c
    m["planos"] = planos
    m["plano_medio_s"] = round(m["duracion_s"] / planos, 2) if planos else None
    m["cortes_por_minuto"] = round(len(c) / (m["duracion_s"] / 60), 1) if m["duracion_s"] else None
    if m["tiene_audio"]:
        sil = silencios(video)
        m["silencios"] = {"cantidad": len(sil), "total_s": round(sum(s["duracion"] for s in sil), 2), "detalle": sil}
        m["audio"] = sonoridad(video)
    m["colores_dominantes"] = colores(video)
    m["hojas_de_contacto"] = hojas(video, destino, m["duracion_s"])
    m["nota_hojas"] = ("gancho.png: 0–3 s a 4 cuadros/s (12 cuadros, filas de 4). "
                       "hoja_NN.png: 1 cuadro/s, 16 por hoja en filas de 4; hoja N cubre los segundos "
                       "(N-1)*16 a N*16.")
    if not a.sin_transcripcion and m["tiene_audio"]:
        t, error = transcribir(video, destino, a.modelo)
        m["transcripcion"] = t or {"error": error}

    (destino / "metricas.json").write_text(json.dumps(m, ensure_ascii=False, indent=2), encoding="utf-8")

    print(f"{video.name}: {m['duracion_s']} s · {m['resolucion']} · {m['fps']} fps")
    print(f"  planos: {planos} · plano medio: {m['plano_medio_s']} s · cortes/min: {m['cortes_por_minuto']}")
    if "audio" in m:
        print(f"  sonoridad: {m['audio']['lufs_integrado']} LUFS · silencios: {m['silencios']['cantidad']}")
    print("  colores: " + ", ".join(f"{x['hex']} ({x['porcentaje']}%)" for x in m["colores_dominantes"][:6]))
    if "transcripcion" in m:
        t = m["transcripcion"]
        print(f"  transcripción: {t.get('palabras', 0)} palabras ({t.get('idioma', '')})" if "error" not in t
              else f"  transcripción: {t['error']}")
    print(f"  resultados en: {destino}")


if __name__ == "__main__":
    main()
