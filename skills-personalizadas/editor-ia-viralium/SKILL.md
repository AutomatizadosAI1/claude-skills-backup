---
name: editor-ia-viralium
description: Ya instalado y configurado (30/10/2026): úsala solo para reinstalar, verificar la instalación o rehacer la guía de estilo. Para editar vídeos usa mi-editor-adriempire. Editor IA Viralium. Instala y configura un editor de vídeo con IA para Reels, TikTok y Shorts (IT Reelsmaker, Remotion, HyperFrames, Embedded Captions, Media Use y yt-dlp), crea la carpeta de trabajo, entrevista a la persona sobre su estilo y sus referentes, analiza sus vídeos de referencia y genera su propia skill de edición personalizada. Úsala cuando alguien diga "instala Editor IA Viralium", "instala Viralium", "instala el editor de vídeo", "configura mi editor IA", "instala esta skill", "quiero que edites mis reels", "crea mi guía de estilo", "analiza mis referentes", o cuando pida editar un vídeo vertical y todavía no tenga su skill personal "mi-editor-…".
---

# Editor IA Viralium — instalador y configurador

Esta skill convierte a Claude en el editor de vídeo de la persona, siguiendo 4 pasos:
**1. Preparar el espacio → 2. Instalar las skills → 3. Definir su estilo → 4. Grabar y editar.**
Al final deja creada una skill personal `mi-editor-<marca>` con su estilo y su flujo de edición ya metidos dentro.

**Idioma: español de España, siempre.** Todo lo que digas y todo lo que escribas (preguntas, avisos, planes, guía de estilo, resúmenes, subtítulos, nombres de archivo descriptivos) va en español de España: "vídeo", "móvil", "ordenador", "vale", "añadir", "llamada a la acción". Nunca en inglés, aunque las skills que instalas (IT Reelsmaker, HyperFrames, Remotion…) y sus mensajes estén en inglés: tradúcelos al explicarlos. Sin tecnicismos; asume que la persona no sabe programar.
Antes de cada fase, di en una línea qué vas a hacer y por qué. Cuando te pida permiso para instalar algo, explícale que es normal.

`${CLAUDE_SKILL_DIR}` es la carpeta de esta skill (si no está definida, es la carpeta donde está este SKILL.md).

---

## Fase 0 — ¿En qué punto está?

Lee `~/.editor-ia-viralium/config.json` (puede no existir) y decide:

| Situación | Qué hacer |
|---|---|
| No existe el archivo | Empieza en la **Fase 1**. |
| Existe pero `instalado` no es `true` | Salta a la **Fase 2**. |
| Instalado pero sin `perfil_completo` | Salta a la **Fase 3**. |
| Todo hecho y existe `~/.claude/skills/mi-editor-<slug>/` | Dile que ya está todo listo y que para editar basta con decir "edita mi último vídeo". Si pide algo concreto (reinstalar, actualizar, cambiar el estilo), ve a la fase que toque. |

Si piden **verificar la instalación**, ejecuta el instalador con `--verificar` (Windows: `-Verificar`) y resume qué está y qué falta. Si piden **continuar la instalación**, retoma desde la fase que indique la tabla.

Comprueba también que estás en un entorno con terminal y acceso a archivos (Claude Code / pestaña Code de la app de escritorio, o Cowork con acceso al ordenador). Si no puedes ejecutar comandos, díselo claramente: *"Para instalar y editar necesito poder ejecutar programas en tu ordenador. Abre la app de escritorio de Claude, pestaña Code, y vuelve a pedírmelo."* No finjas que instalas.

---

## Fase 1 — Preparar el espacio

1. Pregunta (con AskUserQuestion si está disponible) dónde crear la carpeta de trabajo:
   - Escritorio (recomendado), Documentos, u otra ruta que diga.
   - Nombre: por defecto `Editor IA`.
2. Créala con:
   ```bash
   python3 "${CLAUDE_SKILL_DIR}/scripts/crear_espacio.py" --base "<carpeta elegida>" --nombre "Editor IA"
   ```
   (En Windows usa `py -3` en vez de `python3`. Si Python aún no está instalado, haz primero la Fase 2 y vuelve aquí.)
   El script crea:
   ```
   Editor IA/
   ├── Material crudo/   ← vídeos sin editar (nunca se tocan)
   ├── Referentes/       ← ~5 vídeos de referencia + guía de estilo
   ├── Resultados/       ← planes por escenas y vídeos finales (v1, v2…)
   ├── CLAUDE.md         ← reglas del proyecto que Claude lee solo
   └── it-reelsmaker.json
   ```
   y guarda la ruta en `~/.editor-ia-viralium/config.json`.
