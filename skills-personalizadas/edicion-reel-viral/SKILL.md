---
name: edicion-reel-viral
description: Herramienta interna de mi-editor-adriempire (reglas de retención y B-roll con Runway). Para editar vídeos de Adrià usa mi-editor-adriempire; esta solo se carga para guionizar, revisar una idea o usar Runway. Guionizar y editar reels/TikToks/Shorts verticales con estructura de retención (gancho en 2 s, contexto, moraleja, CTA), y generar B-roll con la API de Runway gastando créditos con cabeza. Usar cuando Adrià pida editar, montar, revisar o planificar un reel, un vídeo corto o una edición con Empire Reels (C:/Users/adria/Empresa/Proyectos/EmpireReels), o pida usar Runway para vídeo.
---

# Edición de reels virales

Método destilado de 4 vídeos (Juanjo Leis, Víctor Heras, Santiago Sánchez / Converzzo, Cristian Torres; resumen en [references/fuentes.md](references/fuentes.md)). La única métrica que manda es la **retención media** (que lo vean entero y lo repitan). Todo lo de abajo sirve a eso.

## 1. Antes de editar: ¿la idea es ganadora?

Ninguna edición salva una idea floja. Comprobar antes de montar:
- **Tema amplio, no micronicho.** Lleva el tema a un deseo básico (dinero, salud, relaciones, desarrollo personal). Para AutomatizadosAI: no "integración n8n con Dualhook", sino "cómo dejar de perder clientes por WhatsApp".
- **Subtema atractivo** dentro del tema (lo que ya se está comentando ahora).
- **Validado:** existe al menos un vídeo con >1 M de visitas sobre esa idea (TikTok/Reels, filtrar por más "me gusta"). Se puede copiar estructura, gancho y ritmo de un vídeo viral de *otro* nicho y adaptarlo.
- Hablar a **desconocidos**: el 90 % no sabe que el negocio existe. Usar sus palabras, no jerga.

Si no pasa el filtro, decírselo a Adrià antes de gastar render o créditos.

## 2. Estructura del guion (orden del montaje)

| Bloque | Duración orientativa | Qué hace |
|---|---|---|
| **Gancho** | 0–2 s (máx. 3) | Genera curiosidad. NO es un título ("este vídeo va de…"). Sin "hola a todos". Frase corta y fuerte desde el fotograma 0. |
| **Contexto / valor** | grueso del vídeo | Autoridad en una frase ("como psicólogo…") + 3–4 puntos concretos. Mantén el misterio: no des la solución o el producto demasiado pronto. |
| **Moraleja** | 1 frase | La enseñanza que posiciona como experto. |
| **CTA** | últimos 2–3 s | Un único paso, con beneficio para quien mira: "comenta AUTOMATIZA y te mando…". Con palabra clave para respuesta automática de Meta. |

Comprime: "di esto, esto y esto. Punto." Fuera anécdotas de relleno. Habla en **segunda persona singular** ("quiero mostrarte", nunca "os").

## 3. Reglas de edición (checklist obligatorio)

1. **Corto.** 15–35 s por defecto; >45 s solo si el contenido es storytelling y lo sostiene.
2. **Texto del gancho en pantalla desde el segundo 0**, sin animación de entrada que lo retrase. Blanco con borde negro grueso (legible sobre fondos claros), en zona segura (ni arriba del todo ni sobre la UI de abajo).
3. **Cero silencios muertos.** Cortar todo hueco de la forma de onda salvo pausa dramática intencionada. En Empire Reels: `max_gap` ≤ 0,25 s y `remove_fillers: True`.
4. **Estímulo nuevo cada 1–3 s:** corte, cambio de encuadre, zoom punch, B-roll, texto o SFX. En los primeros 4 s puede ir a 1 cambio por segundo. El vídeo es una montaña rusa, no plano.
5. **Subtítulos siempre**, claros y grandes (mucha gente ve sin sonido).
6. **Música de fondo baja** (≈ -24 dB bajo la voz) acorde a la marca; **SFX** (pop/click/whoosh) cuando aparece una cifra, un precio o un beneficio. No saturar: 3–5 SFX por reel.
7. **Montaje por frases:** si la persona se traba, unir tomas cortas de 3–5 palabras; las transiciones esconden los cortes.
8. **B-roll / tomas de apoyo** para ilustrar lo que se dice y tapar cortes; si el cliente no quiere salir a cámara, formato voz en off + tomas de apoyo o POV (gran angular 0.5x).
9. **Final que invite a repetir:** cortar justo tras el CTA, sin cola ni logo largo.
10. Formatos que funcionan: a cámara en primera persona · POV con voz en off · entrevista (pregunta fuera de cámara que los clientes repiten).

## 4. Cómo aplicarlo en Empire Reels

Motor en `C:/Users/adria/Empresa/Proyectos/EmpireReels/backend` (CLI, ver README). Vídeos y renders en `data/projects/<hash>/`.

```powershell
cd C:\Users\adria\Empresa\Proyectos\EmpireReels\backend
.\.venv\Scripts\python.exe empire.py "C:\ruta\video.mp4" --style viral --duration 30 --preview
```

- Estilos en `app/pipeline/styles.py`. Para este método: `viral` (gancho + punch zoom), `empresarial` (cifras, cero pausas), `ventas`/`retencion` según el caso. Reordenar gancho con `hook_reorder: True`.
- Tras el render, revisar contra el checklist del punto 3: gancho legible en el fotograma 0, sin huecos, subtítulos, duración, CTA final. Mirar el MP4, no solo los logs.

## 5. Runway (vídeo y voz generativa con créditos)

Clave en `EmpireReels/backend/.env` como `ER_RUNWAY_API_KEY` (no está en git). Saldo a 13/10/2026: **851 créditos** (1 crédito = 0,01 $). Consultar el saldo y los precios actuales en [references/runway.md](references/runway.md) antes de gastar.

Usarlo para lo que no hay en el material grabado, no para todo:
- **B-roll de 5 s** que ilustre una frase (gen4_turbo desde una imagen: 25 créditos; gen4.5 texto→vídeo: 60).
- **Gancho visual** del primer segundo (plano impactante o transición).
- **Voz en off** con ElevenLabs vía Runway (muy barato) o limpieza de audio (voice isolation).

Script incluido: `scripts/runway_clip.py` (solo librería estándar). Calcula el coste y **no gasta nada sin `--yes`**:

```powershell
python "$HOME\.claude\skills\edicion-reel-viral\scripts\runway_clip.py" saldo
python "$HOME\.claude\skills\edicion-reel-viral\scripts\runway_clip.py" video --prompt "..." --imagen foto.jpg --modelo gen4_turbo --segundos 5 --salida broll.mp4
# añade --yes solo cuando Adrià haya aprobado el gasto
```

Regla: antes de lanzar generaciones, decir a Adrià cuántos créditos se van a gastar y en qué planos. Probar primero con el modelo barato (gen4_turbo / gen4_image_turbo) y subir de modelo solo si el resultado lo pide.
