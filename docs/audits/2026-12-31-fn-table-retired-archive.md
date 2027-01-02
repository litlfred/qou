# Phase 3 F/N Table Strangler Retirement: Archival Annex Retired to `fsh-guts`

Date: `2026-12-31`
Owner directive: *"once moved, then reduce the links/references to F/N tables. once removed then retire them completely."*

## 1. Three-Phase Strangler Retirement Summary

| Phase | PR(s) | Scope | Result |
|---|---|---|---|
| **Phase 1** | `#22201` (merged) | Shrink Vol 1 `intro-named-choices.md` to active choices (`12` counted + `7` identifications/conventions) & 5 Irreducible Open Roots; relocate 47 retired `N`-rows, `F1–F49`, derived & cited tables into Vol 5 Annex C (`appendix-named-choices-archive`). | Vol 1 intro compressed from `20,465` words (`158.7 KB`) to `1,671` words (`14.5 KB`); zero broken anchors. |
| **Phase 2A** | `#22209` (merged) | Drain all retired `N`-anchor links and bare `F`-row labels across Vols 0, 1, 2 (`meqou-foundations`, `meqou-geometry-and-mass`, `meqou-standard-model`). | `52 -> 0` retired `N`-anchor references and `33 -> 0` bare `F`-row labels replaced by direct links to proving theorems, axioms, and conjectures. |
| **Phase 2B** | `#22210` (merged) | Drain all retired `N`-anchor links and bare `F`-row labels across Vol 3 (`meqou-empirics`) & Vol 5 (`meqou-annexes`). | `37 -> 0` retired `N`-anchor references and `26 -> 0` bare `F`-row labels drained (combined Phase 2 total: **`89 -> 0`** retired `N`-anchor refs and **`59 -> 0`** bare `F`-row refs). |
| **Phase 3** | This PR | Retire `folio/meqou-annexes/appendix-standard-model/appendix-named-choices-archive.{md,ts,jsonld}` completely from the reader-facing monograph into `cat/cat-harness/fsh-guts`, unregister it from `appendix-standard-model.ts`, and remove the final pointers in `intro-named-choices.md`. | `0` remaining references to `appendix-named-choices-archive` across `folio/`, `scripts/`, and `test/`; `0` broken `#named-choice-n*` links across all 5 volumes; `named-choices-ratchet` preserved at `12` counted / `19` active IDs. |

## 2. Retired Files Recycled to `cat/cat-harness/fsh-guts`

All three files were archived byte-identical via `scripts/retire-to-fsh-guts.sh` (`cat/cat-harness/fsh-guts` commit `23e89e9f1b2`):

- `folio/meqou-annexes/appendix-standard-model/appendix-named-choices-archive.md` → `fsh-guts/retired-blocks/appendix-named-choices-archive/appendix-named-choices-archive.md`
- `folio/meqou-annexes/appendix-standard-model/appendix-named-choices-archive.ts` → `fsh-guts/retired-blocks/appendix-named-choices-archive/appendix-named-choices-archive.ts`
- `folio/meqou-annexes/appendix-standard-model/appendix-named-choices-archive.jsonld` → `fsh-guts/retired-blocks/appendix-named-choices-archive/appendix-named-choices-archive.jsonld`

## 3. Monograph Edits in Phase 3

1. **`folio/meqou-annexes/appendix-standard-model/appendix-standard-model.ts`**: unregistered `"appendix-named-choices-archive"` from the closing section block list.
2. **`folio/meqou-foundations/introduction/intro-named-choices.md`**:
   - Removed the 3 remaining links to `#meqou-annexes:rem:appendix-named-choices-archive` (opening paragraph, Root 1 table cell, and closing sentence).
   - Preserved verbatim the `"There are **12** active choices"` headline, all `12` active `:defterm[Nxx]{#named-choice-nxx}` entries, all `7` physical-identification and convention entries (`19` active IDs total), and the Five Irreducible Open Roots table.

## 4. Verification Checklist

- `python3 scripts/named-choices-ratchet.py --check`: `12` counted, `19` active IDs (baseline `19` unchanged).
- `python3 scripts/fsh-guts-deletion-guard.py --base origin/main`: `EXIT 0` (all 3 retired blobs verified in `cat/cat-harness/fsh-guts`).
- `python3 scripts/check-ts-string-escapes.py --base origin/main`: `PASS`.
- `python3 scripts/kg-dangling-edges.py`: `0` dangling edges.
- `python3 scripts/check-citation-keys.py --strict`: `0` unresolved keys in touched files.
- `python3 scripts/literature-first-check.py --base origin/main`: `EXIT 0`.
- `folio/pipeline/voice-leak-audit.ts` (`scanText`): `0` hits on `intro-named-choices.md`.
- 5-volume `#named-choice-n*` anchor audit: `19` unique active definitions, `0` retired anchor refs in reader prose, `0` broken links, `0` references to `appendix-named-choices-archive` across `folio/`, `scripts/`, `test/`.

## Literature

- Martin Fowler, *StranglerFigApplication* (2004), https://martinfowler.com/bliki/StranglerFigApplication.html — incremental three-phase migration pattern (relocate, drain callers, retire legacy register) applied here to the archival `F`/`N` tables.
- Thomas C. Hales et al., *A Formal Proof of the Kepler Conjecture*, Forum of Mathematics, Pi **5** (2017), e2 — cited directly by `intro-named-choices.md` (`\cite{hales2017}`) for close-packing density.
- John Milnor, *Morse Theory*, Annals of Mathematics Studies **51**, Princeton University Press (1963) — expository standard for concise, self-contained monograph presentation without internal drafting tables.
