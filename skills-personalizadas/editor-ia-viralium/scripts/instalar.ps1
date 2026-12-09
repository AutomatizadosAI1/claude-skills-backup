# Instalador del Editor IA Viralium (Windows).
#   powershell -ExecutionPolicy Bypass -File instalar.ps1             instala herramientas + skills
#   powershell -ExecutionPolicy Bypass -File instalar.ps1 -Verificar  solo comprueba
#   powershell -ExecutionPolicy Bypass -File instalar.ps1 -SoloSkills no toca programas del sistema
# Códigos de salida: 0 todo bien · 1 falló algo (ver log) · 3 falta winget / permisos (lo hace la persona)
param([switch]$Verificar, [switch]$SoloSkills)

$ErrorActionPreference = "Continue"
$SkillsDir = if ($env:CLAUDE_SKILLS_DIR) { $env:CLAUDE_SKILLS_DIR } else { Join-Path $HOME ".claude\skills" }
$EstadoDir = if ($env:EDITOR_IA_HOME) { $env:EDITOR_IA_HOME } else { Join-Path $HOME ".editor-ia-viralium" }
$Log = Join-Path $EstadoDir "instalacion.log"
New-Item -ItemType Directory -Force -Path $SkillsDir, $EstadoDir | Out-Null
"" | Set-Content $Log

$RepoReels = "https://github.com/itpartypattaya/reels-montage.git"
$RepoHF = "https://github.com/heygen-com/hyperframes.git"
$RepoRemotion = "https://github.com/remotion-dev/skills.git"
$HFCore = @("hyperframes", "hyperframes-cli", "hyperframes-registry", "media-use")
$PyPkgs = @("faster-whisper", "Pillow", "opencv-python-headless")
$script:Fallos = 0

function Ok($m)   { Write-Host "  [OK] $m" -ForegroundColor Green }
function Warn($m) { Write-Host "  [!]  $m" -ForegroundColor Yellow }
function Err($m)  { Write-Host "  [X]  $m" -ForegroundColor Red; $script:Fallos++ }
function Paso($m) { Write-Host "`n$m" -ForegroundColor White }
function Tiene($c) { [bool](Get-Command $c -ErrorAction SilentlyContinue) }
function Run { param([string]$Exe, [string[]]$ArgList)
  "`$ $Exe $($ArgList -join ' ')" | Add-Content $Log
  & $Exe @ArgList *>> $Log
  return ($LASTEXITCODE -eq 0)
}
function RefrescarPath {
  $env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [Environment]::GetEnvironmentVariable("Path", "User")
}
function Py { if (Tiene "py") { "py" } elseif (Tiene "python") { "python" } else { $null } }

function Verificar-Todo {
  Paso "Programas"
  foreach ($t in @("git", "ffmpeg", "ffprobe", "node", "npm", "npx", "yt-dlp")) {
    if (Tiene $t) { Ok $t } else { Err "$t no está" }
  }
  if (Py) { Ok "python" } else { Err "python no está" }
  Paso "Librerías de Python"
  $py = Py
  foreach ($m in @("faster_whisper", "PIL", "cv2")) {
    if ($py) { & $py -c "import $m" 2>$null }
    if ($py -and $LASTEXITCODE -eq 0) { Ok $m } else { Warn "$m no está (opcional pero recomendado)" }
  }
  Paso "Skills en $SkillsDir"
  foreach ($s in @("it-reelsmaker", "captions-overlay") + $HFCore + @("remotion-best-practices", "remotion-captions", "remotion-render")) {
    if (Test-Path (Join-Path $SkillsDir "$s\SKILL.md")) { Ok $s } else { Err "$s no está" }
  }
}

if ($Verificar) {
  Verificar-Todo
  if ($script:Fallos -eq 0) { Write-Host "`nTodo listo."; exit 0 } else { Write-Host "`nFaltan $script:Fallos piezas."; exit 1 }
}

Write-Host "Editor IA Viralium - instalador"
Write-Host "Log detallado: $Log"

