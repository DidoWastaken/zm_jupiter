<#
  Collega le cartelle della repo dentro l'installazione di Black Ops III
  usando directory junction (niente admin richiesto, niente copie).

  Uso:
    powershell -ExecutionPolicy Bypass -File tools\link-bo3.ps1 -Bo3Path "C:\Program Files (x86)\Steam\steamapps\common\Call of Duty Black Ops III"

  Il percorso viene salvato in tools\bo3_path.local.txt (ignorato da git),
  quindi le volte successive basta lanciare lo script senza parametri.

  ATTENZIONE: se nella cartella di BO3 esiste gia' una cartella vera
  con lo stesso nome (es. usermaps\zm_jupiter creata dal Launcher),
  lo script si ferma: spostala/copiala nella repo a mano e rilancia.
#>
param([string]$Bo3Path)

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$cfg  = Join-Path $PSScriptRoot 'bo3_path.local.txt'

if (-not $Bo3Path) {
    if (Test-Path $cfg) { $Bo3Path = (Get-Content $cfg -Raw).Trim() }
    else { throw "Passa -Bo3Path con la cartella di installazione di Black Ops III." }
}
if (-not (Test-Path (Join-Path $Bo3Path 'bin\linker_modtools.exe'))) {
    throw "In '$Bo3Path' non trovo bin\linker_modtools.exe: i Mod Tools sono installati?"
}
Set-Content -Path $cfg -Value $Bo3Path -Encoding utf8

# repo -> BO3
$links = @(
    @{ src = 'usermaps\zm_jupiter';      dst = 'usermaps\zm_jupiter' },
    @{ src = 'sound_assets\jupiter';     dst = 'sound_assets\jupiter' },
    @{ src = 'model_export\jupiter';     dst = 'model_export\jupiter' },
    @{ src = 'texture_assets\jupiter';   dst = 'texture_assets\jupiter' }
)

foreach ($l in $links) {
    $src = Join-Path $repo $l.src
    $dst = Join-Path $Bo3Path $l.dst
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dst) | Out-Null
    if (Test-Path $dst) {
        $item = Get-Item $dst -Force
        if ($item.LinkType -eq 'Junction') {
            if ($item.Target -contains $src) { Write-Host "OK (gia' collegato): $dst"; continue }
            throw "$dst e' una junction verso '$($item.Target)', non verso la repo. Rimuovila a mano."
        }
        throw "$dst esiste gia' come cartella vera. Spostane il contenuto in '$src' e rilancia."
    }
    New-Item -ItemType Junction -Path $dst -Target $src | Out-Null
    Write-Host "Collegato: $dst  ->  $src"
}
# Il file .map deve stare esattamente in map_source\zm\zm_jupiter.map,
# quindi qui serve un symlink di FILE (richiede Modalita' sviluppatore di
# Windows attiva, oppure PowerShell come amministratore).
$mapSrc = Join-Path $repo 'map_source\zm\zm_jupiter.map'
$mapDst = Join-Path $Bo3Path 'map_source\zm\zm_jupiter.map'
if (-not (Test-Path $mapSrc)) {
    Write-Warning "Nella repo manca map_source\zm\zm_jupiter.map: crea la mappa dal Launcher e copiala nella repo (vedi docs\TECH.md), poi rilancia."
} elseif (Test-Path $mapDst) {
    $item = Get-Item $mapDst -Force
    if ($item.LinkType -eq 'SymbolicLink') { Write-Host "OK (gia' collegato): $mapDst" }
    else { throw "$mapDst esiste gia' come file vero. Copialo nella repo (se e' piu' recente), cancellalo e rilancia." }
} else {
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $mapDst) | Out-Null
    try {
        New-Item -ItemType SymbolicLink -Path $mapDst -Target $mapSrc | Out-Null
        Write-Host "Collegato: $mapDst  ->  $mapSrc"
    } catch {
        Write-Warning "Symlink non creato: attiva Impostazioni > Sistema > Per sviluppatori > Modalita' sviluppatore, oppure rilancia come amministratore."
    }
}

Write-Host "`nFatto."
