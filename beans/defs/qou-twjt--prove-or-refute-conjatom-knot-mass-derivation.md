---
# qou-twjt
title: Prove or refute conj:atom-knot-mass-derivation
status: in-progress
type: task
priority: normal
created_at: 2026-12-07T23:44:59Z
updated_at: 2026-12-27T07:41:39Z
parent: b9cj
targets:
    - 'conj:atom-word-mass-derivation'
    - 'conj:kashaev-density-equals-sdp-multiplicity'
    - 'conj:joint-tower-sdp-confinement'
    - 'rem:antiquark-channel-ledger'
---

Tracking bean for the conjecture block folio/quantum-observable-universe/mass-theory/atom-knot-mass-derivation.ts (End-to-endderivationofatomicbindingenergies$B=\\nu_{\\mathrm{SDP}}\\cdotm_e\\cdot\\mathrm{), required by result-completeness case (b) (skill result-completeness, issue #13032). Done when the block is proved (narrative proof + agreeing Lean), restated, or refuted with a recorded counterexample. Created by thread 'Drain mass-theory proofs, blocks a–h' (parent claim qou-j5wc).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: mass, binding and molecule conjectures (card G2).


## 2026-12-22 — re-measured (drain round 4, lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Re-measured on main: the block was renamed conj:atom-knot-mass-derivation -> conj:atom-word-mass-derivation (mass-theory/atom-word-mass-derivation.ts, atom-knot language retired). Still a conjecture; this bean now tracks the new label.



## 2026-12-27 07:39Z claimed
Claimed by 'Derive shell closures and magic numbers'.



## 2026-12-27 07:41Z refuted as a formula for binding energies
Lean: QOU/MassTheory/TraceLinearNotAdditive.lean, over a commutative ring, standard axioms only.
1. The trace is multiplicative on separate words, and N18 makes the energy additive. For two copies that needs ν₂t = 2ν. For the nucleon's Borromean word, as an identity in q, both integers must then be 0.
2. ν has no definition (as kyh5 records), T_w is not given for any nucleus, and the block's title and statement are two different formulas.
3. With the block's own ν = 1, a single proton gets a binding energy of 0.51 MeV from the trace term.
4. The block's Lean theorem proves only B ≥ 0, so its ten 'validated atoms' show only that ten recorded numbers are not negative.
5. Outside the proofs: one of its two cited witnesses, unified-low-isotope-predictor, predicts −160,055 MeV for the deuteron.
Proposal: retire the block, its argument and its tables. Also retire conj:kashaev-density-equals-sdp-multiplicity, which rests on the same undefined ν; kyh5 could then close. conj:joint-tower-sdp-confinement and rem:antiquark-channel-ledger cite the block and need review. The log form B = −E₀ log(tr bound/tr free) does fit N18, but its words and scale are not derived. Bundle: /mnt/project-files/atom-word-mass-2026-12-27/batch2.bundle (third proof of batch 2). The retirements go on the text-fix owner card.
