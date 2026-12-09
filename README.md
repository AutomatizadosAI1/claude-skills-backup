# Pasar tus skills de Claude Code al portátil Ubuntu (Acer)

Tienes dos tipos de "skills" en este Windows, y se migran de forma distinta:

1. **91 plugins de 4 marketplaces públicos** (marketing-skills, c-level-agents, seo-*, ecc, etc.) — no se copian archivos, se reinstalan con un comando en el Ubuntu.
2. **~22 skills personales/tuyas** (seo, seo-*, remotion-*, hyperframes*, editar-reels-claude, wallapop-cli, etc.) — estas sí hay que copiarlas físicamente, porque solo existen en tu disco.

Te adjunto 3 archivos:
- `instalar-skills-ubuntu.sh` → instala los 91 plugins automáticamente.
- `skills-personalizadas-adria.tar.gz` (4,1 MB) → tus skills propias, comprimidas.
- este documento.

## Paso 1 — Instalar Claude Code en el Ubuntu

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Abre una terminal nueva y entra una vez con `claude` para iniciar sesión (misma cuenta que usas aquí).

## Paso 2 — Instalar los 91 plugins de marketplace

Copia `instalar-skills-ubuntu.sh` al Ubuntu (por USB, por correo, por Google Drive... lo que te sea más cómodo) y ejecútalo:

```bash
chmod +x instalar-skills-ubuntu.sh
./instalar-skills-ubuntu.sh
```

Tarda unos minutos porque instala uno a uno. Al final te dice si alguno falló. Si falla alguno, suele ser porque el marketplace se registró con otro nombre interno: ejecuta `claude plugin marketplace list` y ajusta el nombre después de la `@` en ese plugin.

Esto te deja instalados, entre otros: todos los `c-level-agents:*`, `product-skills:*`, `pm-skills:*`, `marketing-skills:*`, `engineering-skills:*`, `compliance-os:*`, el paquete grande `ecc` (cientos de sub-skills `ecc:*`), y `watch` (claude-video).

## Paso 3 — Copiar tus skills personales

Estas no están en ningún marketplace: son las que te has hecho tú o que te bajaste suelto (SEO, Remotion, HyperFrames, edición de reels, Wallapop, etc.). Van en `~/.claude/skills/` del Ubuntu.

1. Pasa `skills-personalizadas-adria.tar.gz` al Ubuntu (USB, Drive, lo que prefieras).
2. En el Ubuntu:

```bash
mkdir -p ~/.claude/skills
tar -xzf skills-personalizadas-adria.tar.gz -C ~/.claude/skills
```

Eso te deja ahí: `seo` + todas las `seo-*` (local, technical, schema, content, backlinks...), los `remotion-*`, `hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `editar-reels-claude`, `edicion-reel-viral`, `editor-ia-viralium`, `it-reelsmaker`, `mi-editor-adriempire`, `captions-overlay`, `media-use`, `wallapop-cli`, `google-search-console`, `apple-design`, `ciberseguridad-privacidad-101`, `conceptos-ia-101`, `reverse-engineer-anything`.

**Un aviso con `editar-reels-claude`:** al comprimir quité su carpeta `node_modules` (es de Puppeteer, pesa 50 MB y está compilada para Windows, no sirve en Linux). Si vas a usar esa skill en el Ubuntu, entra en su carpeta y haz `npm install` ahí para que se regenere para Linux:

```bash
cd ~/.claude/skills/editar-reels-claude/scripts
npm install
```

## Lo que NO he copiado (y por qué)

- `~/.claude/skills/synced/` y `~/.claude/skills/learned/` — son cachés internos de sincronización de la app de escritorio, no skills que hayas escrito tú; se regeneran solos.
- Tus memorias (este índice que lees en cada conversación) — viven en `~/.claude/projects/.../memory/` y son por proyecto/carpeta de trabajo, no algo que se "instale"; si quieres que el Ubuntu arranque con el mismo contexto de tus proyectos, dímelo y vemos cómo pasarlo.
- Credenciales, tokens o `settings.json` — no los incluyo por seguridad; eso lo vuelves a configurar tú mismo en el Ubuntu la primera vez que abras cada integración.

## Comprobar que ha quedado igual

Dentro de una sesión de Claude Code en el Ubuntu, pídeme (o pide a Claude) que liste las skills disponibles, o ejecuta:

```bash
claude plugin list
```

y compara el número con los 91 de aquí.
