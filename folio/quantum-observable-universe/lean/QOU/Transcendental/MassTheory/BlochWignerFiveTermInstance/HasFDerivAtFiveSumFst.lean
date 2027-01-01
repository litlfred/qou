import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.GradYZero

/-!
# `BlochWignerFiveTermInstance`, step 18 of 24: `hasFDerivAt_fiveSum_fst`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T3 hasFDerivAt_fiveSum_fst
-/

open Complex QOU.MathlibExt

namespace QOU.Archimedean.FiveTermProof

section Deriv
variable {x y : ℂ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1) (hxy : x ≠ y)
include hx0 hx1 hy0 hy1 hxy

theorem hasFDerivAt_fiveSum_fst : HasFDerivAt (fun w => fiveSum w y) (0 : ℂ →L[ℝ] ℝ) x := by
  obtain ⟨⟨h30, h31⟩, ⟨h40, h41⟩, ⟨h50, h51⟩⟩ := args_ok hx0 hx1 hy0 hy1 hxy
  have hB : (1 : ℂ) - y⁻¹ ≠ 0 := by
    intro h; apply hy1; have := sub_eq_zero.1 h; exact (inv_eq_one.1 this.symm)
  have d1 := hasFDerivAt_blochD hx0 hx1
  have d3 := hasFDerivAt_comp_of_hasDerivAt (g := fun w => y * w⁻¹)
    (by simpa [div_eq_mul_inv] using hasFDerivAt_blochD h30 h31)
    ((hasDerivAt_inv hx0).const_mul y)
  have d4 := hasFDerivAt_comp_of_hasDerivAt (g := fun w => (1 - w⁻¹) / (1 - y⁻¹))
    (hasFDerivAt_blochD h40 h41) (((hasDerivAt_inv hx0).const_sub 1).div_const (1 - y⁻¹))
  have d5 := hasFDerivAt_comp_of_hasDerivAt (g := fun w => (1 - w) / (1 - y))
    (hasFDerivAt_blochD h50 h51) (((hasDerivAt_id' x).const_sub 1).div_const (1 - y))
  have h := (((d1.sub (hasFDerivAt_const (blochD y) x)).add d3).sub d4).add d5
  convert h using 1
  all_goals try (funext w; rfl)
  · ext v
    have g := gradX_zero hx0 hx1 hy0 hy1 hxy
    rw [← f4_eq hx0 hx1 hy0 hy1 hxy] at g
    simp only [ContinuousLinearMap.zero_apply, ContinuousLinearMap.add_apply,
      ContinuousLinearMap.sub_apply, DLin_apply, ContinuousLinearMap.coe_comp',
      Function.comp_apply, ContinuousLinearMap.mul_apply', Complex.imCLM_apply]
    have := im_comb g v
    simp only [mul_one, div_eq_mul_inv] at this ⊢
    linarith [this]

end Deriv
end QOU.Archimedean.FiveTermProof
