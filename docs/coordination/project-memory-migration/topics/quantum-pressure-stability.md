---
name: quantum-pressure-stability
description: 2026-12-04 quantum-pressure stability audit (issue 11300, PR 11303): what moves, what does not
---
Owner 2026-12-04: "results should be stable w.r.t. the quantum pressure; shouldn't matter except maybe at q=1". Read as: vary the term, check what moves.
- Production scorecard: no kinetic/quantum-pressure term in any producer; 0 rows move. R∞ = α²m_e/2, no τ.
- τ (localisation stiffness, prop:rydberg-scale-balance): ratios exact-invariant; only the energy unit moves; absorbed by CAL-1 (τ_e W_e = 1/(2q²) gives E1/W_e = −α²/2 at every q).
- Gradient (Bohm/Madelung) QP on Rep U_q(sl2): bulk Q = −(q−1)²/q = −q·ħ_q² (0 at q=1); forces q-independent (bulk 0, boundary 1). Remark rem:discrete-quantum-pressure-madelung-factor (owner approved) + Lean QOU/FluidDynamics/QuantumPressureStability.lean (9 thms, sorry-free) MERGED in PR 11303 (2026-12-04 16:21Z). Thread done.
- NOT stable: Fermi-gas a_kin (#11262), degeneracy pressure, not gradient; no ħ_q in it (λ̄_π). Q_β⁻ min at λ≈1.5 not adopted (fit).
Prior: /mnt/project-files/quantum-pressure/2026-12-03-gist-review.md. Name collision: "Madelung" in aufbau_* = n+ℓ rule.