3. Si la sesión no tiene acceso a esa carpeta, pide acceso (en la app: añadir carpeta a la sesión) antes de seguir.

---

## Fase 2 — Instalar las skills y herramientas

Ejecuta el instalador (tarda varios minutos; lánzalo en segundo plano si puedes):

- **Mac / Linux:**
  ```bash
  bash "${CLAUDE_SKILL_DIR}/scripts/instalar.sh"
  ```
- **Windows (PowerShell):**
  ```powershell
  powershell -ExecutionPolicy Bypass -File "${CLAUDE_SKILL_DIR}\scripts\instalar.ps1"
  ```

Qué instala (todo gratis y local):

| Pieza | De dónde | Para qué |
|---|---|---|
| **IT Reelsmaker** (`it-reelsmaker`) | github.com/itpartypattaya/reels-montage | Base: corta silencios y repeticiones, formato 1080×1920, subtítulos por palabra, perfil de marca, audio a −14 LUFS. |
| **Embedded Captions** (`captions-overlay` + recorte de `media-use`) | github.com/heygen-com/hyperframes | Subtítulos que pasan por detrás de la persona, recorte del fondo, texto detrás de la cabeza. |
| **Remotion** (12 skills `remotion-*`) | github.com/remotion-dev/skills (motor: remotion-dev/remotion) | Animaciones en código: subtítulos cinéticos, tarjetas, contadores, transiciones. |
| **HyperFrames** (`hyperframes`, `hyperframes-cli`, `hyperframes-registry`) | github.com/heygen-com/hyperframes | Motion graphics en HTML: pantallas, producto, títulos. |
| **Media Use** (`media-use`) | github.com/heygen-com/hyperframes | Música, efectos de sonido sincronizados y mezcla con la voz. |
| **yt-dlp** | github.com/yt-dlp/yt-dlp | Descargar referentes desde un link (YouTube, TikTok, Instagram). |
| ffmpeg, Node.js, Python 3, Git, faster-whisper, Pillow, OpenCV | gestores de paquetes | Lo que necesitan las skills para funcionar. |

Cómo leer el resultado del instalador:
- **Código 0** → todo bien. Sigue.
- **Código 3** → falta Homebrew (Mac) o permisos de administrador. Eso requiere la contraseña del ordenador, así que **tú no puedes hacerlo**: muéstrale el comando exacto que imprimió el script, dile que lo pegue en la app **Terminal**, que escriba su contraseña (no se ve al escribir, es normal) y que te avise. Luego vuelve a ejecutar el instalador.
- **Otro código** → lee el log `~/.editor-ia-viralium/instalacion.log`, arregla lo que falte y repite.

Después:
1. Crea el proyecto de Remotion dentro de la carpeta de trabajo:
   ```bash
   python3 ~/.claude/skills/it-reelsmaker/scripts/kit.py new "<Editor IA>/remotion" --name reels
   cd "<Editor IA>/remotion" && npm install
   ```
2. Comprueba que todo funciona:
   ```bash
   bash "${CLAUDE_SKILL_DIR}/scripts/instalar.sh" --verificar
   python3 ~/.claude/skills/it-reelsmaker/scripts/doctor.py      # desde la carpeta Editor IA
   ```
3. Dile en 3–4 líneas qué quedó instalado y que **las skills nuevas se activan al abrir una sesión nueva** (o con `/reload-plugins` en Claude Code). Puedes seguir con la Fase 3 en esta misma sesión: para esa fase no las necesitas.

Nota de licencia: Remotion es gratis para personas, ONGs y empresas de hasta 3 empleados; empresas más grandes necesitan licencia. Menciónalo una vez.

---

## Fase 3 — Definir su estilo (entrevista + análisis)

### 3a. Entrevista
Sigue `references/1-entrevista.md`. Haz las preguntas **en bloques cortos** (máximo 4 por vez, con opciones y tu recomendación marcada), nunca un formulario gigante. Guarda las respuestas en `<Editor IA>/perfil.json` con el formato del final de ese archivo.

