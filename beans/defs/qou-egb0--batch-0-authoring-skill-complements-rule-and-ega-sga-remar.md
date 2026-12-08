---
$schema: bean/1.0.0
id: qou-egb0
title: "Batch 0: authoring-skill Complements rule + ega-sga-remarks-audit.ts"
status: todo
type: task
priority: high
parent: qou-eg00
created_at: 2026-12-08T20:30:00Z
updated_at: 2026-12-08T21:05:39Z
---

Batch 0 under `qou-eg00`: codify the EGA/SGA end-of-chapter `Complements` (`sec:<chapter>-complements`) rule in the Folio authoring skill and ship `ega-sga-remarks-audit.ts` enumerating the `678` sink remarks across pure-math chapters/sections (`0` physics chapters touched).

Owner bilingual Cyrillic + accented-French section header rule (2026-12-08):
- **`Задачи: <locale translation>`** (`en`: `Задачи: Worked Problems` for the `71` pure-math sink `ex:*` blocks, with `T2A,T1` `pdflatex` Cyrillic compilation verified in `qou-egb0`);
- followed by **`Notes et remarques: <locale translation>`** / **`Compléments sur <sujet>: <locale translation>`** for the `678` pure-math sink `rem:*` blocks (enumerate both the `71` pure-math sink `ex:*` blocks and `678` pure-math sink `rem:*` blocks in `ega-sga-remarks-audit.ts`, `0` physics chapters touched).
