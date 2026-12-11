---
# qou-eg00
$schema: bean/1.0.0
title: EGA/SGA End-of-Chapter Complements (sec:<chapter>-complements) Rollout Across Pure-Math Chapters/Sections — 678 sink remarks, 0 physics chapters touched
status: completed
type: milestone
priority: normal
created_at: 2026-12-08T20:30:00Z
updated_at: 2026-12-09T07:24:10Z
---

Parent milestone for EGA/SGA End-of-Chapter `Complements` (`sec:<chapter>-complements`) rollout across pure-math chapters and pure-math sections (`678` sink remarks relocated to end-of-chapter `Complements`, `0` physics chapters touched):
- `qou-egb0`: Batch 0 — authoring-skill `Complements` rule + `ega-sga-remarks-audit.ts`;
- `qou-egb1`: Batch 1 — Chapters 1–7 (sequenced after `ws2`+`ws3` and `qou-egb0`);
- `qou-egb2`: Batch 2 — Chapter 8 [§§8.1–8.6] & Chapters 10–11 (sequenced after `ws2`+`ws3` and `qou-egb0`);
- `qou-egb3`: Batch 3 — Chapter 12 [§§12.1–12.47] (sequenced after `ws2`+`ws3` and `qou-egb0`);
- `qou-egb4`: Batch 4 — Chapter 21 [math sections] & Appendix D (sequenced after `ws2`+`ws3` and `qou-egb0`).

Owner bilingual Cyrillic + accented-French section header rule (2026-12-08):
- **`Задачи: <locale translation>`** (`en`: `Задачи: Worked Problems` for the `71` pure-math sink `ex:*` blocks, with `T2A,T1` `pdflatex` Cyrillic compilation verified in `qou-egb0`);
- followed by **`Notes et remarques: <locale translation>`** / **`Compléments sur <sujet>: <locale translation>`** for the `678` pure-math sink `rem:*` blocks.

- 2026-12-09T07:24Z (merge-steward): Completed 100% of the pure-math EGA/SGA `Задачи` (`64 -> 0`) and `Compléments` (`645+ -> 0`) monograph drain across `#13264` (`qou-egb0`), `#13267` (`qou-egb1`), `#13274` (`qou-egb2`), and `#13283` (`qou-egb3`, `qou-egb4`), with `ega-sga-remarks-audit.ts --strict` exiting `0` (`hardViolations=0`) and landed on `origin/main` via PR #13283 (`d076dee9f97b097aabad84d3b22c9bfdc1526c4c` -> `7f7b1363081dff71abbe6411274cb7d8d89c9ac1`).
