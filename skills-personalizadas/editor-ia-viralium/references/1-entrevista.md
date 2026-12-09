# Entrevista de estilo

Objetivo: saber lo suficiente para que la guía de estilo y la skill personal suenen a esta persona, no a una plantilla.
Pregunta en bloques (máx. 4 preguntas por bloque), con opciones cuando se pueda y tu recomendación marcada. Si ya respondió algo en la conversación, no lo vuelvas a preguntar. Al final de cada bloque, resume en una línea lo que entendiste.

## Bloque 1 — Quién eres
1. **Nombre o marca** que firmará los vídeos, y tu **@** (opcional).
2. **De qué hablas** (nicho) y **para quién** (público).
3. **Dónde publicas**: Instagram Reels / TikTok / YouTube Shorts / varias.
4. **Idioma** de los vídeos (por defecto, español).

## Bloque 2 — Para qué y cómo suenan tus vídeos
1. **Objetivo habitual**: educar / vender / entretener / posicionar mi marca.
2. **Duración típica**: <30 s / 30–60 s (recomendado para empezar) / 60–90 s / más.
3. **Energía**: calmada y experta / cercana y natural / enérgica y rápida / muy intensa.
4. **Llamada a la acción** que más usas: "sígueme", "comenta X", "link en bio", "guárdalo", ninguno, otro.

## Bloque 3 — Tus referentes
1. **¿Tienes ya una línea gráfica propia?**
   - Sí → usaremos tus propios vídeos como referencia.
   - No → usaremos creadores que te inspiran.
   - Una mezcla.
2. **Links** de ~5 vídeos de referencia (o que los arrastre a `Referentes/`).
3. **Qué te gusta más** de esos vídeos: subtítulos, ritmo, colores, animaciones, sonido, gancho…
4. **Qué NO quieres** nunca: emojis, transiciones exageradas, música con letra, zooms constantes, memes…

## Bloque 4 — Identidad visual (solo si la tiene; si no, saldrá del análisis)
1. **Colores** de marca (hex si los sabe, o descríbelos: "azul oscuro y amarillo").
2. **Tipografías** (si no las sabe, no pasa nada: elegimos la gratuita más parecida).
3. **Logo**: ¿tienes archivo? Si sí, que lo ponga en la carpeta `Editor IA` y diga el nombre.
4. **Efectos favoritos** (multi-selección): subtítulos detrás de mí, texto detrás de la cabeza, recorte tipo papel, dolly zoom, panel de vidrio, fondo verde, tier list, zooms, contadores, transiciones, "elige tú según el contenido".

## Bloque 5 — Sonido
1. **Música de fondo**: siempre / a veces / nunca. Estilo: lo-fi, electrónica suave, épica, sin letra…
2. **Efectos de sonido** (whoosh, pop, impacto, riser): sutiles (recomendado) / marcados / ninguno.

---

## Descargar referentes con yt-dlp

Una carpeta por lote, nombres limpios, formato que ffmpeg lea sin problemas:

```bash
cd "<Editor IA>/Referentes"
yt-dlp -f "bv*[ext=mp4]+ba[ext=m4a]/b[ext=mp4]/b" --merge-output-format mp4 \
  -o "ref%(autonumber)02d_%(uploader)s_%(id)s.%(ext)s" --restrict-filenames \
  "<link1>" "<link2>" "<link3>"
```

- Instagram o TikTok pueden pedir sesión. Si falla con un error de login, añade `--cookies-from-browser chrome` (o `safari`, `firefox`) **solo si la persona te lo autoriza**, explicándole que usa la sesión de su navegador para descargar.
- Si un link sigue fallando, pídele que descargue ese vídeo a mano y lo arrastre a la carpeta.
- Recuérdale una vez: son para estudiar el estilo, no para volver a publicarlos.

---

## Formato de `perfil.json`

Guárdalo en la raíz de la carpeta `Editor IA`. Los campos vacíos se quedan como `""` o `[]`.

```json
{
  "nombre": "Ana Pérez",
  "marca": "Ana Marketing",
  "slug": "ana-marketing",
  "usuario": "@anamarketing",
  "nicho": "marketing para pequeños negocios",
  "publico": "dueños de negocios locales sin equipo de marketing",
  "plataformas": ["Instagram Reels", "TikTok"],
  "idioma": "es",
  "objetivo_habitual": "educar",
  "duracion_habitual": "30-60 s",
  "energia": "cercana y natural",
  "cta_habitual": "sígueme para más",
  "tipo_referentes": "creadores que me inspiran",
  "lo_que_me_gusta": ["subtítulos grandes", "ritmo rápido"],
  "no_quiero": ["emojis", "música con letra"],
  "colores": ["#0B1F3A", "#FFB800"],
  "tipografias": ["Montserrat", "Inter"],
  "logo": "",
  "efectos_favoritos": ["texto detrás de mí", "zooms", "contadores"],
  "musica": "a veces, lo-fi sin letra",
  "efectos_sonido": "sutiles",
  "tono_marca": "friendly",
  "esencia": "",
  "palabras_clave": [],
  "espacio": "/Users/ana/Desktop/Editor IA",
  "guia_estilo": "Referentes/guia-de-estilo.md"
}
```

`slug`: minúsculas, sin tildes, guiones en vez de espacios. `esencia` y `palabras_clave` se rellenan después del análisis (Fase 4).
