# Navegadores: elección y endurecimiento

## Elección (según el curso, 01:29–01:41)

| Navegador | Base | Veredicto del curso |
|---|---|---|
| Chrome | Chromium | No usar para nada sensible: telemetría de Google. |
| Opera | Chromium | Peor todavía. |
| Brave | Chromium | Mejor que Chrome, pero "80 % marketing": hay algo de telemetría y los Shields son lo mínimo que cualquier navegador decente debería traer. Chromium limita lo que puede endurecerse. |
| Firefox / LibreWolf | Gecko | Buena opción para el día a día; más margen para endurecer vía `about:config`. |
| Mullvad Browser | Tor Browser sin la red Tor | El más privado para sesiones puntuales: sin telemetría, resistFingerprinting, letterboxing, DoH por defecto, sin historial ni cookies persistentes, uBlock Origin y NoScript integrados. **No sirve para el día a día**: no guarda sesiones. |
| Tor Browser | Red Tor | El curso no lo recomienda para uso doméstico en la web normal: el nodo de salida ve el tráfico sin cifrar si no va por HTTPS. |

Mullvad Browser:
- Modos de seguridad Standard, Safer y Safest. Safest desactiva JavaScript y rompe muchas webs.
- "New identity" borra la sesión.
- La extensión de la VPN de Mullvad se puede quitar.
- **No personalizarlo** (ni temas ni extensiones): cuanto más genérico, menos huella.

Regla general: compatibilidad frente a privacidad radical. Aplicar los ajustes probando que lo necesario sigue funcionando (videollamadas, compartir pantalla).

## Brave (01:41)

- `brave://settings/privacy` → **WebRTC IP handling policy** = *Disable non-proxied UDP*. Evita que WebRTC filtre la IP real incluso con VPN.
- Misma página: "Send a Do Not Track request" (el curso dice que es poco útil; ver la corrección en curso.md).
- `brave://flags`:
  - desactivar **QUIC** (`#enable-quic`). Es UDP y lo filtran peor VPN, proxies y firewalls.
  - activar **Strict Origin Isolation** (`#strict-origin-isolation`).
  - activar la reducción de precisión de los timestamps de Brave. El nombre de la flag cambia entre versiones: buscar "timestamp" / "timer precision".

## LibreWolf / Firefox — `about:config` (01:45)

| Preferencia | Valor | Efecto |
|---|---|---|
| `privacy.resistFingerprinting.letterboxing` | `true` | La ventana crece en saltos fijos y te mezcla con más usuarios. |
| `cookiebanners.service.mode` | `1` | Rechaza los banners de cookies (2 = rechazar o aceptar si no hay opción). |
| `cookiebanners.service.mode.privateBrowsing` | `1` | Lo mismo en modo privado. |
| `permissions.default.geo` | `2` | Deniega la geolocalización por defecto. |
| `permissions.default.camera` | `2` | Deniega la cámara. |
| `permissions.default.microphone` | `2` | Deniega el micrófono. |
| `network.http.referer.XOriginPolicy` | `2` | Solo envía Referer al mismo origen; puede romper algunas webs. |
| `media.peerconnection.enabled` | `false` | Apaga WebRTC por completo: sin videollamadas, P2P ni compartir pantalla. |

LibreWolf ya trae endurecido WebRTC por defecto. El vídeo también menciona `extensions.webextensions.base-content-security-policy` (y `.v3`); ver las correcciones en curso.md antes de tocarlas.

Para comprobar el resultado: coveryourtracks.eff.org y una prueba de fugas de WebRTC con la VPN activa.
