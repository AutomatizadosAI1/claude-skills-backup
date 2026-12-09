# Correcciones

La persona te habla como a un editor de verdad. Ejemplos típicos:
- "Haz el gancho más grande."
- "Corta la pausa del segundo 12."
- "Pon los subtítulos más arriba, me tapan la mano."
- "Baja la música, se come mi voz."
- "Añade una animación cuando digo el número."

## Cómo aplicarlas
1. **Ubica** el momento exacto: si da un segundo, es del vídeo final (v actual), no del crudo. Tradúcelo al tiempo del proyecto.
2. Si la petición es ambigua ("más grande", "más arriba"), haz el cambio con un valor razonable y dilo con el número ("subí los subtítulos 120 px, de y=1450 a y=1330"). Pregunta solo si hay dos lecturas muy distintas.
3. **Cambia solo lo pedido.** No re-edites el resto.
4. Saca un still del momento corregido y míralo antes de renderizar.
5. Exporta como **versión nueva** (`_v2`, `_v3`…) sin borrar la anterior.
6. Responde en 1–2 líneas: qué cambiaste, dónde y el nombre del archivo nuevo.

## Si una corrección se repite
Si pide lo mismo en dos vídeos distintos (p. ej. "música más baja" dos veces), propón guardarlo como regla permanente:
- en `Referentes/guia-de-estilo.md` (sección que toque), y
- en la marca de IT Reelsmaker: `python3 ~/.claude/skills/it-reelsmaker/scripts/brand.py rule <slug> "<regla>" --why "<motivo>"`.

Consejo para la persona (díselo una vez): cuanto más específica sea (qué, dónde y en qué segundo), más rápida y mejor queda la corrección.
