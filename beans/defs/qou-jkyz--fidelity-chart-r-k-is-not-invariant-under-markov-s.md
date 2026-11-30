---
# qou-jkyz
title: 'Fidelity chart: R̂_k is not invariant under Markov stabilisation; find a stabilisation-invariant chart'
status: todo
type: task
parent: qou-mfx2
created_at: 2026-11-30T23:45:06Z
updated_at: 2026-11-30T23:45:06Z
---

Owner card answer on F10k (2026-11-30): 'Keep, record defect, fix (Recommended)'. Evidence: F10k PR #10550 (claude/mtower-f10k-levels-vacuum-2026-11-30 @ ab97c963e; f10k_probe.out.txt, f10k_levels_vacuum.lean). Acknowledged in def:mass-tower-colour-fidelity (PR #10538). R̂_1(Wσ^±1) = R̂_1(W) × 3.0051383 or × 5.6202037, the same universal per-crossing factor for every word; closure(σ) has R̂_1 = 3.005. So the provisional chart is not a braid-class invariant.

2026-11-30 (owner on F10l #10551: "Keep, flag presentation-dependent (Recommended)"): no candidate passes both Markov moves at real q > 1. Stabilisation factor universal (c+ = (q^2+1)(q^4+1)/q^6, c- = q^6 c+; Lean stab_factor_plus/minus); conjugation is the obstruction (no unitary dagger at real q > 1, Lean unitary_dagger_obstruction). Chart kept, flagged presentation-dependent in def:mass-tower-colour-fidelity (claude/mtower-presentation-flag-2026-11-30). Remaining: a conjugation-invariant chart (central / character data) or accept presentation dependence.
