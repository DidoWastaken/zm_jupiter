# Pipeline tecnica — BO3 Mod Tools

> Le cose segnate **[da verificare]** vanno controllate sui file veri dei Mod Tools appena installati: non sono ancora state provate in questo progetto.

## 1. Setup del PC (una volta per dev)

1. **Steam → Libreria → Strumenti → "Call of Duty: Black Ops III - Mod Tools"** → installa.
2. **Git + Git LFS:** `git lfs install` (una volta per PC).
3. Clona la repo **fuori** dalla cartella di BO3 (es. `Documents\dev\zm_jupiter`).
4. **Blender** + plugin **BlenderCoD** (export `.xmodel_export` / `.xanim_export`).
5. **Python 3 e ffmpeg** (per gli script di `tools/`, es. la pipeline audio B1):
   `winget install Python.Python.3.12` e `winget install Gyan.FFmpeg`.
   Attenzione: se `python` apre il Microsoft Store, è solo un collegamento e Python non è installato davvero.
6. **Modalità sviluppatore di Windows** attiva (Impostazioni → Sistema → Per sviluppatori): serve allo script per creare il symlink del file `.map` senza diritti di amministratore.

## 2. Creare la mappa (una volta sola, lo fa UN dev)

1. Apri **Mod Tools Launcher** (`bin\modtools_launcher.exe`) → **New** → template **zm** → nome `zm_jupiter`.
2. Il Launcher crea:
   - `map_source\zm\zm_jupiter.map`
   - `usermaps\zm_jupiter\` (script, zone_source, sound…)
3. **Sposta** quei file nella repo, negli stessi percorsi (`map_source\zm\zm_jupiter.map`, `usermaps\zm_jupiter\…`), cancella gli originali dalla cartella di BO3.
4. Lancia `tools\link-bo3.ps1 -Bo3Path "<cartella BO3>"`.
5. Dal Launcher: **Compile + Light + Link** → **Run** per provare. Committa, apri una PR.

L'altro dev poi: `git pull` → `tools\link-bo3.ps1 -Bo3Path "<sua cartella BO3>"` → compila.

## 3. Cosa collega `tools/link-bo3.ps1`

| Nella repo | Dentro BO3 | Tipo |
|---|---|---|
| `usermaps\zm_jupiter` | `usermaps\zm_jupiter` | junction |
| `sound_assets\jupiter` | `sound_assets\jupiter` | junction |
| `model_export\jupiter` | `model_export\jupiter` | junction |
| `texture_assets\jupiter` | `texture_assets\jupiter` | junction |
| `map_source\zm\zm_jupiter.map` | `map_source\zm\zm_jupiter.map` | symlink file |

Così Radiant, APE e il Launcher lavorano direttamente sui file della repo.

**[da verificare]** che i Mod Tools risolvano junction e symlink senza problemi, soprattutto la build del `.map` e i percorsi relativi di APE.

## 4. Audio

- **Formato:** WAV PCM 16 bit, 48 kHz. Mono per i suoni posizionali 3D, stereo per musica e audio 2D.
- **Sorgenti:** `sound_assets/jupiter/{vox/<personaggio>, blackbox, music, sfx}`.
- **Alias:** un CSV in `usermaps/zm_jupiter/sound/aliases/` (es. `zm_jupiter.csv`), incluso nella zone config `usermaps/zm_jupiter/sound/zoneconfig/zm_jupiter.szc`. **[da verificare]** colonne esatte e sintassi dell'include partendo dai file generati dal template.
- **Naming proposto:** `vox_<pg>_<evento>_<n>`, ad esempio `vox_speed_down_00`, `vox_caseoh_box_02`, `blackbox_log_03`, `vox_bartolozzi_phase2_00`.
- **Nel codice GSC:** `PlaySound()`, `PlaySoundAtPosition()`, `PlayLocalSound()`.
- **Sostituibilità:** ogni battuta degli streamer ha il suo alias, così si può rimpiazzare il file senza toccare il codice.

### Battute minime per personaggio
cade a terra · rianima · compra dalla Mystery Box · prende un perk · Pack-a-Punch · inizio round · tante kill di fila · ultimo rimasto in vita · trova una scatola nera.

## 5. Modelli

- **Personaggi giocabili:** rig sullo **scheletro dei personaggi BO3** (ossa `j_…`, es. `j_spine4`, `j_head`), altrimenti le animazioni del gioco non funzionano.
- **Export:** Blender + BlenderCoD → `.xmodel_export` in `model_export/jupiter/` → importazione in **APE** (Asset Property Editor) come xmodel.
- **Texture:** sorgenti in `texture_assets/jupiter/` → image + material in APE.
- **Script Blender:** in `blender/scripts/`. Ogni script ha un'intestazione con cosa genera e come lanciarlo (Blender → Scripting → Apri → Esegui).

## 6. Pubblicazione

Workshop dal Launcher (tab Workshop / `workshop.json` in `usermaps/zm_jupiter`). Crediti obbligatori nella descrizione: streamer, @twxx5, il team.
