---
# qou-tsd2
$schema: bean/1.0.0
title: 'Tarski sign certificates: dyadic 2^k-scaled restatement over a strictly ordered comm ring, plus generator change'
status: todo
type: task
priority: low
tags:
    - lean
    - 7c
    - base-ring
created_at: 2026-12-04T22:10:00Z
updated_at: 2026-12-15T13:00:00Z
parent: qou-s028
---

Route (a) for `QOU/Core/TarskiSignKashaevGen2.lean` (173 field-class markers), chosen as a follow-up by the S-BR hub on 2026-12-04; route (b), a field-bound exception, is in PR #11549.

Every generated sign theorem in TarskiSignKashaevGen and Gen2 is an inequality on dyadic windows (3/2, 7/4, 15/8, 29/16, ...), proved with `bernstein_pos`, `lt_of_excluded`, `lt_of_excluded'`, `taylorUp_pos` and `taylorDown_pos` from `QOU/Core/TarskiSign.lean` and `TarskiSignKashaev.lean`, both over `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (baseline).

Plan:
1. Restate the Bernstein and Taylor lemmas over a strictly ordered comm ring, with windows scaled by 2^k (state `p < 2^k c` instead of `p/2^k < c`), so no division is needed.
2. Change `computations/knots/tarski_sign_certificates.py` (`lean_q`, `lean_qK`, `exclusion_block`, `sign_theorem`, the window/floor/chain emitters) to emit the scaled form.
3. Regenerate Gen and Gen2, check that the value theorems still match, and shrink the baseline row for Gen and the exception for Gen2.

Pure algebra; no measured value enters.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math. Verdict: open; math (derivation, Lean or physics model), on a theme card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.
