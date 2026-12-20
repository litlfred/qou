import QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal.Zeta5ResidueMonodromyPhase
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import QOU.BringsSurface.zeta5_residue_monodromy

/-!
# Complex Analytic `ζ₅` Gauss-Sum Sign & Monodromy Companion

Analytic (`ℂ` / `ℝ`) evaluation of `zeta5 = exp(2πi/5)` and `Zeta5MonodromyContext`, split behind
`QOU/Transcendental/` (`epic qou-dk7p`) while keeping `HyperellipticQuintic` and `G₅(ζ)² = 5`
algebraic in `QOU.BringsSurface.zeta5_residue_monodromy`.

-- Ref: [leitner2026] conj:h2s-angle-s3-braid-holonomy

This file is split into a chain under `Zeta5ResidueMonodromyReal/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
