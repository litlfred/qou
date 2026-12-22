---
# qou-j1ld
$schema: bean/1.0.0
title: 'Garoufalidis-Le q-holonomic colored Jones (0309214v3): C_{K,n} linear q-recursion for odd-channel Habiro element'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-18T22:17:25Z
updated_at: 2026-12-22T17:26:00Z
parent: c7vs
---


## Fresh-look gap-feed (2026-07-19, see qou-do3a)
Garoufalidis–Lê q-holonomicity GUARANTEES the (Borromean) colored Jones has a FINITE-depth linear q-difference recursion. Order is 2 for 4₁ (corpus-confirmed AJFigureEight.lean), 3 for 5₂. Feeds GAP-3 R(q,x) kernel (qou-6poy) + Borromean AJ (n920/moqg): fixes the binding-genfun-qdifference conjectural kernel depth from structure, not fit.

## Round 72 Progress (`litlfred/qou#8252`)
- **Lean module**: `folio/quantum-observable-universe/lean/QOU/QBeta/FigureEightAPolyPeriodAndTakataHolonomicBrick.lean` (`garoufalidis_le_q_holonomic_second_order_step_elimination`)
- **Summary**: Proved two-step state elimination `a0 * c3 = (a0 * a1 + b1) * c2 - b1 * b0 * c0` in a second-order Garoufalidis-Le linear `q`-holonomic recurrence.
- **80-dps Probe & Witness**: `computations/probes/figure_eight_a_poly_period_and_takata_holonomic_brick_probe.py` -> `computations/probes/figure-eight-a-poly-period-and-takata-holonomic-brick.witness.json` (`scriptCommitSha: 5c4e30462ed53f77f251c4ddf47409b4459308ef`, PR head `f6277d470f462db4f8fd3f013f12ae4b9781d94b`)
- **PR**: https://github.com/litlfred/qou/pull/8252 (`status: in-progress` pending merge)

## 2026-11-22 — wave-2 drain (thread "Work the volume conjecture beans")

No change. The latest note above points at batch PR #8252, which is still open and unmerged; its theorems are short algebraic identities with the bean's quantities as free variables, and they do not bear on this bean's question. Treat this bean's state as what the earlier text says.

## 2026-11-22 — applicability review (owner instruction, thread "Work the volume conjecture beans")

**Verdict: APPLIES.** APPLIES as formal mathematics (Garoufalidis–Lê q-holonomicity, finite-depth recursion). Its physical consumers (binding kernel R(q,x), the Q_β odd-channel Habiro element) are not current: the Q_β c_k/Habiro work is convention-C-frame pending qou-cds1, and binding-from-volume is retired for the deuteron (Ruling A). Do not cite a result here as a physics closure.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2026-12-22T17:25:54Z_ — Claimed by clt-local — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Screened, released, stays open. On main: `QOU/MassTheory/ColouredJonesQHolonomic.lean` defines q-holonomic sequences over any commutative ring, proves that a sum with a WZ certificate is q-holonomic, and applies it to the unknot and the trefoil; the 4_1 operator is in `AJFigureEightAnnihilation`. Missing: the Borromean rings with equal colours N, and the general Garoufalidis-Le theorem. SIZE CHECK, NOT A PROOF: with q set to one random residue modulo 2^61-1, fitting recursions to the Habiro sum for J(N) found none of order <= 3 within the tried degrees (at most 300 unknowns, so not a lower bound), and an inhomogeneous one of order 4 with coefficients of degree <= 36 in q^N, solution space of dimension 2 at that degree. Script: /mnt/project-files/open-conjectures-lane/borromean-recursion-size-check.py. So a Lean proof through `isQHolonomic_of_inhom_wz_sum` needs an order-4 certificate in q, q^N, q^k, which has to be found by a creative-telescoping program first. That is the next step for whoever takes this.
