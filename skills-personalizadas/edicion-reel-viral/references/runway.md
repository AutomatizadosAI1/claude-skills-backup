# Runway API: referencia rápida

Fuente: https://docs.dev.runwayml.com/guides/pricing/ (consultada el 13/10/2026). 1 crédito = 0,01 $. Volver a mirar la página si ha pasado tiempo.

API: `https://api.dev.runwayml.com/v1`, cabeceras `Authorization: Bearer <clave>` y `X-Runway-Version: 2024-11-06`.
- `GET /organization` → `creditBalance` y límites por modelo (tier: 10.000 créditos/mes máx.).
- `POST /image_to_video`, `POST /text_to_video` → `{id}`; `GET /tasks/{id}` hasta `SUCCEEDED` (`output[0]` = URL del MP4, caduca: descargar enseguida).
- Ratio vertical: `720:1280`.

## Coste (créditos)

| Modelo | Coste | 5 s cuestan |
|---|---|---|
| gen4_turbo (imagen→vídeo) | 5/s | 25 |
| gen4.5 | 12/s | 60 |
| veo3.1_fast sin audio / con audio | 10 / 15 por s | 50 / 75 (duraciones 4/6/8 s) |
| veo3.1 sin audio / con audio | 20 / 40 por s | 100 / 200 |
| seedance2 720p | 36/s | 180 |
| aleph2 (editar vídeo existente) | 28/s, mín. 56 | 140 |
| gen4_image_turbo | 2 por imagen | — |
| gen4_image | 5 (720p) / 8 (1080p) | — |
| eleven_multilingual_v2 / v3 (voz) | 1 por 50 caracteres | un guion de 30 s ≈ 10 |
| eleven_voice_isolation | 1 por 6 s de audio | — |
| enhance_frame_rate | 1 por 2 s | — |

Con ~850 créditos: ≈ 34 planos de 5 s en gen4_turbo, o 14 en gen4.5, o 17 en veo3.1_fast sin audio.

## Consejos de prompt para B-roll de reel
- Una sola acción y un solo movimiento de cámara por plano ("slow push-in", "handheld").
- Pedir vertical y sin texto (los textos los pone el motor de subtítulos).
- Partir de una imagen real del cliente (gen4_turbo) da más coherencia que texto→vídeo.
