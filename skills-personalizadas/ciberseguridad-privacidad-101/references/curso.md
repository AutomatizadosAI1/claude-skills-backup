# Notas del curso por capítulos

Fuente: "Curso de Ciberseguridad Desde Cero 2026 – Completo" (Hixec), https://www.youtube.com/watch?v=nr98KZmxU2M
Las marcas de tiempo son del vídeo.

## Conceptos

**02:08 Ámbitos.** Seguridad de la información cubre cualquier soporte (papel incluido). La seguridad informática se limita a hardware y software, y cubre medidas lógicas (antivirus, firewall, monitorización) y físicas (vigilancia, control de acceso). La ciberseguridad es la parte de software. Una está dentro de la otra, como muñecas rusas. En empleo, *information security* ≠ *cybersecurity*.

**04:50 CIA + NR + A.**
- Confidencialidad: solo usuarios autorizados (control de acceso, mínimo privilegio, monitorización de accesos).
- Integridad: nada de modificaciones no autorizadas (el contrato con tu sueldo).
- Disponibilidad: accesible cuando se necesita (el portal de nóminas caído incumple este pilar).
- No repudio: nadie puede negar una acción si hay pruebas (metadatos, firma digital, logs).
- Autenticación: algo que sabes (contraseña), que tienes (llave, código) o que eres (huella, iris, venas de la mano).

**09:06 Exploit / payload / 0day.** Ejemplo del candado X3: el defecto de fábrica es la vulnerabilidad, el clip es el exploit y beber el vaso de agua es el payload. Un 0day es una vulnerabilidad conocida por pocos y sin parche; se vende por millones o se guarda (Pegasus). Como pueden estar comprometiéndote sin saberlo, hacen falta varias capas.

**12:28 Malware.** El término lo acuñó Yisrael Radai en 1990. Creeper (1971) se considera el primero. Todo virus es malware, pero no todo malware es virus. Un DoS o una botnet son ataques, no tipos de malware.
- Virus: necesita que el usuario lo ejecute; se adhiere a ficheros legítimos para persistir.
- Gusano: se propaga solo por la red, sin fichero huésped; puede saturar el ancho de banda.
- Adware: anuncios a nivel del sistema, no de una web. Si recopila datos, ya es spyware.
- Spyware: recopila y vende información (Pegasus).
- PUA/PUP (aplicaciones potencialmente no deseadas): no son malware, pero degradan el equipo (barras de búsqueda que aparecen solas).
- Rogue: falso antivirus ("tu móvil está infectado, instala esto"). Ignorar siempre esos avisos.
- Troyano: se hace pasar por software legítimo; muy habitual en software pirata.
- Ransomware: cifra los datos y pide rescate; pagar no garantiza recuperarlos. Copias fuera de la infraestructura principal.
- Los tipos se combinan entre sí.

**19:59 Vulnerabilidad, amenaza, riesgo.** Ejemplo: servidor expuesto con un servicio web desactualizado que tiene exploit público. Activo = servidor; información crítica = las fotos; vulnerabilidad = versión obsoleta; amenaza = un atacante que escanea la versión y lanza el exploit; riesgo = probabilidad, que crece con el tráfico y la exposición.

**22:24 Tipos de vulnerabilidad.** Natural (CPD en un sótano junto al mar, zona sísmica), física (cableado mal gestionado), software (Apache desactualizado), conexión (tráfico sin cifrar interceptado) y humana (phishing, vishing, smishing). Ante la duda en el trabajo: si algo no cuadra, probablemente no cuadra.

**25:54 Ataques a cuentas que no son phishing clásico.**
- Secuestro de sesión: se roba el token o cookie (por XSS, MITM, man-in-the-browser o tokens predecibles) y se inyecta en otro navegador. Salta contraseña y 2FA. Es más típico de aplicaciones antiguas.
- Consent phishing (OAuth 2.0): el atacante registra gratis una app en la consola de desarrolladores de Google o Meta con un nombre creíble ("¿quién me dejó de seguir?") y pide permisos amplios. El usuario los concede en una pantalla legítima.
- Infostealers (RedLine, Raccoon, Predator; también como malware-as-a-service): se instalan en el PC, extraen las cookies de sesión de los navegadores y el atacante las reutiliza.

**31:07 Hacker ≠ ciberdelincuente.** Las clasificaciones por colores de sombrero son erróneas: el hacker siempre es ético, y quien hace daño es un ciberdelincuente o *cracker*.

**34:05 "Tengo tu IP".**
- IPv4 frente a IPv6; IPs públicas (únicas) frente a privadas (192.168.x.x, 10.x, 172.16-31.x, que se repiten en cada red doméstica).
- La IP pública es la del router y la asigna el ISP.
- Con la IP se obtiene una geolocalización aproximada (país o ciudad) y el ISP.
- El ISP solo entrega los datos del titular con orden judicial.
- La IP suele ser dinámica: cambia al reiniciar el router, no el PC.
- Con CGNAT la IP pública se comparte entre muchos clientes.
- Un IP logger no supone ningún peligro real por sí solo.

