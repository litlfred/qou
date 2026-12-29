import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import QOU.Core.IntegerComplementIm
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Cotangent
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Normed

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `BernoulliInvExpSeries`, step 1 of 5: `hasSum_coth`

Split from `QOU.Transcendental.MassTheory.BernoulliInvExpSeries` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BernoulliInvExpSeries.lean`.

Archimedean step: T2 hasSum_coth
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace BernoulliInvExpSeries

open Real Complex

theorem hasSum_coth (y : ℝ) (hy : 0 < y) :
    HasSum (fun n : ℕ => 2 * y / (y ^ 2 + ((n : ℝ) + 1) ^ 2))
      (π * Real.cosh (π * y) / Real.sinh (π * y) - 1 / y) := by
  set z : ℂ := (y : ℂ) * I with hz
  have hzc : z ∈ integerComplement := mem_integerComplement_of_im z (by simp [hz]; exact hy.ne')
  have hs := (summable_cotTerm hzc).hasSum
  rw [← cot_series_rep' hzc] at hs
  -- each term
  have hterm : ∀ n : ℕ, (1 / (z - ((n : ℂ) + 1)) + 1 / (z + ((n : ℂ) + 1))) =
      -I * ((2 * y / (y ^ 2 + ((n : ℝ) + 1) ^ 2) : ℝ) : ℂ) := by
    intro n
    have h1 : z - ((n : ℂ) + 1) ≠ 0 := by
      intro h; have := congrArg Complex.im h; simp [hz] at this; exact hy.ne' this
    have h2 : z + ((n : ℂ) + 1) ≠ 0 := by
      intro h; have := congrArg Complex.im h; simp [hz] at this; exact hy.ne' this
    have h3 : ((y : ℂ) ^ 2 + ((n : ℂ) + 1) ^ 2) ≠ 0 := by
      have : (0 : ℝ) < y ^ 2 + ((n : ℝ) + 1) ^ 2 := by positivity
      exact_mod_cast this.ne'
    push_cast
    have e : (z - ((n : ℂ) + 1)) * (z + ((n : ℂ) + 1)) = -((y : ℂ) ^ 2 + ((n : ℂ) + 1) ^ 2) := by
      simp only [hz]; ring_nf; rw [I_sq]; ring
    rw [div_add_div _ _ h1 h2, e]
    field_simp
    simp only [hz]; ring_nf
  have hsinh : Real.sinh (π * y) ≠ 0 := by
    have : 0 < Real.sinh (π * y) := Real.sinh_pos_iff.mpr (by positivity)
    exact this.ne'
  have hval : I * ((π : ℂ) * Complex.cot ((π : ℂ) * z) - 1 / z) =
      ((π * Real.cosh (π * y) / Real.sinh (π * y) - 1 / y : ℝ) : ℂ) := by
    have e1 : (π : ℂ) * z = ((π * y : ℝ) : ℂ) * I := by simp only [hz]; push_cast; ring
    rw [e1, Complex.cot_eq_cos_div_sin, Complex.cos_mul_I, Complex.sin_mul_I,
      ← Complex.ofReal_cosh, ← Complex.ofReal_sinh]
    have hs' : ((Real.sinh (π * y) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hsinh
    have hy' : (y : ℂ) ≠ 0 := by exact_mod_cast hy.ne'
    simp only [hz]
    push_cast
    field_simp
  have h2 := hs.mul_left I
  rw [hval] at h2
  rw [← Complex.hasSum_ofReal]
  convert h2 using 1
  funext n
  rw [cotTerm, hterm]
  ring_nf; rw [I_sq]; ring

end BernoulliInvExpSeries
end QOU.Archimedean
