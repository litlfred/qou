---
# qou-qs4d
$schema: bean/1.0.0
title: 'Polynomial quantum stress, two-vertex edge Madelung decomposition and uniaxial divergence (fluid-dynamics)'
status: todo
type: task
priority: high
parent: qou-spz0
created_at: 2026-12-08T19:02:38Z
updated_at: 2026-12-19T14:40:00Z
---

Scrubbed `qspacetime` Block D: formalize `QOU/FluidDynamics/PolynomialQuantumStress.lean` (`[CommRing R]`, `0` units/roots/divisions: `rho * T_tilde + J_tilde^2 = (D rho)^2 - rho * D^2 rho`, edge identity `E_tilde * (2*(rho_i + rho_j) - E_tilde) + J_tilde^2 = (rho_j - rho_i)^2`, uniaxial `diag(1,1,q^2)` divergence cancellation) + `QOU/Transcendental/FluidDynamics/` `O(a_k^2)` mesh Taylor limit (`chow-li-zhou2017`); record open uniaxial `q^2` vs scalar `nu_q` reconciliation.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 drain (thread "Close Lean backing gaps and formalise gists")

Done on branch `claude/project-thread-byavpu` (not yet merged): `QOU/FluidDynamics/PolynomialQuantumStress.lean`, `edge_madelung`: with ρ = ψ̄ψ, Ẽ = (ψ̄ᵢ − ψ̄ⱼ)(ψᵢ − ψⱼ), J̃ = ψ̄ᵢψⱼ − ψ̄ⱼψᵢ, over any CommRing, Ẽ(2(ρᵢ + ρⱼ) − Ẽ) + J̃² = (ρⱼ − ρᵢ)². Proof by `ring`; lean-direct exit 0 with -DautoImplicit=false; axioms propext, Classical.choice, Quot.sound.
Already on main: the continuum identity ρT̃ + J̃² = (Dρ)² − ρD²ρ (`OpenInterfaceClosures.polynomial_quantum_stress_separation`) and the uniaxial diag(1,1,q²) linear-drift cancellation under unimodular T_d averaging (`td_unimodular_cometric_cancels_linear_drift`).
Still open: the O(a²) mesh Taylor limit (Transcendental layer, chow-li-zhou2017) and the uniaxial q² vs scalar ν_q reconciliation. Stays open.

## 2026-12-19 — bean hygiene (qou-w3yy)

Front matter carried `id: qou-qs4d`, which beans does not read, in place of the `# qou-qs4d` line; replaced (no other change).