## Carrera

**41:38 / 46:24.**
- Conocimiento frente a reconocimiento: se necesita equilibrio entre saber y saber venderse.
- Título universitario según el país; en ciberseguridad pesan más las certificaciones.
- Elegir dominio → subdominio → subdivisión, porque los puestos piden especialistas.
- Dominios:
  - Ofensiva: pentesting web, de infraestructura, de aplicaciones web y de APIs; red team; bug bounty; desarrollo de exploits.
  - Defensiva: blue team, SOC, hardening, threat hunting, endpoint.
  - GRC.
  - Cloud security.
  - AppSec.
  - Forense e IR.
- Hay una base común a todos los dominios (la del capítulo de conceptos).
- Sin experiencia: prácticas o becas en empresas medianas.
- Hace falta dedicarle muchísimas horas, así que conviene elegir algo que guste.

## Herramientas

**53:35 Filtraciones.** Firefox Monitor (ahora Mozilla Monitor) y Have I Been Pwned (correo o teléfono, con suscripción a alertas) dicen *qué* se filtró. Intelligence X muestra los datos filtrados, por unos 2.500 €/año; la prueba de 7 días no los enseña. Existen clones más baratos, así que conviene pedir la retirada de tus datos.

**56:25 Análisis de URL y ficheros.** VirusTotal agrega motores. Ojo: comparte las muestras con los fabricantes, así que no subas exploits ni binarios propios. Se valora más la detección de un motor grande (Kaspersky, Malwarebytes) que la de uno pequeño. Una URL acortada se desacorta antes de analizarla, sin visitarla. Alternativas: Hybrid Analysis, OPSWAT MetaDefender Cloud, el escáner de Fortinet (FortiGuard), Jotti y Kaspersky OpenTIP.

**01:00:38 Contraseñas.** Usar un generador que no produzca contraseñas filtradas. "The Password Game" sirve como ejercicio. Un comprobador solo es fiable si funciona en local, sin enviar nada.

**01:02:10 Antivirus "Ghost".** Repositorio de GitHub en Rust, multiplataforma y local, sin envío de datos.
- Instalación en Windows: `winget install Git`, rustup, toolchain `stable-x86_64-pc-windows-msvc`, las Build Tools de Visual Studio 2022 (C++), reiniciar, `git clone` y `cargo build --release`.
- Binarios: `ghost-cli.exe` y `ghost-tui.exe`.
- Opciones: `--pid`, `--process <nombre>`, `--watch --interval <s>`.
- No sustituye a un antivirus de pago; es una capa más.
- **Antes de recomendarlo, verificar el repo** (autor, estrellas, actividad, código): el vídeo no da la URL completa.

## Privacidad

**01:09:10 WhatsApp.**
- E2E cifra el contenido, pero Meta ve los metadatos: número, dispositivo, IP, uso, ubicación, logs y diagnóstico. Así lo admite su política.
- Es un servicio centralizado con infraestructura global, sujeta a varias jurisdicciones.
- Reportar un mensaje hace que el cliente envíe a Meta una copia nueva fuera del canal E2E. Según ProPublica, se envían el mensaje reportado y los 4 anteriores.
- Lo revisan sistemas automáticos y moderadores humanos subcontratados. Se conserva aunque borres el mensaje, más tiempo si hay obligación legal.
- "Ver una vez" solo protege frente al receptor.
- Los términos incluyen una licencia mundial sobre el contenido, limitada a operar el servicio.
- Escala del curso: WhatsApp < Telegram/Signal < Session/SimpleX.
- Se puede seguir usando, pero sin enviar nada multimedia sensible.

**01:18:21 Privacidad ≠ anonimato.** Puede haber una comunicación privada pero no anónima, o anonimato sin privacidad.

**01:20:12 Huella digital.** La forman datos activos (publicaciones, emails con metadatos, reseñas, compras) y pasivos (logs de servidor con IP, sistema y navegador; cookies). Combinados dibujan un retrato. Una VPN no basta si el comportamiento y las cuentas siguen siendo los mismos.

**01:23:01 Consultar la huella.** Cover Your Tracks de la EFF: bits de información, user-agent, zona horaria, CPU y núcleos, RAM, idioma, resolución, profundidad de color. Personalizar mucho el navegador te hace único.

**01:25:04 User-agent.**
- Ejemplo: la web de Microsoft ofrece la herramienta `.exe` a Windows y la ISO al resto.
- Formas de cambiarlo:
  1. Burp, de forma manual.
  2. DevTools → ⋮ → More tools → Network conditions → desmarcar "Use browser default".
  3. Extensión "User-Agent Switcher and Manager".