### 3b. Referentes
- Si tiene links → descárgalos con yt-dlp a `Referentes/` (comandos en `references/1-entrevista.md`). Recuérdale que son solo para estudiar el estilo, no para republicarlos.
- Si tiene vídeos propios → que los arrastre a `Referentes/` y te avise.
- Ideal: 5 vídeos. Mínimo: 2. Con 0, propón 2–3 direcciones visuales basadas en sus respuestas y que elija.

### 3c. Análisis
Sigue `references/2-analisis-estilo.md` al pie de la letra. Para cada vídeo, mide (no inventes) con:
```bash
python3 "${CLAUDE_SKILL_DIR}/scripts/analizar_referente.py" "<Editor IA>/Referentes/<video>" --salida "<Editor IA>/Referentes/_analisis"
```
Mira las hojas de contacto que genera, cruza con la transcripción y escribe `Referentes/guia-de-estilo.md` con la plantilla `references/plantilla-guia-estilo.md`. Enséñasela y pregunta si quiere ajustar algo antes de darla por cerrada.

### 3d. Perfil de marca para IT Reelsmaker
Con los colores y tipografías de la guía, crea el perfil de marca (desde la carpeta Editor IA):
```bash
python3 ~/.claude/skills/it-reelsmaker/scripts/brand.py new --name "<marca>" --colors "#hex1,#hex2" --fonts "<Titular>,<Texto>" --language es --tone <tono> --logo <ruta-logo-si-hay>
```
Tonos válidos: premium, warm, expert, story, tech, friendly, drive, bold. Elige el que mejor case con la "esencia" de la guía y díselo. Luego pon `"guide": "../../Referentes/guia-de-estilo.md"` en `brands/<slug>/brand.json`, o copia la guía a `brands/<slug>/guide.md` y apunta ahí.

---

## Fase 4 — Crear su skill personal

1. Completa en `perfil.json` los campos `esencia` y `palabras_clave` sacados de la guía.
2. Genera la skill:
   ```bash
   python3 "${CLAUDE_SKILL_DIR}/scripts/generar_skill_personal.py" --perfil "<Editor IA>/perfil.json"
   ```
   Crea `~/.claude/skills/mi-editor-<slug>/` con su SKILL.md (flujo maestro de edición con sus datos y su estilo), y marca `perfil_completo: true` en la config.
3. Dile cómo usarla a partir de ahora, con ejemplos:
   - "Edita mi último vídeo" / "Edita `nombre.mp4` para vender mi curso, 45 segundos máximo"
   - Correcciones: "Haz el gancho más grande", "Corta la pausa del segundo 12", "Baja la música, se come mi voz".
4. Ofrece hacer una **edición de prueba** ya mismo si hay algo en `Material crudo/` (si la skill personal todavía no está cargada en esta sesión, sigue `references/3-flujo-edicion.md` directamente).

---

## Si piden editar antes de tener la skill personal

Si están instaladas las herramientas pero falta la guía de estilo, sigue `references/3-flujo-edicion.md`: al no haber guía, analiza lo que haya en `Referentes/` y propón 2–3 direcciones visuales. Para correcciones, `references/4-correcciones.md`.

## Reglas que nunca se rompen
- Nunca modifiques ni borres nada de `Material crudo/` ni de `Referentes/` (salvo añadir `_analisis/` y la guía). Trabaja siempre sobre copias.
- No uses servicios de pago, APIs externas ni IA generativa externa sin preguntar antes.
- No instales nada fuera de lo listado aquí sin explicarlo y pedir permiso.
- No pidas ni escribas contraseñas: si algo requiere la contraseña del ordenador, dale el comando para que lo pegue en Terminal.

## Mapa de archivos
| Archivo | Cuándo leerlo |
|---|---|
| `references/1-entrevista.md` | Fase 3a–3b |
| `references/2-analisis-estilo.md` | Fase 3c |
| `references/plantilla-guia-estilo.md` | Fase 3c, al escribir la guía |
| `references/3-flujo-edicion.md` | Editar un vídeo |
| `references/4-correcciones.md` | Cuando pidan cambios a un vídeo ya editado |
| `scripts/instalar.sh` / `instalar.ps1` | Fase 2 (y `--verificar` / `-Verificar`) |
| `scripts/crear_espacio.py` | Fase 1 |
| `scripts/analizar_referente.py` | Fase 3c |
| `scripts/generar_skill_personal.py` | Fase 4 |
| `templates/skill-personal.md` | Plantilla de la skill personal (la usa el script) |
| `templates/CLAUDE.md` | Plantilla del CLAUDE.md del proyecto (la usa el script) |
