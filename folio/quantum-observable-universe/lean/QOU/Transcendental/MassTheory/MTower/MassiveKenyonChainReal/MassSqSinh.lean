import QOU.MassTheory.MTower.MassiveKenyonChain
import Mathlib.Analysis.Complex.Trigonometric
import QOU.Core.MassiveKenyonChainReal

/-!
# `MassiveKenyonChainReal`, step 1 of 2: `mass_sq_sinh`

Split from `QOU.Transcendental.MassTheory.MTower.MassiveKenyonChainReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassiveKenyonChainReal.lean`.

Archimedean step: T1 mass_sq_sinh
-/

namespace QOU.MassTheory.MTower.MassiveKenyonChain

open MathlibExt.Electrical.Ladder

/-- `m² = [2] − 2 = 4 sinh²(λ/2)` at `q = e^λ`. -/
theorem mass_sq_sinh (l : ℝ) :
    Real.exp l + (Real.exp l)⁻¹ - 2 = 4 * Real.sinh (l / 2) ^ 2 := by
  rw [Real.sinh_eq]
  have e1 : Real.exp (l / 2) * Real.exp (l / 2) = Real.exp l := by
    rw [← Real.exp_add]; ring_nf
  have e2 : Real.exp (-(l / 2)) * Real.exp (-(l / 2)) = (Real.exp l)⁻¹ := by
    rw [← Real.exp_add, ← Real.exp_neg]; ring_nf
  have e3 : Real.exp (l / 2) * Real.exp (-(l / 2)) = 1 := by
    rw [← Real.exp_add]; simp
  linear_combination -e1 - e2 + 2 * e3

end QOU.MassTheory.MTower.MassiveKenyonChain
