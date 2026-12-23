import QOU.MassTheory.ReebLinkingCWF
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `ReebLinkingCWFReal`, step 1 of 5: `sq_sqrt_one_add_sq`

Split from `QOU.Transcendental.MassTheory.ReebLinkingCWFReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ReebLinkingCWFReal.lean`.

Archimedean step: T3 sq_sqrt_one_add_sq
-/

namespace QOU.MassTheory.ReebLinkingCWF

/-- `ℓ(z) = z/√(1+z²)`. -/
noncomputable def ell (z : ℝ) : ℝ := ellOf (Real.sqrt (1 + z ^ 2)) z

/-- `cos θ = 1/√(1+z²)`. -/
noncomputable def ellDirect (z : ℝ) : ℝ := ellDirectOf (Real.sqrt (1 + z ^ 2))

theorem sq_sqrt_one_add_sq (z : ℝ) : Real.sqrt (1 + z ^ 2) ^ 2 = 1 + z ^ 2 :=
  Real.sq_sqrt (by positivity)

theorem isUnit_sqrt_one_add_sq (z : ℝ) : IsUnit (Real.sqrt (1 + z ^ 2)) :=
  (Real.sqrt_pos.mpr (by positivity)).ne'.isUnit

end QOU.MassTheory.ReebLinkingCWF
