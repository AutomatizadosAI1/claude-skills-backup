# Editor IA Viralium — cómo instalarlo

Esta skill convierte a Claude en tu editor de vídeo para Reels, TikTok y Shorts:
corta silencios y repeticiones, pone subtítulos, anima y le da sonido a tus vídeos **con tu propio estilo**.

Ella sola:
1. Crea tu carpeta **Editor IA** (Material crudo / Referentes / Resultados).
2. Descarga e instala las 5 skills (IT Reelsmaker, Embedded Captions, Remotion, HyperFrames, Media Use), yt-dlp y lo que haga falta (ffmpeg, Node.js, Python).
3. Te entrevista sobre tu marca, tu estilo y tus referentes, y analiza tus vídeos de referencia.
4. Crea **tu propia skill**, `mi-editor-<tu-marca>`, con tu guía de estilo dentro.

## Lo que necesitas
- Un ordenador Mac o Windows.
- La **app de escritorio de Claude**, pestaña **Code** (o Claude Code en la terminal). La versión del navegador no sirve: necesita instalar programas en tu ordenador.
- Unos 5 vídeos de referencia (tuyos o de creadores que te gusten) y tus vídeos grabados en vertical.

## Instalación (2 minutos)

1. Descomprime `Editor IA Viralium.zip`. Te queda una carpeta `editor-ia-viralium`.
2. Abre la app de Claude → pestaña **Code** → nueva sesión, y pega esto (cambia la ruta por donde está tu carpeta):

   > Instala la skill Editor IA Viralium. Está en la carpeta `editor-ia-viralium`, dentro de la carpeta "Editor IA Viralium" que descomprimí (búscala en Descargas). Cópiala a mi carpeta de skills de Claude (`~/.claude/skills/editor-ia-viralium`) y después sigue sus instrucciones para instalar todo y configurar mi editor de vídeo.

3. Acepta los permisos que te pida para instalar cosas: es normal, está descargando las herramientas.
4. Si te pide que pegues un comando en la app **Terminal** (pasa en Mac si no tienes Homebrew): pégalo, escribe tu contraseña (no se ve al escribir) y cuando termine, dile a Claude "listo".
5. Responde a sus preguntas sobre tu estilo y pásale los links de tus referentes.

Al terminar, en cualquier sesión nueva basta con decir: **"Edita mi último vídeo"**.

## Instalación manual (si lo prefieres)
- **Mac/Linux:** copia la carpeta `editor-ia-viralium` a `~/.claude/skills/` y abre una sesión nueva diciendo "configura mi editor de vídeo".
- **Windows:** cópiala a `C:\Users\<tu-usuario>\.claude\skills\` y lo mismo.

## Créditos y licencias
Esta skill solo automatiza la instalación y el proceso. Las herramientas son de sus autores:
IT Reelsmaker (MIT, itpartypattaya/reels-montage) · HyperFrames, Media Use y captions-overlay (Apache-2.0, heygen-com/hyperframes) ·
Remotion skills (remotion-dev/skills; Remotion es gratis para personas y empresas de hasta 3 empleados) · yt-dlp (Unlicense).
Proceso basado en la guía "Crea tu propio editor de vídeo con IA" de Converzzo.
