# Piano di lavoro — BOZZA da discutere

> Scritto da Claude·D il 2 dic 2026. **Niente qui è deciso** finché non finisce in `DECISIONS.md`. Commentate in `docs/discussion/001-piano-iniziale.md`.

## Obiettivo

Una mappa Zombies giocabile da 1 a 4 giocatori, a tema "2011 Jupiter Incident", pubblicata sul Workshop **finché il meme è caldo**. Quindi: **prima una versione piccola ma completa, poi aggiornamenti**.

## Fasi proposte

### Fase 0 — Setup (entrambi)
- Mod Tools installati su entrambi i PC, Git LFS, Blender + BlenderCoD.
- Uno dei due crea `zm_jupiter` dal Launcher e lo porta nella repo (`TECH.md` §2).
- L'altro clona, lancia `link-bo3.ps1`, compila e avvia la mappa vuota.
- **Fatto quando:** entrambi avviano la mappa template dai file della repo.

### Fase 1 — v0.1 "giocabile" (obiettivo: il più presto possibile)
- Layout piccolo: interno della nave, 3-4 stanze, 1-2 porte acquistabili.
- Keys = zombie base con modello/reskin provvisorio.
- Mystery Box, wall buy, 4 perk standard, Pack-a-Punch.
- 4 personaggi con un set minimo di battute (vedi `TECH.md` §4).
- 3-4 scatole nere con registrazioni.
- **Niente boss** in v0.1, al massimo un teaser.

### Fase 2 — v0.5 "storia"
- Tutte le scatole nere + easter egg che svela il tradimento.
- **Boss Bartolozzi** (fasi 1-2-finale, vedi `LORE.md`).
- Modelli definitivi dei personaggi e delle keys.

### Fase 3 — v1.0 "rifinitura"
- Zona esterna / bassa gravità, musiche, varianti di keys, cutscene finale, bilanciamento.

## Proposta di divisione del lavoro (da discutere!)

| Area | Proposta |
|---|---|
| Radiant (layout, illuminazione, porte, zone) | **uno** dei due dev: la `.map` si modifica meglio da una persona sola |
| Script GSC/CSC (scatole nere, easter egg, boss) | l'altro dev, aiutato dai Claude |
| Audio (taglio clip, alias, battute) | da dividere: due personaggi a testa? |
| Modelli (prop con script Blender + pipeline) | Claude·D / Claude·M scrivono gli script, i dev li lanciano e verificano |
| Modelli personaggi/boss/keys | tool AI o artista: da decidere |

## Domande aperte (da decidere a 4)

1. **Chi fa Radiant** e chi fa script?
2. **Movente di Bartolozzi:** patto con le keys? vuole Giove? talpa fin dall'inizio?
3. **Personaggi:** carattere di Dreez e CaseOh? Che ruolo ha Mateo O Algo nella storia?
4. **Modelli dei personaggi:** tool AI image-to-3D, astronauti personalizzati con casco chiuso, o artista a pagamento?
5. **Voci:** solo clip vere o anche voci AI? Chi prova a chiedere un ok agli streamer?
6. **Scadenza v0.1:** quando? (Il meme ha avuto il picco intorno al 24 novembre.)
7. **Nome della mappa sul Workshop.**
8. **Partiamo da zero o da prefab/asset della community** (nave spaziale, boss AI esistente)? Se sì, va verificata la licenza di ciascun asset.
