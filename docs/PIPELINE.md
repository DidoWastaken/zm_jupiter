# Pipeline a 2 dev

Come lavoriamo in due (più i due Claude) senza pestarci i piedi.

| Dev | GitHub | Track |
|---|---|---|
| Duccio | `DidoWastaken` | **A — Gameplay e sistemi (GSC)** |
| Matteo | `TintiMatteo` | **B — Audio, personaggi e pipeline asset** |

I compiti di ciascuno sono in [TASKS.md](TASKS.md) e nelle **Issues** di GitHub.

---

## 1. Il ciclo di un compito

```
Issue  →  branch  →  lavoro + commit  →  push  →  Pull Request  →  review dell'altro  →  merge su main
```

1. **Prendi una issue** della tua track: mettiti come assegnatario e spostala nella milestone giusta.
2. **Crea un branch** da `main` aggiornato:
   - `duccio/A2-scatole-nere`
   - `matteo/B1-pipeline-audio`
   Formato: `<nome>/<id-task>-<descrizione-breve>`.
3. **Commit piccoli e frequenti.** Formato del messaggio: `<tipo>(<area>): <cosa>`
   - tipi: `feat` (nuova funzione), `fix` (correzione), `asset` (file audio/modelli/texture), `map` (modifiche alla `.map`), `docs`, `tools`
   - esempio: `feat(gsc): trigger scatole nere con hint`, `asset(audio): battute down di Speed`
4. **Apri la PR presto**, anche in bozza (Draft). Nella descrizione: `Closes #<numero issue>` e come provarla.
5. **Review:** la fa **l'altro dev**, eventualmente con l'aiuto del suo Claude ("fai una review di questa PR"). Chi fa la review **compila e avvia la mappa** almeno una volta.
6. **Merge:** "Squash and merge" su `main`. Poi si cancella il branch.

> Su GitKraken: Pull/Push dalla toolbar, il branch si crea con il tasto destro su `main` → *Create branch here*, le PR si aprono dal pannello **Pull Requests** a sinistra.

## 2. Regole d'oro

- **`main` deve sempre compilare.** Se rompi `main`, la priorità è sistemarlo.
- **`git pull` prima di iniziare**, ogni volta.
- **La `.map` si blocca prima di modificarla** (§3).
- **Mai committare output compilati** (`usermaps/*/zone/`, `.ff`, `.xpak`): ci pensa `.gitignore`, e il check automatico blocca la PR se scappano.
- **Asset pesanti → Git LFS** in automatico (vedi `.gitattributes`). Controllate ogni tanto lo spazio LFS usato su GitHub (Settings → Billing): il piano gratuito ha un limite. Niente WAV da 10 minuti non tagliati: tagliate prima di committare.
- **Una PR = una cosa.** Le PR enormi non si riescono a revisionare.

## 3. File che non si possono fondere: il lock

`zm_jupiter.map`, i file `.blend` e altri binari **non si possono unire** se li modificate in due. Si usano i **lock di Git LFS**:

```powershell
git lfs lock map_source/zm/zm_jupiter.map     # lo prendo io
git lfs locks                                  # chi ha bloccato cosa
git lfs unlock map_source/zm/zm_jupiter.map   # lo libero (dopo il push!)
```

I file bloccabili (`.map`, `.blend`, `.psd`) sono segnati `lockable` in `.gitattributes`: senza lock, Git li tiene in sola lettura per ricordarvi di prenderlo.
**Regola:** tieni il lock il meno possibile e liberalo appena fai il push.

## 4. Ritmo di lavoro

- **Due sync a settimana** (anche 15 minuti in chiamata): cosa ho fatto, cosa faccio, cosa mi blocca. Le decisioni prese finiscono in `docs/DECISIONS.md`.
- **Discussioni lunghe** (design, scelte tecniche) in `docs/discussion/`, così anche i Claude le leggono. Le cose veloci nei commenti delle issue/PR.
- **Playtest insieme** a fine di ogni milestone, in co-op.

## 5. Milestone e release

| Milestone | Contenuto | Uscita |
|---|---|---|
| **Fase 0 — Setup** | ambiente pronto su entrambi i PC, mappa template che compila dalla repo | — |
| **v0.1 — Giocabile** | nave piccola, keys, armi/perk, 4 personaggi con battute base, 3-4 scatole nere | Workshop (prima uscita) |
| **v0.5 — Storia** | easter egg completo, boss Bartolozzi, modelli definitivi | aggiornamento Workshop |
| **v1.0 — Rifinitura** | zona esterna, varianti keys, cutscene finale, bilanciamento | aggiornamento Workshop |

**Rilascio:**
1. Tutte le issue della milestone chiuse (o spostate alla successiva).
2. Playtest co-op completo (checklist in `docs/RELEASE.md`, da scrivere prima della v0.1).
3. Tag su `main`: `git tag v0.1.0 && git push --tags` + GitHub Release con le note.
4. Compilazione finale e pubblicazione sul Workshop dal Launcher. **L'oggetto Workshop sta su un solo account Steam** (da decidere quale): l'altro dev va aggiunto come co-autore.

## 6. Usare i Claude nella pipeline

- Ogni dev lavora con il suo Claude **sul proprio branch**. Il Claude legge `CLAUDE.md` e le issue.
- Chiedetegli: implementazione di una issue, review di una PR dell'altro, script di supporto, spiegazioni sui Mod Tools.
- I Claude **non fanno merge su `main`** e non chiudono issue dell'altra track.
- Un Claude che scopre un problema nella track dell'altro apre una issue (o lo scrive in `docs/discussion/`), non lo sistema da solo.

## 7. Check automatici (GitHub Actions)

`.github/workflows/checks.yml` gira a ogni PR e controlla:
- che non ci siano output compilati committati;
- che gli asset pesanti siano davvero passati da LFS (e non finiti nella repo normale).

La compilazione vera della mappa **non** può girare su GitHub (servono gioco e Mod Tools): la fa chi revisiona, in locale.
