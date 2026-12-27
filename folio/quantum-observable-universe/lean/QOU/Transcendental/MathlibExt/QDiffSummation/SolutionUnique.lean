import QOU.Transcendental.MathlibExt.QDiffSummation.LaurentCoeffScale

/-!
# One block: uniqueness

Archimedean step: T1 eq_zero_of_solution
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Complex

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- If `H(q z) = M H(z)` with `H` holomorphic on `ℂ \ {0}`, and no power of `q` is an eigenvalue of
`M`, then `H = 0`. -/
theorem eq_zero_of_solution {q : ℂ} (hq : q ≠ 0) (M : E →L[ℂ] E)
    (hM : ∀ n : ℤ, IsUnit (q ^ n • (1 : E →L[ℂ] E) - M)) {H : ℂ → E}
    (hH : DifferentiableOn ℂ H {0}ᶜ) (h : ∀ z : ℂ, z ≠ 0 → H (q * z) = M (H z)) {z : ℂ}
    (hz : z ≠ 0) : H z = 0 := by
  have hc : ∀ n, laurentCoeff H n = 0 := fun n => by
    have h1 : laurentCoeff (fun z => H (q * z)) n = laurentCoeff (fun z => M (H z)) n := by
      rw [laurentCoeff, laurentCoeff]
      congr 1
      refine circleIntegral.integral_congr zero_le_one fun w hw => ?_
      have hw0 : w ≠ 0 := by rintro rfl; simp at hw
      simp only [h w hw0]
    rw [laurentCoeff_scale hq hH, laurentCoeff_comp M hH] at h1
    have h2 : (q ^ n • (1 : E →L[ℂ] E) - M) (laurentCoeff H n) = 0 := by
      rw [ContinuousLinearMap.sub_apply, ContinuousLinearMap.smul_apply,
        ContinuousLinearMap.one_apply, h1, sub_self]
    have h3 := congrArg (fun T : E →L[ℂ] E => T (laurentCoeff H n)) (hM n).val_inv_mul
    simp only [ContinuousLinearMap.mul_apply, h2, map_zero, ContinuousLinearMap.one_apply] at h3
    exact h3.symm
  refine (hasSum_laurent hH hz).unique ?_
  simp only [hc, smul_zero]
  exact hasSum_zero

end MathlibExt.QDiffSummation
