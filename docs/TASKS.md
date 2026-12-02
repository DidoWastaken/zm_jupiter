# Compiti — parte "coding"

La parte creativa (design della mappa, storia, look) si fa dopo: le dritte sono in [CREATIVE.md](CREATIVE.md).
Ogni compito ha la sua **issue su GitHub** con lo stesso ID. Lo stato aggiornato è sulle issue, non qui.

**Legenda:** 🔴 blocca altri compiti · ⏳ dipende da un altro compito

---

## Fase 0 — Setup (tutti e due, subito)

| ID | Chi | Compito | Fatto quando |
|---|---|---|---|
| **S1** | Duccio | Installare Mod Tools, Blender, BlenderCoD. Attivare Modalità sviluppatore di Windows. | Launcher e Blender si aprono |
| **S2** 🔴 | Duccio | Creare `zm_jupiter` dal Launcher, portarlo nella repo, provare `tools/link-bo3.ps1`, sistemarlo se serve, aggiornare `TECH.md` togliendo i **[da verificare]** risolti | la mappa template compila e parte dai file della repo |
| **S3** | Matteo | Accettare l'invito, clonare, installare Mod Tools, Blender, BlenderCoD, Git LFS | Launcher e Blender si aprono |
| **S4** ⏳S2 | Matteo | `git pull`, lanciare `link-bo3.ps1`, compilare e avviare la mappa | la mappa parte anche sul PC di Matteo |

---

## Track A — Duccio: gameplay e sistemi (GSC)

| ID | Milestone | Compito | Fatto quando |
|---|---|---|---|
| **A1** ⏳S2 | v0.1 | **Struttura degli script:** dividere la logica in moduli (`scripts/zm/jupiter/*.gsc`) inclusi dal file principale. Convenzione di nomi e flag documentata in `TECH.md`. | il template compila con la nuova struttura |
| **A2** ⏳A1 | v0.1 | **Strumenti di debug:** comandi dev (dvar/devgui) per saltare round, dare punti, attivare/resettare gli step dell'easter egg, spawnare una key. Disattivati nella build pubblica. | si usano in partita e non si vedono nella release |
| **A3** ⏳A1 | v0.1 | **Sistema scatole nere:** trigger "Premi F" su un modello, riproduce l'alias audio, ogni scatola si usa una volta sola per partita, stato condiviso tra i giocatori, contatore trovate/totali. Configurabile da una tabella (id → posizione/alias). | 3 scatole di prova funzionano in co-op |
| **A4** ⏳A1 | v0.1 | **Keys:** parametri delle keys (vita, velocità) per round; predisposizione per varianti (base/veloce) e per il cambio modello quando arriveranno gli asset. | si può passare da un modello di key a un altro cambiando una riga |
| **A5** ⏳A3 | v0.5 | **Easter egg:** macchina a stati con step e flag, collegata alle scatole nere, che porta allo sblocco del boss. | si arriva dall'inizio allo sblocco del boss |
| **A6** ⏳A5 | v0.5 | **Boss Bartolozzi:** IA, fasi (umana → fusione con le keys → fase finale con obiettivo), vita in base al numero di giocatori, fine partita. Valutare prima se partire da un'IA boss esistente (licenza!). | boss battibile in solo e in 4 |

## Track B — Matteo: audio, personaggi e pipeline asset

| ID | Milestone | Compito | Fatto quando |
|---|---|---|---|
| **B1** | v0.1 | **Pipeline audio:** script (`tools/`) che (1) converte le clip in WAV 48 kHz 16 bit con ffmpeg, (2) genera il CSV degli alias dai nomi dei file (`vox_<pg>_<evento>_<n>.wav`). Colonne del CSV ricavate dal template generato in S2. | basta aggiungere un WAV, lanciare lo script e compilare |
| **B2** | v0.1 | **Raccolta clip:** lista delle battute per personaggio (vedi `TECH.md` §4) e prime clip tagliate per tutti e 4 + Bartolozzi. Fonte di ogni clip annotata in `sound_assets/jupiter/SOURCES.md`. | ogni evento ha almeno 1 battuta per personaggio |
| **B3** ⏳S2 | v0.1 | **I 4 personaggi giocabili:** assegnazione dei personaggi ai giocatori, modelli provvisori (astronauta base) e collegamento ai set di battute. | in co-op ognuno è un personaggio diverso |
| **B4** ⏳B1, B3 | v0.1 | **Sistema battute (vox):** GSC che collega gli eventi (down, rianimazione, box, perk, Pack-a-Punch, inizio round, serie di kill, ultimo in vita, scatola nera trovata) alle battute del personaggio giusto, con cooldown per non spammare. | le battute partono al momento giusto e non si sovrappongono |
| **B5** ⏳S3 | v0.1 | **Pipeline modelli:** Blender → BlenderCoD → APE. Primo prop di prova (la scatola nera, con script Blender di Claude) visibile in gioco. Guida passo passo in `TECH.md` §5. | la scatola nera custom è in mappa |
| **B6** ⏳B5 | v0.5 | **Rig dei personaggi:** procedura e script di controllo per agganciare un modello allo scheletro dei personaggi BO3 (nomi delle ossa, scala, orientamento). | un modello custom si muove con le animazioni del gioco |
| **B7** | v0.1 | **Build e release:** script di compilazione da riga di comando (se i Mod Tools lo permettono), `docs/RELEASE.md` con checklist di playtest e pubblicazione sul Workshop. | si fa una build di release seguendo solo il documento |

---

## Come sono bilanciate le track

- **Duccio** ha il "cervello" della mappa: struttura del codice, scatole nere, easter egg, boss. A6 è il compito più pesante del progetto.
- **Matteo** ha tutto quello che si sente e si vede dei personaggi, più le pipeline che servono a entrambi. B4 è GSC, quindi programma anche lui.
- **Punti di contatto:** A3 ↔ B2 (gli alias delle scatole nere), A4 ↔ B5 (modelli delle keys), A6 ↔ B4 (battute del boss). Qui ci si mette d'accordo prima, nella issue.
- Le track si possono **scambiare** se uno dei due preferisce: basta scriverlo in `DECISIONS.md`.
