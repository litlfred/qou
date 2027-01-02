import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv

/-!
# The integral over the cosine

The even part of each channel is of this form, and it integrates to an arctangent.

Archimedean step: T3 integral_kernel

LaTeX label: `thm:lamb-real-state-cut`
-/

set_option autoImplicit false

open Complex intervalIntegral

namespace QOU.StandardModel.LambRealStateCut

/-- `∫ (α/(1+w²c²)² + β/(1+w²c²) + γ + δ c²) dc` over `[-1,1]`. -/
theorem integral_kernel {w : ℝ} (hw : w ≠ 0) (α β γ δ : ℝ) :
    ∫ c in (-1 : ℝ)..1, (α / (1 + w ^ 2 * c ^ 2) ^ 2 + β / (1 + w ^ 2 * c ^ 2) + γ + δ * c ^ 2)
      = α * (1 / (1 + w ^ 2) + Real.arctan w / w) + 2 * β * (Real.arctan w / w) + 2 * γ
        + 2 * δ / 3 := by
  have hp : ∀ c : ℝ, 1 + w ^ 2 * c ^ 2 ≠ 0 := fun c => by positivity
  have hd : ∀ c ∈ Set.uIcc (-1 : ℝ) 1, HasDerivAt
      (fun c : ℝ => α * (c / (2 * (1 + w ^ 2 * c ^ 2)) + Real.arctan (w * c) / (2 * w))
        + β * (Real.arctan (w * c) / w) + γ * c + δ * (c ^ 3 / 3))
      (α / (1 + w ^ 2 * c ^ 2) ^ 2 + β / (1 + w ^ 2 * c ^ 2) + γ + δ * c ^ 2) c := by
    intro c _
    have hc := hp c
    have e1 : HasDerivAt (fun c : ℝ => 2 * (1 + w ^ 2 * c ^ 2)) (2 * (w ^ 2 * (2 * c))) c := by
      simpa using (((hasDerivAt_pow 2 c).const_mul (w ^ 2)).const_add 1).const_mul 2
    have e2 := (hasDerivAt_id c).div e1 (by simpa using hc)
    have e3 : HasDerivAt (fun c : ℝ => Real.arctan (w * c)) (1 / (1 + (w * c) ^ 2) * w) c := by
      simpa using ((hasDerivAt_id c).const_mul w).arctan
    have e4 : HasDerivAt (fun c : ℝ => c ^ 3 / 3) (c ^ 2) c := by
      have := (hasDerivAt_pow 3 c).div_const 3
      convert this using 1; norm_num
    have e := ((((e2.add (e3.div_const (2 * w))).const_mul α).add
      ((e3.div_const w).const_mul β)).add ((hasDerivAt_id c).const_mul γ)).add (e4.const_mul δ)
    have hc' : 1 + (w * c) ^ 2 ≠ 0 := by rw [mul_pow]; exact hc
    refine HasDerivAt.congr_deriv (f' := _) e ?_
    simp only [id]
    field_simp
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd]
  · have h1 := hp 1
    simp only [mul_neg, mul_one, Real.arctan_neg]
    norm_num
    field_simp
    ring
  · refine Continuous.intervalIntegrable ?_ _ _
    refine ((Continuous.div ?_ ?_ fun c => pow_ne_zero 2 (hp c)).add
      (Continuous.div ?_ ?_ hp)).add ?_ |>.add ?_ <;> fun_prop

end QOU.StandardModel.LambRealStateCut
