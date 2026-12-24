import QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy.ChiralSplit
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# `BringResidueEnergy`, step 4 of 10: `chiral_sign_canonical`

Split from `QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 chiral_sign_canonical
-/

namespace QOU.MassTheory.BringResidueEnergy
open Real

/-- **The first factor has the sign of `t · ln q`**: for `q > 1` and `t < 0`, `q^t − q^{−t} < 0`. -/
theorem chiral_sign_canonical (q t : ℝ) (hq : 1 < q) (ht : t < 0) : q ^ t - q ^ (-t) < 0 := by
  have h1 : q ^ t < q ^ (-t) := Real.rpow_lt_rpow_of_exponent_lt hq (by linarith)
  linarith
end QOU.MassTheory.BringResidueEnergy