- El cambio solo afecta a ese navegador. Debe acompañar al cambio de IP.

**01:29:27 / 01:35:45 Navegadores.** Ver [navegadores.md](navegadores.md).

**01:48:51 Cloudflare WARP.**
- Cloudflare es una CDN con unos 20 % del tráfico web, que también frena DDoS con desafíos.
- WARP sale de la app 1.1.1.1 (que empezó como DNS).
- Cifra el tráfico hasta Cloudflare y oculta la IP real; suele ser rápido.
- Te conecta al nodo más cercano, así que no se puede elegir país ni saltar bloqueos geográficos.
- Mejor que una VPN-extensión o la VPN de Opera. WARP+ es de pago.
- Descarga en 1.1.1.1 / one.one.one.one. Un único interruptor, que actúa a nivel de todo el sistema.

**01:55:34 El negocio de las VPN.**
- Existe un "mapa de relaciones de VPN" interactivo: rojo = propiedad, azul = asociación o infraestructura compartida.
- Ejemplos:
  - Nord Security: NordVPN, Surfshark y Atlas VPN, con recursos compartidos.
  - Cloudflare: WARP.
  - McAfee: TunnelBear.
  - Proton: solo su propio ecosistema.
  - Avast: AVG VPN; Avast pertenece a Gen Digital (NortonLifeLock), dueña también de Norton VPN.
  - Kape Technologies: ExpressVPN, CyberGhost, PIA y la web vpnMentor.
- Cambiar entre marcas del mismo grupo no cambia nada. Las reseñas de medios del mismo grupo tienen conflicto de interés.

**02:01:45 Wi-Fi sensing.**
- Bandas de 2,4 / 5 / 6 GHz. El cuerpo humano (con su agua) refleja y absorbe la señal.
- CSI (Channel State Information) es preciso: detecta movimiento, gestos e incluso tecleo.
- RSSI (intensidad de señal) es tosco: detecta movimiento básico.
- Usos: vigilancia sin cámaras (sistemas comerciales que detectan constantes vitales), wifi sensing militar para ver a través de muros, drones.
- En la práctica da representaciones 3D toscas; no es algo de un pentest normal.

**02:07:20 Windows frente a Linux.**
- Windows prioriza la compatibilidad; Linux es modular.
- En empresa domina Active Directory, y Linux puede unirse a AD.
- Ofensiva, forense y análisis de malware se hacen desde Linux (Kali, Parrot): Windows es el paciente y Linux, el laboratorio.
- En GRC predomina Windows.
- En la nube, Linux: el curso cita ~85 % de las instancias de AWS y ~96 % de los clústeres de Kubernetes.
- Hay migración de AD hacia la nube. Hace falta saber los dos, entendiendo cómo funcionan por dentro, no solo los comandos.

**02:13:40 IA local.**
- Las IA en la nube (ChatGPT, Claude, Gemini) pueden usar o revisar las conversaciones; no subir documentación sensible.
- Usar la API sigue siendo la nube.
- Regla: si el modelo no corre en tu máquina, no le des datos sensibles.
- Ollama (runtime y gestor de modelos, API en `localhost:11434`) o LM Studio.
- Solo modelos de pesos abiertos (Llama, DeepSeek, Qwen), que funcionan sin conexión. Opcionalmente, dentro de una VM sin red.
- El curso recomienda `qwen3-vl:4b`: Qwen3 de Alibaba, VL = visión y lenguaje, 4B parámetros. Más parámetros dan más calidad pero piden más RAM o VRAM. En equipos viejos, un modelo solo de texto.
- La IA local es para lo sensible; la de la nube, para el resto.

## Correcciones

- "El 99 % de los hackeos a empresas atacan a empleados": es retórica. Informes como el DBIR de Verizon sitúan el factor humano en torno al 60-70 %. La idea (lo humano domina) es válida; la cifra, no.
- "Un modelo de IA son millones de líneas de código": un modelo son **pesos** (parámetros) que ejecuta un runtime.
- "4B = 4 billones": en español, 4B son **4.000 millones** (*billion* inglés).
- Las prefs `extensions.webextensions.base-content-security-policy(.v3)` son la CSP por defecto de las extensiones. No equivalen a "cortar internet a las extensiones" como dice el vídeo. No recomendar tocarlas sin entenderlas.
- El curso promociona herramientas de Hixec (tools, Shields, Hixec Code) como "más potentes". No hay forma de verificarlo: tratarlo como publicidad.
- "Do Not Track" está obsoleto y casi ninguna web lo respeta; el propio vídeo admite que "no garantiza nada". En su lugar existe Global Privacy Control (GPC).
