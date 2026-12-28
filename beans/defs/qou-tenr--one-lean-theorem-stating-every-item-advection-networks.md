---
# qou-tenr
$schema: bean/1.0.0
title: "One Lean theorem stating every item: nine pages (advection, triads, network principles, viscosity)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T01:42:00Z
updated_at: 2026-12-28T01:42:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21123. Pages skew-symmetrised-advection, triad-weight-selection-twisted-skew, derivation-transport-triad-conservation, pair-approach-riccati-law, forward-chain-cut-flux, vacuum-network-principles, viscosity-half-not-forced, quantum-pressure-conformal-potential, vorticity-as-face-holonomy.

## Done when
- [x] Each page has one Lean theorem that states all of its items. Head 71c9468df08be9103f5900d5f1c63b75105c8853. All compile; axioms at most propext, Classical.choice, Quot.sound.
- [ ] Second reading (signed 2026-12-28); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 71c9468df0. Signed, no clause. Each theorem was compared with its page, item by item, down to the definitions it uses, and all nine compile from source; axioms at most propext, Classical.choice, Quot.sound.

The new proofs:
- `viscosity_half_not_forced`. (c) is the page's sum with the remainder h²r. (d) has the page's hypotheses, with ħ_q any element that is not a zero divisor, which is more general; "2 and c are units" follows from 2cD = 1. (e) is the page's identity with u = 1/q, v = 1/(1 + q²), w = 1/2, and the difference is not 0 for q > 1. For (b), 1 − q⁻¹ at q = i is 1 + i, and it is not twice a Gaussian integer.
- `quantum_pressure_conformal_potential`, (b). The symmetric weights are used once, to exchange the two sums; the page has this hypothesis.

Other points checked: λ(u) of the chain page is `lamz (1 + δ) (1 + u)`; "carried by edges where rc = 1" is r c η = η in Lean, which the page's condition implies; the weight of the ordered monomials, a remark in the set-up of the triad page, is `isWeight_pbwMono` in the same file.
