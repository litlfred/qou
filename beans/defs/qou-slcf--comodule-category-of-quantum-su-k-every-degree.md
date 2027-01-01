---
# qou-slcf
$schema: bean/1.0.0
title: 'Comodules of O_q(SL_k) as a model of the strand of degree k: volume form, crossing'
status: in-progress
type: task
priority: normal
tags:
    - axioms
    - coordinate-free
created_at: 2027-01-01T14:25:00Z
updated_at: 2027-01-01T14:25:00Z
parent: qou-sdgk
---

**Asked by** swarm manager #2 (qou-sw31), 2027-01-01T14:15:34Z: a search and a short plan, no build yet. Follows draft PR #22458 (frozen at `3bfa333eaf`), which proves N0, N1, N2, W2 and W3 for a strand from two hypotheses: the crossing on the fibre, and the quantum volume form.

**Pause lifted for the crossing form.** Owner card, 2027-01-01 about 14:25Z, relayed by swarm manager #2 (message queued 14:23:25Z): option "A Steps 1 and 2 (Recommended)", "Lifts the pause on the crossing rule only. Lean work, no page text." The other paused items of qou-vwl3 stay paused. Order: step 1, then step 2, each in its own draft PR; the condition on `[k-1]!` goes into Lean with step 1.

## What the search found

| Piece | State |
|---|---|
| `O_q(M_n)`, `O_q(SL_n)` as Hopf algebras, quantum determinant, every n, commutative ring, unit q | in main: `CompactQuantumMetrics/OqMat*.lean`, `OqSL.lean` |
| Invariant top exterior power, every n | in main: `OqSL.slCoaction_top` (left coaction) |
| Comodules of a bialgebra: monoidal, linear, monoidal forgetful functor, duals; braided from a crossing form; balanced from a twist | in main: `MathlibExt/DualQuasiBialgebra/` |
| Crossing form and balanced braided category | in main for n = 2 only: `OqSU2RForm.lean`, `OqSU2Comodules.lean` |
| Crossing form for n >= 3 | not found in main or the titles of open PRs; open item 2 of qou-vwl3, now step 2 here |
| Mathlib | coalgebras, bialgebras, Hopf algebras; no comodule category, no coquasitriangular structure found |

So general k costs no more than k = 3 for everything except possibly the crossing form.

## Plan

1. **Strand and volume form, every k, no crossing form.** `Y` = the standard comodule of `O_q(SL_k)`; coform and top projection = the q-antisymmetric tensors as comodule maps; feed `noetherAxioms_of_quantumForm`. Discharges the volume form hypothesis. Needs no k-th root of q.
2. **Crossing form, every k.** Needs a unit r with r^k q = 1, so that the determinant crosses everything trivially (k = 2: r = 1/s, q = s^2). Then the comodules are braided and the crossing on the fibre is the one of PR #22458. Discharges the crossing hypothesis.
3. **Then** N1, W2, W3 and "no self-pairing" follow from PR #22458. Time and Frame afterwards.

## A condition on q found while planning (by hand and exact computation, not in Lean)

If coform and top projection both have the q-antisymmetric values, the snake identity reads `(-q)^(k-1) [k-1]! e f = 1` up to sign, where `[k-1]!` is the product of `1 + q^2 + ... + q^(2(m-1))` for m = 1, ..., k-1. So a volume form of this shape exists exactly if `[k-1]!` is a unit: no condition for k = 2, `1 + q^2` a unit for k = 3. Checked with exact polynomials for k = 2, ..., 6. N0 and N2 hold for every unit q only once such a volume form is given.
