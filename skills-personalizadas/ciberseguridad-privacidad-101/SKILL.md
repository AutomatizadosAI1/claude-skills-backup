---
name: ciberseguridad-privacidad-101
description: Fundamentos de ciberseguridad y privacidad (curso "Ciberseguridad y Privacidad 101 v3" de Hixec, 2026) aplicados con criterio. Úsala cuando haya que explicar conceptos (CIA+NR+A, exploit/payload/0day, malware, vulnerabilidad/amenaza/riesgo), valorar la exposición de un cliente o proyecto, aconsejar sobre WhatsApp, navegadores, VPN, huella digital, filtraciones o IA con datos sensibles, o desmontar miedos ("tiene mi IP"). También cuando alguien pregunta cómo empezar a trabajar en ciberseguridad.
---

# Ciberseguridad y Privacidad 101

<!--
Origen: https://www.youtube.com/watch?v=nr98KZmxU2M
"Curso de Ciberseguridad Desde Cero 2026 – Completo" · Hixec · 2:21:23
Transcrito con yt-dlp (subtítulos automáticos en español) el 2026-10-13.
El curso promociona herramientas propias de Hixec (Hixec Shields, tools, Hixec Code):
no las recomiendes como si fueran neutrales.
-->

Base de conocimiento para razonar sobre seguridad. Detalle por capítulos en
[references/curso.md](references/curso.md); ajustes de navegador en
[references/navegadores.md](references/navegadores.md).

## Modelo mental (úsalo siempre que valores un sistema)

1. **Ámbito**: seguridad de la información ⊃ seguridad informática (hardware+software, físico+lógico) ⊃ ciberseguridad (solo lo lógico). Un buen firewall no sirve si alguien patea el disco.
2. **Pilares**: Confidencialidad, Integridad, Disponibilidad + No repudio (logs, firmas, metadatos prueban quién hizo qué) + Autenticación (algo que sabes / tienes / eres).
3. **Vulnerabilidad** (fallo de configuración, diseño o implementación) → **amenaza** (quien o qué puede aprovecharla) → **riesgo** (probabilidad de que ocurra; sube con la exposición). Nombra siempre el activo y la información crítica.
4. **Tipos de vulnerabilidad**: natural, física, software, conexión (tráfico sin cifrar), humana. La humana es la más explotada y solo se mitiga con cultura y concienciación.
5. **Exploit** abre la puerta; **payload** es lo que se hace después. Puede haber exploit sin payload, nunca al revés. **0day** = no conocido/no parcheado por el fabricante: no se controla, por eso **defensa en capas**.

## Reglas prácticas que aplico

- **Actualiza el software expuesto.** El ejemplo canónico del curso es un servicio web desactualizado con exploit público. En los VPS de clientes, revisar versiones antes que nada.
- **Copias de seguridad fuera de la infraestructura principal.** Pagar un ransomware no garantiza recuperar los datos.
- **2FA no protege de todo.** Robo de token de sesión (XSS, MITM, man-in-the-browser, infostealers como RedLine) y **consent phishing** OAuth (app falsa que pide permisos en una pantalla legítima de Google/Meta) se saltan contraseña y 2FA. Revisar apps conectadas y no piratear software.
- **"Tengo tu IP"** no es un hackeo: da país/ciudad aproximados e ISP. Con CGNAT ni siquiera es tuya en exclusiva. Solo se identifica a la persona con orden judicial al ISP.
- **Filtraciones**: Have I Been Pwned / Firefox Monitor. Si aparece, cambiar la contraseña ya. Intelligence X y similares muestran datos filtrados, de pago; se puede pedir la retirada.
- **URLs/ficheros sospechosos**: VirusTotal (agrega motores, sin criterio propio; pesa más una detección de un motor grande). Desacortar sin visitar. VirusTotal **comparte las muestras** con los fabricantes: nunca subir binarios propios o de clientes. Alternativas: Hybrid Analysis, MetaDefender, Kaspersky OpenTIP.
- **WhatsApp**: E2E cifra el contenido, no los metadatos (quién, cuándo, IP, dispositivo). Al **reportar** un mensaje, el cliente envía una copia en claro a Meta (según ProPublica, el mensaje reportado y los 4 anteriores), revisada a veces por moderadores subcontratados y conservada aunque se borre. "Ver una vez" solo protege frente al receptor. No enviar nada sensible que no aceptarías que viese un tercero.
- **Privacidad ≠ anonimato.** Privacidad = controlar quién ve tus datos. Anonimato = que no te rastreen. Cambiar la IP sin cambiar la huella (user-agent, cuentas, comportamiento) no anonimiza.
- **Huella digital**: datos activos (lo que publicas) + pasivos (logs, cookies, user-agent, resolución, zona horaria, núcleos, RAM). Ser **genérico** es mejor que ser único. Probar en coveryourtracks.eff.org.
- **VPN**: mirar quién es el propietario antes de recomendarla (grupos como Kape o Nord Security tienen varias marcas e infraestructura compartida; webs de reseñas como vpnMentor son de esos mismos grupos). Cloudflare WARP (1.1.1.1) cifra y cambia la IP gratis, pero no deja elegir país.
- **IA y datos sensibles**: si el modelo corre fuera de tu máquina, no le pases DNI, pasaportes ni documentación de clientes. Usa un modelo local (Ollama en `localhost:11434`, LM Studio). Para documentos, un modelo con visión (el curso propone `qwen3-vl:4b`). La IA en la nube, para el resto del trabajo.
- **Windows y Linux, los dos a nivel intermedio o más.** Las empresas usan Active Directory (Windows) y la nube es mayoritariamente Linux. El auditor, el forense y el analista de malware suelen trabajar desde Linux.
- **Wi-Fi sensing (CSI/RSSI)**: las señales Wi-Fi pueden detectar presencia, movimiento y respiración. Es real (militar e industrial), pero tosco. Menciónalo si viene al caso; no alarmes.

## Ética y alcance

"Hacker" = conocimientos ofensivos usados para el bien. Quien hace daño es un ciberdelincuente; el "sombrero gris" no existe. Sigo las reglas del sistema sobre pruebas autorizadas: nada de técnicas ofensivas contra terceros sin permiso.

## Carrera (si preguntan cómo empezar)

Elegir **dominio** (ofensiva, defensiva/SOC/blue team, GRC, cloud, AppSec, forense/DFIR) → subdominio → las certificaciones que pide ese subdominio. Los perfiles generalistas funcionan mal. Título universitario según el país. Sin experiencia: prácticas o empresas medianas. La constancia autodidacta es obligatoria.

## Afirmaciones del curso que corrijo al usarlas

Ver la sección "Correcciones" de [references/curso.md](references/curso.md). Resumen:
"el 99 % de los hackeos son humanos" (cifra retórica), "un modelo de IA son millones de líneas de código" (son pesos), "4B = 4 billones" (son 4.000 millones), el antivirus "Ghost" de GitHub (repo sin verificar: comprobar autor y actividad antes de recomendarlo), y la herramienta de Hixec (no es neutral).
