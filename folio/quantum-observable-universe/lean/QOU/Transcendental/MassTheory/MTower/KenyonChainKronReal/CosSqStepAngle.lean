import QOU.MassTheory.MTower.KenyonChainKron
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.KenyonChainKronRealAlgebra

/-!
# `KenyonChainKronReal`, step 1 of 11: `cos_sq_stepAngle`

Split from `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KenyonChainKronReal.lean`.

Archimedean step: T3 cos_sq_stepAngle
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}

/-- The step angle `α_k = arctan √([k+2]/[k])`. -/
noncomputable def stepAngle (q : ℝ) (k : ℕ) : ℝ := Real.arctan (Real.sqrt (stepRatio q k))

/-- The step angle is the corpus one: `cos² α_k = [k]/([2][k+1])`. -/
theorem cos_sq_stepAngle (hq : 1 < q) (k : ℕ) :
    Real.cos (stepAngle q (k + 1)) ^ 2 =
      qIntBal q (k + 1) / ((q + q⁻¹) * qIntBal q (k + 2)) := by
  have hq0 : q ≠ 0 := by positivity
  have hq1 : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hk := (qIntBal_pos hq k).ne'
  have hk2 := (qIntBal_pos hq (k + 1)).ne'
  rw [stepAngle, Real.cos_sq_arctan, Real.sq_sqrt (stepRatio_pos hq k).le, stepRatio]
  have h := one_add_tan_sq_step q hq0 hq1 (k + 1) hk
  rw [h]
  have h2 : (q + q⁻¹) ≠ 0 := by positivity
  field_simp

end QOU.MassTheory.MTower.KenyonChainKron
