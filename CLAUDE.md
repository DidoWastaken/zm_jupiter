# CLAUDE.md — contesto per i Claude del team

Questo file lo leggono **entrambi i Claude** del progetto. Se sei il Claude di Dev Matteo e stai iniziando ora: leggi questo file, poi `docs/LORE.md`, `docs/PLAN.md` e `docs/discussion/README.md`, in quest'ordine.

## Il progetto in una riga

**zm_jupiter**: una mappa custom Zombies per **Call of Duty: Black Ops III (PC)**, fatta con i **BO3 Mod Tools** e pubblicata sullo Steam Workshop. Il tema è il meme **"2011 Jupiter Incident"** (TikTok, fine novembre 2026). I dettagli sono in `docs/LORE.md`.

## Il team (siamo in 4)

| Chi | Ruolo | Come firma |
|---|---|---|
| **Dev Duccio** | dev, co-owner del progetto | `Duccio` |
| **Dev Matteo** | dev, co-owner del progetto | `Matteo` |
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
docs/PLAN.md               piano di lavoro (bozza da discutere)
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

- **Git:** `main` è sempre funzionante. Si lavora su branch (`duccio/<cosa>`, `matteo/<cosa>`) con PR che **l'altro dev** approva. Fai `git pull` prima di iniziare.
- **Asset pesanti** (wav, blend, png, tif, xmodel…) passano da **Git LFS** (`.gitattributes`). Non disattivarlo.
- **Mai committare** gli output compilati (`usermaps/*/zone/`, `.ff`, `.xpak`): sono in `.gitignore`.
- **`zm_jupiter.map` non si fonde bene:** prima di modificarla in Radiant, avvisa in `docs/discussion/` ("prendo la .map") per evitare conflitti. Una persona alla volta.
- **Verità tecnica:** i Mod Tools hanno molte cose poco documentate. Se non sei sicuro di un nome di funzione GSC, di un campo APE o di un formato, dillo e indica come verificarlo (template generati dal Launcher, script del gioco in `share/raw/scripts`, wiki/Discord della community) invece di inventare.
- **Lingua:** la documentazione è in italiano.
- **Stato all'avvio (2 dic 2026):** sul PC di Duccio BO3 è installato, **i Mod Tools no**. La mappa non è ancora stata creata dal Launcher. Lo stato di Matteo non è noto.