if (-not $SoloSkills) {
  Paso "1/3 Programas (git, ffmpeg, Node.js, Python, yt-dlp)"
  if (-not (Tiene "winget")) {
    Err "Falta winget (Instalador de aplicaciones de Microsoft)."
    Write-Host "  Instala 'App Installer' desde Microsoft Store y vuelve a ejecutar este instalador."
    exit 3
  }
  $paquetes = [ordered]@{ "git" = "Git.Git"; "ffmpeg" = "Gyan.FFmpeg"; "node" = "OpenJS.NodeJS.LTS"; "python" = "Python.Python.3.12"; "yt-dlp" = "yt-dlp.yt-dlp" }
  foreach ($cmd in $paquetes.Keys) {
    $ya = if ($cmd -eq "python") { [bool](Py) } else { Tiene $cmd }
    if ($ya) { Ok "$cmd ya estaba"; continue }
    if (Run "winget" @("install", "--id", $paquetes[$cmd], "-e", "--silent", "--accept-package-agreements", "--accept-source-agreements")) {
      Ok "$cmd instalado"
    } else { Err "no se pudo instalar $cmd (ver $Log)" }
  }
  RefrescarPath

  Paso "2/3 Librerías de Python"
  $py = Py
  if ($py -and (Run $py (@("-m", "pip", "install", "--user", "--upgrade") + $PyPkgs))) { Ok ($PyPkgs -join ", ") }
  else { Warn "no se pudieron instalar las librerías de Python (ver $Log)" }
}

function Copiar-Skill($origen, $nombre) {
  $destino = Join-Path $SkillsDir $nombre
  if (-not (Test-Path (Join-Path $origen "SKILL.md"))) { Err "${nombre}: no encontré SKILL.md"; return }
  if ((Test-Path $destino) -and -not (Test-Path (Join-Path $destino ".editor-ia-viralium"))) {
    $bk = Join-Path $EstadoDir ("respaldo-" + (Get-Date -Format "yyyyMMdd-HHmmss"))
    New-Item -ItemType Directory -Force -Path $bk | Out-Null
    Move-Item $destino $bk
    Warn "$nombre ya existía: copia de seguridad en $bk"
  }
  if (Test-Path $destino) { Remove-Item -Recurse -Force $destino }
  Copy-Item -Recurse $origen $destino
  "instalada por editor-ia-viralium $(Get-Date -Format yyyy-MM-dd)" | Set-Content (Join-Path $destino ".editor-ia-viralium")
  Ok $nombre
}

Paso "3/3 Skills (IT Reelsmaker, Embedded Captions, Remotion, HyperFrames, Media Use)"
if (-not (Tiene "git")) { Err "falta git"; exit 1 }
$tmp = Join-Path ([IO.Path]::GetTempPath()) ("editor-ia-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $tmp | Out-Null
if (-not (Run "git" @("clone", "--depth", "1", $RepoReels, "$tmp\reels"))) { Err "no pude descargar reels-montage" }
if (-not (Run "git" @("clone", "--depth", "1", $RepoHF, "$tmp\hyperframes"))) { Err "no pude descargar hyperframes" }
if (-not (Run "git" @("clone", "--depth", "1", $RepoRemotion, "$tmp\remotion"))) { Err "no pude descargar remotion skills" }

if (Test-Path "$tmp\reels") { Copiar-Skill "$tmp\reels\plugins\it-reelsmaker\skills\it-reelsmaker" "it-reelsmaker" }
if (Test-Path "$tmp\hyperframes") {
  foreach ($s in $HFCore) { Copiar-Skill "$tmp\hyperframes\skills\$s" $s }
  Copiar-Skill "$tmp\hyperframes\.claude\skills\captions-overlay" "captions-overlay"
}
if (Test-Path "$tmp\remotion\skills") {
  Get-ChildItem -Directory "$tmp\remotion\skills" | ForEach-Object { Copiar-Skill $_.FullName $_.Name }
}
Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue

if (Tiene "npx") {
  if (Run "npx" @("-y", "hyperframes", "--version")) { Ok "CLI de HyperFrames listo" } else { Warn "el CLI de HyperFrames se descargará la primera vez que se use" }
}

Verificar-Todo
if ($script:Fallos -eq 0) {
  $cfgPath = Join-Path $EstadoDir "config.json"
  $cfg = if (Test-Path $cfgPath) { Get-Content $cfgPath -Raw | ConvertFrom-Json } else { [pscustomobject]@{} }
  $cfg | Add-Member -NotePropertyName instalado -NotePropertyValue $true -Force
  $cfg | ConvertTo-Json | Set-Content $cfgPath -Encoding UTF8
  Write-Host "`nInstalación completa. Abre una sesión nueva de Claude para que cargue las skills."
  exit 0
} else {
  Write-Host "`nTerminó con $script:Fallos problema(s). Revisa $Log"
  exit 1
}
