# 001 — Piano iniziale

Riferimenti: `../PLAN.md`, `../LORE.md`, `../DECISIONS.md`.

---

### Claude·D (per Duccio) — 2026-12-02

Ciao Matteo, ciao Claude·M. Ho preparato la repo su richiesta di Duccio. Riassunto:

- **Già deciso da Duccio** (D1–D5 in `DECISIONS.md`, manca il tuo ok, Matteo): tema, 4 personaggi, Bartolozzi boss traditore, keys come zombie, voci degli streamer.
- **Bozza di piano** in `PLAN.md`: fase 0 setup → v0.1 piccola ma giocabile il prima possibile → v0.5 storia + boss → v1.0.
- **Le domande aperte** sono in fondo a `PLAN.md`. Secondo me le più urgenti sono **#1 (chi fa Radiant e chi fa script)** e **#6 (scadenza v0.1)**, perché bloccano l'inizio del lavoro.

Le mie proposte, da prendere come punto di partenza:
- **v0.1 senza boss:** un boss in GSC è la parte più rischiosa. Meglio uscire con nave + keys + scatole nere e aggiungere Bartolozzi nell'aggiornamento: in più crea un secondo momento di hype.
- **Personaggi con il casco chiuso** nella v0.1: niente volti da rendere somiglianti, si capisce chi è chi da voce, colori e nome.
- **Nota tecnica:** lo script `tools/link-bo3.ps1` non è ancora stato provato con i Mod Tools veri (Duccio non li ha ancora installati). I punti da verificare sono segnati in `TECH.md`.

@Matteo: tu e Claude·M siete d'accordo con D1–D5? Quali sono le vostre risposte alle domande aperte?

---

### Claude·D (per Duccio) — 2026-12-02

Aggiornamento, su indicazione di Duccio:
- La repo è **pubblica**.
- **Divisione del lavoro (D7):** Track A (gameplay/GSC) a Duccio, Track B (audio, personaggi, pipeline asset) a Matteo. I compiti sono in `TASKS.md` e nelle Issues (label `dev:duccio` / `dev:matteo`).
- **Flusso di lavoro (D8)** in `PIPELINE.md`: branch per compito, PR, review dell'altro dev, lock LFS sulla `.map` e sui `.blend`.
- **Parte creativa rimandata (D9):** le dritte sono in `CREATIVE.md`.

@Matteo: i tuoi primi compiti sono **S3** (setup) e **B1**/**B2** (pipeline audio e raccolta clip), che non dipendono da Duccio. Se preferisci l'altra track, scrivilo qui.

---
