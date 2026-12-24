---
name: pion-em-reeb-lit
description: 2026-12-03 pion/EM/Reeb lit report; Probe 1 (σ² massive Laplacian as charge cloud) negative; cell-length reframe via hyperbolic q-tetrahedra
metadata:
  type: project
  modified: 2026-12-03T20:16:49.442Z
---
Thread "Search literature on pion, EM falloff, Reeb flow". Files: /mnt/project-files/pion-em-reeb-lit/{report.md, cell-length-reframe.md}. Issue #11074, branch claude/project-thread-x5nsh0.
- Exact: tr σ² = 2 + h², so σ² is the 1-D massive lattice Laplacian, decaying by 2 ln q per step.
- Probe 1 (10/10 preregistered predictions held): using that cloud on FCC with range λ̄_π gives c = 0.08–0.20, i.e. 6–30× below the ruled q₀². Scope (a) negative. Probe 2 (Dirac square root) is on hold.
- Reframe: real-q Taylor–Woodward reading gives edge ℓ = (2j+1) ln q, so ℓ = 2 ln q at spin ½ and the length factor is q². The hyperbolic tetrahedron angle is cos θ = [2]_{q²}/(2[3]_q) (exact). The unit λ̄_π is still open. Next: read TW §9, Lean the angle identity, probe the FCC deficit.
- PR #11079 (issue #11074): Probe 1 negative; Lean class CellPionEigenvalue (no instance, lean-direct clean); FCC q-cell deficit 0.872 deg at q0 ~ l^2/(2 sqrt 2), no match to q0^2. TW sec 9 confirmed: hyperbolic edge (2kj+1) ln q at real q (large-label regime).
- Quantum pressure + EM answered in Lean (PressureCoulombNoAmplification, PR #11079): no amplification, E concave, negative feedback; only relative ΔB/B grows near threshold (Thomas–Ehrman).
Related: [[np-em-unit-magnetic]], [[coulomb-cell-unsigned-holonomy]], [[spring-restoring-forces]]
