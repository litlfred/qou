# NIST constants for K2, Rb2, Cs2 and nine unseen molecules; alkali-offset test (issue 13793; beans qou-f6am, qou-80vo, qou-4180)

Scope (a), Conditional, nothing wired. Not preregistered: the r_e values were read before this note was written, so the alkali test below is a check of a pattern named in `2026-12-13-alkali-offset-diagnostic.md`, not a blind test.

## Data
`nist-constants/nist-constants-2026-12-19.json`: ground-state r_e (A) from the NIST WebBook "Constants of diatomic molecules" (Huber and Herzberg), fetched 2026-12-19. Found for K2, Cs2, P2, BF, KBr, Se2, Te2, B2, Si2. **Rb2 has no r_e or B_e on the sheet** (omega_e only). **ClF and IBr have no constants table at NIST**. Cs2 r_e = 4.47 is footnoted as uncertain, and its state label is printed 2-sigma-g, as on the sheet.

## Alkali offset (needed (pbar-1) minus mean-period pbar-1; rule base 1.4933, r 1.7352)
| molecule | r_e (A) | needed (pbar-1) | mean period | excess |
|---|---|---|---|---|
| Li2 | (library) | 4.13 | 1 | 3.13 |
| Na2 | (library) | 5.03 | 2 | 3.03 |
| K2 | 3.9051 | 6.84 | 3 | 3.84 |
| Cs2 | 4.47 | 8.08 | 5 | 3.08 |

Result: the offset-3 reading predicted K2 near 3.6 A; NIST gives 3.905 A, so that prediction misses by about 8 %. Li2, Na2 and Cs2 agree on an offset of 3.08 to 0.05; K2 is the outlier at +0.8. Rb2 cannot be tested. So: a constant offset holds for three of four with the Cs2 point uncertain, K2 breaks it, and no corpus reason for an offset of 3 is claimed. Still a pattern, not a result.

## What this unblocks
- qou-80vo and qou-4180: the nine molecules now have r_e for scoring. Nothing is scored here, because the rule's per-molecule inputs (bond order and period) come from the catalogue thread's map; the new data are handed to it.
- Still missing: Rb2 r_e, and any NIST table for ClF and IBr (another source would be needed).
