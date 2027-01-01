---
# qou-v3oz
$schema: bean/1.0.0
title: 'Neutron C1 trace normalisation: none of the 6 forced candidates works; open step is the β-decay reduction'
status: completed
type: task
priority: normal
created_at: 2026-11-29T16:44:48Z
updated_at: 2027-01-01T19:10:00Z
parent: qou-myts
---

16 candidates pre-registered; the six forced by a stated principle give at most 0.496 (−44%) where 0.885 is needed (factor ×2.40, not ×2.72). The open step is the β-decay reduction the owner named on 2026-11-21.

Source: /mnt/project-files/accuracy-error-sources-2026-11-29/derive-c1.md (filed 2026-11-29 by the thread "File today's explorations under milestones").

## 2026-12-05 — housekeeping check (thread "Tidy binding and beta beans")
NOT close-ready. The C1 *shape* is settled: C1 is a theorem under named choice N33 (qou-1j51; DecayConjectures.sectorDecay_isWeightTrace; PR #11747 adds that the Q-value functional must not carry the current insertion). This bean is the *normalisation*, and that is still open: ACCURACY §5.1 row 4 on main gives the conditional T³ split 0.349879 MeV vs 0.7823 (−58.40 %), missing factor 2.40 = 1.76 (Markov weight) × 1.37 (energy scale), and no positive Markov trace supplies the 1.76 (Lean, sorry-free). The energy-scale half is tied to E₀: owner ruled option A on 2026-12-04 15:09Z (U-1, W_e = q(q−1), a Reading; no number moved), see qou-mc6a / PR #11700. No live sibling; stays todo.

## 2026-12-05 — correction: ×2.40 figure is stale

The "×2.40 = 1.76 × 1.37" (in this bean's 2026-12-05 note) and ACCURACY.md lines 325 and 452 ("−58.40 %") are stale: they use the older Q_β 0.32543. Live: 0.349879 vs 0.78233 MeV, ×2.236 = 2.0413 (at q = 1) × 1.0954 (flow), per docs/audits/2026-12-05-qbeta-gap-classical-localization.md. ACCURACY rows 109/110/288 "fails ×2.404" are stale too (qou-ewhv housekeeping). The open step sits at q = 1 in one of three places: flavour count P(1) = −3, normalisation [2]³ = 8, or unit residue g(1). All three are core-definition choices that need the user's tap. Status unchanged.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T1-qbeta-ladder-stokes (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).


## 2026-12-15: q = 1 trace definition settled (owner tap 12:17Z, card T1a option A)
The neutron trace keeps the Markov [2]^3 normalisation and g(1) = 1, so the ×2.236 Q_β gap is not in the trace definition. The open item is now reading step D1 (Q_β = |ε_flavour(V³)|·E₀). Audit §4e, issue #14612. Rejected alternatives at q₀: per-state ÷3 gives Q_β 1.296910 MeV (+65.78 %); g(1) = 1/2 gives 0.699758 MeV (−10.55 %).

## 2026-12-26 — claimed (thread "Derive the 12 in the proton mass formula", after the owner's stop on the 12)
Working the open reading step D1 (Q_β = |ε_flavour(V³)|·E₀): literature first, then a preregistered exact probe. No trace-definition change (owner tap 2026-12-15 T1a holds), and nothing adopted without an owner card.

## 2026-12-26 — reconciled against main: headline superseded
The ×2.236 gap above (and the ×2.40 / −58 % in the title) is under reading R1 with the U-1 unit. Both were superseded on 2026-12-07:
- owner ruling R2 (17:10Z): the N33 decay functional is m_n − m_p, so Q_β = |ε|·Λ − m_e;
- owner tap 21:02:48Z: the covariant unit Λ = m_e·[2]²/m_rw·1/(1−ħ²) is wired.
Main's ACCURACY.md row 25 now gives Q_β = 0.76509 MeV (−2.20 %, Conditional), with m_n − m_p 1.276089 MeV (−1.33 %). Row D1 (`NucleonSplitScale`, reading R2) is listed as Open. So what remains of this bean is (a) the −1.33 % second-order residual of m_n − m_p, which the 2026-12-07 ruling called "second order and open", and (b) D1 staying a conditional reading. Proposed: retitle to the −1.33 % residual, or close as superseded if another bean already holds it.

## 2026-12-26 — the −1.33 % residual against the 2026-12-23 bounds, and the divisor
- `2026-12-23-np-trace-reading-bound` (NPTraceReadingBound.lean): no mixture of block characters can do better than −1.14 % at q₀. `2026-12-23-np-second-order-classification`: the cell is 2 + 4u + (5 + 2m)u² for one integer m, and m is independent of every listed condition. The needed m_eff = 1.395 is not an integer (`NPSecondOrderObstructions`). So no bar-even integer second-order term closes the residual, and anything that does lies outside the single-scale trace structure.
- On the divisor (owner, 2026-12-18: keep K as density, derive the count): on a weight space W_μ, K acts as the scalar q^μ. Any trace on the matrix algebra End(W_μ) is a scalar multiple of Tr, so there is exactly one normalised trace, Tr/rank. That derives the classical count 3 = rank W_μ. But Tr(K·)/Tr(K) = Tr(·)/rank on W_μ, so the consistently normalised K-density reading cancels q^μ and gives m_n = m_p. The scored cell q^μ·t/3 keeps K in the numerator and not in the denominator. So "K as density" and "derived count" together give split 0, and the scored −1.33 % cell rests on the mixed normalisation. Owner choice, card in the thread.

## Closed 2027-01-01
PR #19865 merged: the placement of K^{⊗3} in the observable (the mixed cell) is now named as a choice in def:sector-labelled-mass (owner card 2026-12-26 12:39Z, "Keep the mixed cell, named"). The density reading gives m_n = m_p. Nothing left open here.
