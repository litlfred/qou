---
name: coulomb-cell-unsigned-holonomy
description: Owner ruling 2026-12-03: lengths use unsigned holonomy (q per crossing); Coulomb cell c = q0^2 stays Conditional
metadata:
  type: project
  modified: 2026-12-03T16:00:23.671Z
---
Owner chose "1" (2026-12-03 ~15:59Z): a length counts each crossing as one step of holonomy q, regardless of crossing sign. So the Coulomb cell c = q0^2 stands (two steps = one γγ vertex σᵢσᵢ₊₁⁻¹). Signed holonomy (as in Hₙ one-row characters) would give c = 1; it stays signed for characters, unsigned for lengths only.

**Why:** γγ rule forces the count 2 (Lean CoulombCellGammaGammaVertex, PR #11013) but not the sign rule; owner picked unsigned.
**How to apply:** don't re-open c = 1 vs q0^2; scorecard row stays Conditional on CellFibreSteps (no instance). Ruling PR #11015. Ball anchor R_b = π√2·d·R_Q (FccContinuumPressureRadius, BallMatching conjecture). See [[coulomb-error-cartan-graph-circuit]].
