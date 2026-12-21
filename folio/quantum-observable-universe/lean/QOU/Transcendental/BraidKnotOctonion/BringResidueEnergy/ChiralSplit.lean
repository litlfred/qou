import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy.ClassicalLimitAchiral
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy.MirrorEqBar

/-!
# `BringResidueEnergy`, step 3 of 10: `chiral_split`

Split from `QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 chiral_split
-/

namespace QOU.MassTheory.BringResidueEnergy
open Real

/-- **The chiral part factors**: `μ(t) − μ(−t) = (q^t − q^{−t})(w_S − cos(πt) w_A)`. -/
theorem chiral_split (q wS wA t : ℝ) :
    mu q wS wA t - mu q wS wA (-t) = (q ^ t - q ^ (-t)) * (wS - cos (π * t) * wA) := by
  unfold mu; rw [neg_neg, mul_neg, cos_neg]; ring
end QOU.MassTheory.BringResidueEnergy
