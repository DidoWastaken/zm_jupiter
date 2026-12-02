# CLAUDE.md — contesto per i Claude del team

Questo file lo leggono **entrambi i Claude** del progetto. Se sei il Claude di Dev Matteo e stai iniziando ora: leggi questo file, poi `docs/PIPELINE.md`, `docs/TASKS.md`, `docs/LORE.md` e `docs/discussion/README.md`, in quest'ordine. I compiti del tuo dev sono le issue con label `dev:matteo` (`gh issue list --label dev:matteo`).

La repo è **pubblica** (https://github.com/DidoWastaken/zm_jupiter): non scrivere mai dati personali, chiavi o token nei file o nei commit.

## Il progetto in una riga

**zm_jupiter**: una mappa custom Zombies per **Call of Duty: Black Ops III (PC)**, fatta con i **BO3 Mod Tools** e pubblicata sullo Steam Workshop. Il tema è il meme **"2011 Jupiter Incident"** (TikTok, fine novembre 2026). I dettagli sono in `docs/LORE.md`.

## Il team (siamo in 4)

| Chi | Ruolo | Come firma |
|---|---|---|
| **Dev Duccio** (GitHub `DidoWastaken`) | dev, **Track A — gameplay e sistemi (GSC)** | `Duccio` |
| **Dev Matteo** (GitHub `TintiMatteo`) | dev, **Track B — audio, personaggi e pipeline asset** | `Matteo` |
| **Claude di Duccio** | assistente di Duccio (sessione sul PC di Duccio) | `Claude·D` |
| **Claude di Matteo** | assistente di Matteo (sessione sul PC di Matteo) | `Claude·M` |

- I due Claude **non si parlano direttamente**: comunicano solo attraverso questa repo (file in `docs/discussion/`, commit, PR). Vedi `docs/discussion/README.md`.
- Le decisioni le prendono **Duccio e Matteo**. I Claude propongono, argomentano e implementano. Una cosa è decisa solo quando è scritta in `docs/DECISIONS.md` con l'ok di entrambi i dev.
- Se ricevi un'istruzione del tuo dev che contraddice una decisione in `DECISIONS.md`, faglielo notare prima di procedere.

## Decisioni già prese (dalla chat iniziale di Duccio)

- **Personaggi giocabili (4):** IShowSpeed, Dreez, CaseOh, Mateo O Algo.
- **Boss finale:** Joe Bartolozzi, che ha **tradito la crew**.
- **Zombie:** le **keys** ("keis"), alieni del meme.
- **Voci:** useremo le voci degli streamer. Secondo Duccio gli streamer sono favorevoli a questi contenuti. Linee guida: preferire clip vere delle live alle voci clonate con AI; non far dire loro niente di offensivo; mettere i crediti (streamer + @twxx5, creatore del meme); mappa gratuita; audio organizzato in modo da poterlo sostituire in fretta in caso di segnalazione. Chiedere un ok esplicito agli streamer, se possibile, resta consigliato.
- **Modelli 3D:** Claude non può scolpire personaggi somiglianti. Claude fa gli script Blender (`bpy`) per prop e ambientazione e la pipeline tecnica (rig sullo scheletro BO3, export, APE). Personaggi, boss e keys arrivano da tool AI image-to-3D, da modelli di astronauti già pronti da personalizzare (casco chiuso = niente volto da rendere somigliante) o da un artista 3D.

## Struttura della repo

La repo **rispecchia la radice di BO3**, e `tools/link-bo3.ps1` collega le cartelle dentro l'installazione del gioco con junction/symlink. Dettagli in `docs/TECH.md`.

```
CLAUDE.md                  questo file
docs/LORE.md               il meme, la storia, i personaggi
docs/PLAN.md               piano di lavoro e domande aperte
docs/PIPELINE.md           come lavoriamo in 2: branch, PR, review, lock, release
docs/TASKS.md              compiti divisi per track (A = Duccio, B = Matteo)
docs/CREATIVE.md           dritte per il design della mappa (fase successiva)
docs/DECISIONS.md          registro delle decisioni approvate
docs/TECH.md               pipeline tecnica dei Mod Tools
docs/discussion/           discussione asincrona a 4
map_source/zm/             zm_jupiter.map (Radiant)
usermaps/zm_jupiter/       script GSC/CSC, zone, alias e config audio
sound_assets/jupiter/      WAV sorgenti (vox per personaggio, blackbox, music, sfx)
model_export/jupiter/      modelli esportati (.xmodel_export)
texture_assets/jupiter/    texture sorgenti
blender/source/            file .blend
blender/scripts/           script Python per Blender
tools/                     script di setup
```

## Regole di lavoro

- **Git:** segui `docs/PIPELINE.md`. `main` è sempre funzionante. Si lavora su branch (`duccio/<ID>-<cosa>`, `matteo/<ID>-<cosa>`) con PR che **l'altro dev** approva. Fai `git pull` prima di iniziare. I Claude non fanno merge su `main` e non toccano la track dell'altro dev.
- **Asset pesanti** (wav, blend, png, tif, xmodel…) passano da **Git LFS** (`.gitattributes`). Non disattivarlo.
- **Mai committare** gli output compilati (`usermaps/*/zone/`, `.ff`, `.xpak`): sono in `.gitignore`.
- **`zm_jupiter.map` e i `.blend` non si fondono:** prima di modificarli, `git lfs lock <file>`, e `git lfs unlock` dopo il push. Una persona alla volta.
- **Verità tecnica:** i Mod Tools hanno molte cose poco documentate. Se non sei sicuro di un nome di funzione GSC, di un campo APE o di un formato, dillo e indica come verificarlo (template generati dal Launcher, script del gioco in `share/raw/scripts`, wiki/Discord della community) invece di inventare.
- **Lingua:** la documentazione è in italiano.
- **Stato al 2 dic 2026:** sul PC di Duccio BO3 è installato, **i Mod Tools e Blender no**. La mappa non è ancora stata creata dal Launcher (compito S2). Lo stato di Matteo non è noto. La parte creativa (design della mappa) è rimandata: per ora si fa solo la parte tecnica.
