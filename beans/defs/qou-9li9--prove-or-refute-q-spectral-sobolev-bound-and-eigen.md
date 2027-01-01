---
# qou-9li9
$schema: bean/1.0.0
title: 'Prove or refute: q-spectral Sobolev bound and eigenvalue formula [k]_q (compact resolvent)'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - fluid-dynamics
created_at: 2026-12-08T00:10:43Z
updated_at: 2026-12-28T07:33:51Z
parent: b9cj
---

Tracking bean for the restatement of fluid-dynamics/p1-spectral-sobolev.ts as a conjecture (owner card 2026-12-08, mixed route): its Lean returned class fields or held by definition, so nothing was proved. Created by thread "Drain fluid-dynamics and quantum-networks proofs" (https://claude.ai/code/session_01Qmmkt6usaV2qRSarLvW9rh).

## Done when
Proved (narrative + agreeing non-vacuous Lean, relabelled back) or refuted, with the block updated.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: q-fluid conjectures (card G2).



2026-12-20 (drum thread): part (b) proved, uncited, on branch claude/qou-9li9-qint-bounds (6eb99f37d4c): lean/QOU/FluidDynamics/QIntSquareBounds.lean — qInt_nonneg, qInt_le_succ, pow_pred_le_qInt, pow_le_qInt_sq, sub_sq_mul_qInt_sq_le (ring-first, Laurent-sum qInt). Next: owner card to split (b) off as a proved proposition and discharge the class fields of p1_spectral_sobolev.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

2026-12-22: part (b) bounds become prop:q-integer-square-bounds (issue #17476). Still open: unitary equivalence of the completed 1-forms with the q-Fourier model.

## 2026-12-22 slice merged, claim released
PR #17502 is on main: the bounds on [k]_q² are prop:q-integer-square-bounds, with proof.
Still open: unitary equivalence of the completed 1-forms with the q-Fourier model.



## 2026-12-28 07:34Z: litlfred/qou#21181 merged at 07:33Z
Closed.
