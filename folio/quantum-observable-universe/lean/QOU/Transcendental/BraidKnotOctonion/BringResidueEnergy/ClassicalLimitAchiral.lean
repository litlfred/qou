import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy.MirrorEqBar
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# `BringResidueEnergy`, step 2 of 10: `classical_limit_achiral`

Split from `QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 classical_limit_achiral
-/

namespace QOU.MassTheory.BringResidueEnergy
open Real

/-- **No chirality at `q = 1`.** -/
theorem classical_limit_achiral (wS wA t : ℝ) : mu 1 wS wA (-t) = mu 1 wS wA t := by
  unfold mu; simp [Real.one_rpow, cos_neg]
end QOU.MassTheory.BringResidueEnergy
