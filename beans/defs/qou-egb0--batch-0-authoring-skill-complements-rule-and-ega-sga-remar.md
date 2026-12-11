---
# qou-egb0
$schema: bean/1.0.0
title: 'Batch 0: authoring-skill Complements rule + ega-sga-remarks-audit.ts'
status: completed
type: task
priority: high
created_at: 2026-12-08T20:30:00Z
updated_at: 2026-12-08T21:32:59Z
parent: qou-eg00
---

Batch 0 under `qou-eg00`: codify the EGA/SGA end-of-chapter `Complements` (`sec:<chapter>-complements`) rule in the Folio authoring skill and ship `ega-sga-remarks-audit.ts` enumerating the `678` sink remarks across pure-math chapters/sections (`0` physics chapters touched).

Owner bilingual Cyrillic + accented-French section header rule (2026-12-08):
- **`Задачи: <locale translation>`** (`en`: `Задачи: Worked Problems` for the `71` pure-math sink `ex:*` blocks, with `T2A,T1` `pdflatex` Cyrillic compilation verified in `qou-egb0`);
- followed by **`Notes et remarques: <locale translation>`** / **`Compléments sur <sujet>: <locale translation>`** for the `678` pure-math sink `rem:*` blocks (enumerate both the `71` pure-math sink `ex:*` blocks and `678` pure-math sink `rem:*` blocks in `ega-sga-remarks-audit.ts`, `0` physics chapters touched).

- 2026-12-08T21:32Z (merge-steward): Completed (Batch 0 Franco-Russian pure-math architecture: T2A,T1 Cyrillic Zadachi + accented-French Notes et remarques/Complements LaTeX support, 6-locale authoring/audit rules, and folio/pipeline/ega-sga-remarks-audit.ts + baseline + 8/8 unit tests) and landed on origin/main via PR #13264 (ebc4849ea04bfa16a81aa69189e89fb4d66a6a10 -> 26f3d62f13591f0b652263aecd56f46c2400dbf0).
