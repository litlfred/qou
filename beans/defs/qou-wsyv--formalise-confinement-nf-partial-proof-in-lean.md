---
# qou-wsyv
$schema: bean/1.0.0
title: Formalise confinement-nf-partial-proof in Lean
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - result-completeness
created_at: 2026-12-14T14:25:24Z
updated_at: 2026-12-14T16:55:04Z
parent: qou-pcit
---

prop confinement-nf-partial-proof cites LP strong duality (schrijver1986theory Cor. 7.1g) and Goldman-Tucker strict complementarity (Ch. 7) via provedIn. Formalise: specialise QOU.Optimization.lp_strong_duality_uncond to the block's program (T1), and prove Goldman-Tucker (T3), ring-first, no sorry. T2 is already proved (theorem_2_shift_decomposition_of_lpDuality).


2026-12-14: claimed by thread 'Add more sibling to proof drain' on branch claude/formalize-cited-1214 (owner: "Do the formalizations").


2026-12-14: proved in Lean on branch claude/formalize-cited-1214 (pending review/merge).
