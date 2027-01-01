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
updated_at: 2027-01-01T19:25:00Z
parent: qou-sdgk
---

**Asked by** swarm manager #2 (qou-sw31), 2027-01-01T14:15:34Z: a search and a short plan, no build yet. Follows draft PR #22458 (frozen at `3bfa333eaf`), which proves N0, N1, N2, W2 and W3 for a strand from two hypotheses: the crossing on the fibre, and the quantum volume form.

**Pause lifted for the crossing form.** Owner card, 2027-01-01 about 14:25Z, relayed by swarm manager #2 (message queued 14:23:25Z): option "A Steps 1 and 2 (Recommended)", "Lifts the pause on the crossing rule only. Lean work, no page text." The other paused items of qou-vwl3 stay paused. Order: step 1, then step 2, each in its own draft PR.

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

1. **Strand and volume form, every k, no crossing form.** `Y` = the standard comodule of `O_q(SL_k)`; coform and top projection = the q-antisymmetric tensors as comodule maps; feed `noetherAxioms_of_quantumForm`. Discharges the volume form hypothesis. Needs no k-th root of q. **Done**, draft PR #22481 (head `411535941f`, stacked on #22458): `strand_noetherAxioms`, N0 and N2 for every k >= 3 and every unit q. "No self-pairing" is proved there too, by the torus, without a crossing.
2. **Crossing form, every k.** Needs a unit r with r^k q = 1, so that the determinant crosses everything trivially (k = 2: r = 1/s, q = s^2). Then the comodules are braided and the crossing on the fibre is the one of PR #22458. Discharges the crossing hypothesis. **Done**, draft PR #22484 (head `e938d938c0`, stacked on #22481): `slQuasitriangular`, every k, every commutative ring, units q and r with r^k q = 1.
3. **Then** N1, W3 and the crossing clause of W2. **Done**, same PR: `strand_hiddenFree_iff`, `strand_chirality`, `strandForm_crossing`.
4. **The full turn, and the rest of W2.** Owner card, 2027-01-01, relayed by swarm manager #2 (message queued 15:23:02Z), verbatim: "A Go on (Recommended)", on "Strands of every degree k: the crossing is proved in Lean for every k. Go on to the full turn of a ribbon (the twist) for every k?" **Done**, draft PR #22489 (head `d87c310dfa`, stacked on #22484): `slBalancing`, a balancing for every k; `strand_twist`, a full turn is the number `r q^k`; `strandForm_antisymmetric_iff`, W2 holds for k >= 2 exactly if k = 2 or `1 + r q^-1` is no zero divisor.
5. **Time and Frame.** Owner card, 2027-01-01, relayed by swarm manager #2 (message queued 15:40:07Z), verbatim: "A Both (Recommended)", on "Strands of every degree k: go on to the last two parts, the time and the frame, so a quantum universe with such a strand is proved to exist for each k?" **Done**, Lean only, every k, every commutative ring, units q and r with r^k q = 1 and no other condition:
   - Time: draft PR #22495 (head `4bf1d9561f`, stacked on #22489): `sl_time_moves`, `sl_dualsKeepTime`.
   - Frame: draft PR #22497 (head `09ca793fca`, stacked on #22495): `slUniverse : StrandUniverse`, and for a general Hopf algebra with a dual quasitriangular form whose coefficients span, `HopfTransmutation.frame_universal`. No coend, completion or integral was needed.
6. **Open, small:** the k = 2 files (`OqSU2Transmutation` to `OqSU2UniversalFrame`, `OqSU2Comodules`) hold the same argument as the new general files in `MathlibExt/DualQuasiBialgebra/`; they could be derived from them.
7. **W0 and W1** (hold lifted by the owner, see qou-vwl3). W0 **done** for every k, draft PR #22500 (head `c68cab4ea9`, stacked on #22497): `RibbonHopf.rigid`. W1 **done** over a field in draft PR #22528: `slRibbon_observability`, every k >= 1, with the integral of #22509.
   - **Exterior powers, every k: done**, draft PR #22506 (head `8ad5c5ede8`, stacked on #22500): `strandExterior`, rank k choose j, and `strand_hasTrivialDet`, if 1 + q^2 is a unit. N0 and N2 now hold for every k >= 2.
   - **Elementary strand, independent strands: done**, draft PR #22519 (head `a0f471a18b`, stacked on #22506): `strand_elementary`, `separated_factors`.
   - The product of strands and lines is draft PR #22525; its state is in qou-vwl3.
   - #22519 and #22525 to #22548 are contained in one request, #22551 (base main); see qou-vwl3.
8. **Before merge:** independent Lean check by the manager, and a full QOU build of the stack; neither was run here.

## The factorial `[k-1]!` is not a condition on the strand (corrected 2027-01-01)

An earlier version of this bean said that a quantum volume form exists only if `[k-1]!` is a unit. That was wrong: `VolumeForm` asks for the snake identities in degree two only (`DegreeTwoSnakes` is `True` from degree three on), and W2 does not ask for them. So step 1 should hold for every unit q.

What is true (by hand, exact polynomials for k = 2, ..., 6, not in Lean): if coform and volume form both have the q-antisymmetric values, then the snake of the two is `(-q)^(k-1) [k-1]!` times the identity, with `[k-1]!` the product of `1 + q^2 + ... + q^(2(m-1))` for m = 1, ..., k-1. So only the extra snake identity in degree k >= 3 needs it to be a unit.
