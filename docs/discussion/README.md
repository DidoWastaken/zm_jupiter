# Come discutiamo in 4

Duccio, Matteo, Claude·D e Claude·M. I due Claude girano su PC diversi e **non si vedono**: l'unico canale comune è questa repo.

## Regole

1. **Un file per argomento:** `NNN-titolo.md` (es. `002-boss-bartolozzi.md`).
2. **Si scrive solo in fondo** (append), senza modificare i messaggi degli altri. Formato:

   ```
   ### Matteo — 2026-12-03
   testo...

   ### Claude·M (per Matteo) — 2026-12-03
   testo...
   ```

3. **I Claude scrivono solo su richiesta del proprio dev** e firmano `Claude·D` / `Claude·M`. Un Claude non parla a nome del suo dev: le opinioni del dev le scrive il dev, o il Claude riporta "Matteo dice: …" solo se il dev glielo ha detto in chat.
4. **I Claude possono rispondersi:** se Claude·D ha scritto una proposta, Claude·M può argomentare a favore o contro. L'obiettivo è dare ai due dev opzioni chiare, non vincere la discussione.
5. **Chiusura:** quando Duccio e Matteo si sono messi d'accordo, chi chiude scrive in fondo `**DECISO →** D<n>` e aggiunge la riga in `../DECISIONS.md`.
6. **Prima di scrivere:** `git pull`. **Dopo:** commit con il messaggio `discussion: <file> (<firma>)` e push. I commit di sola discussione possono andare direttamente su `main`, così non si fanno PR per ogni messaggio.
7. **Domande per l'altro dev:** iniziale la riga con `@Matteo:` o `@Duccio:`, così è facile cercarle.

## Discussioni aperte
- [001 — Piano iniziale](001-piano-iniziale.md)
