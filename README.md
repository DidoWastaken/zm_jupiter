# zm_jupiter — "2011 Jupiter Incident" (BO3 Custom Zombies)

Mappa custom Zombies per **Call of Duty: Black Ops III** a tema meme "2011 Jupiter Incident".
Team: **Dev Duccio** e **Dev Matteo** (con i rispettivi Claude).

## Inizia da qui
1. `CLAUDE.md` — contesto completo del progetto (anche per gli umani).
2. `docs/PIPELINE.md` — come lavoriamo in 2 (branch, PR, lock, release).
3. `docs/TASKS.md` — chi fa cosa (anche nelle Issues).
4. `docs/TECH.md` — setup dei Mod Tools e pipeline tecnica.
5. `docs/PLAN.md` e `docs/discussion/` — piano, domande aperte, discussione a 4.
6. `docs/CREATIVE.md` — dritte per il design della mappa.

## Setup rapido
```powershell
git lfs install
git clone https://github.com/DidoWastaken/zm_jupiter.git
cd zm_jupiter
powershell -ExecutionPolicy Bypass -File tools\link-bo3.ps1 -Bo3Path "C:\Program Files (x86)\Steam\steamapps\common\Call of Duty Black Ops III"
```
(Servono i BO3 Mod Tools installati da Steam. Vedi `docs/TECH.md`.)

## Crediti
Meme "2011 Jupiter Incident": primo video noto di @twxx5. Voci e personaggi: IShowSpeed, Dreez, CaseOh, Mateo O Algo, Joe Bartolozzi.
