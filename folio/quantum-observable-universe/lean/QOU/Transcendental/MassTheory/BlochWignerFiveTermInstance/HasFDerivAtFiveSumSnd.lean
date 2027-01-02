import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.HasFDerivAtFiveSumFst

/-!
# `BlochWignerFiveTermInstance`, step 19 of 24: `hasFDerivAt_fiveSum_snd`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T3 hasFDerivAt_fiveSum_snd
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof
section Deriv
variable {x y : ℂ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1) (hxy : x ≠ y)
include hx0 hx1 hy0 hy1 hxy

theorem hasFDerivAt_fiveSum_snd : HasFDerivAt (fun w => fiveSum x w) (0 : ℂ →L[ℝ] ℝ) y := by
  obtain ⟨⟨h30, h31⟩, ⟨h40, h41⟩, ⟨h50, h51⟩⟩ := args_ok hx0 hx1 hy0 hy1 hxy
  have hB : (1 : ℂ) - y⁻¹ ≠ 0 := by
    intro h; apply hy1; have := sub_eq_zero.1 h; exact (inv_eq_one.1 this.symm)
  have hB1 : (1 : ℂ) - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  have d2 := hasFDerivAt_blochD hy0 hy1
  have d3 := hasFDerivAt_comp_of_hasDerivAt (g := fun w => w / x)
    (hasFDerivAt_blochD h30 h31) ((hasDerivAt_id' y).div_const x)
  have d4 := hasFDerivAt_comp_of_hasDerivAt (g := fun w => (1 - x⁻¹) * (1 - w⁻¹)⁻¹)
    (by simpa [div_eq_mul_inv] using hasFDerivAt_blochD h40 h41)
    ((((hasDerivAt_inv hy0).const_sub 1).inv hB).const_mul (1 - x⁻¹))
  have d5 := hasFDerivAt_comp_of_hasDerivAt (g := fun w => (1 - x) * (1 - w)⁻¹)
    (by simpa [div_eq_mul_inv] using hasFDerivAt_blochD h50 h51)
    ((((hasDerivAt_id' y).const_sub 1).inv hB1).const_mul (1 - x))
  have h := ((((hasFDerivAt_const (blochD x) y).sub d2).add d3).sub d4).add d5
  convert h using 1
  all_goals try (funext w; first | rfl | (simp only [fiveSum, Pi.add_apply, Pi.sub_apply, div_eq_mul_inv]; done))
  ext v
  have g := gradY_zero hx0 hx1 hy0 hy1 hxy
  simp only [ContinuousLinearMap.zero_apply, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.sub_apply, DLin_apply, ContinuousLinearMap.coe_comp',
    Function.comp_apply, ContinuousLinearMap.mul_apply', Complex.imCLM_apply]
  rw [← div_eq_mul_inv (1 - x⁻¹), f4_eq hx0 hx1 hy0 hy1 hxy, ← div_eq_mul_inv (1 - x)]
  have e4 : (1 - x⁻¹) * (- - -(y ^ 2)⁻¹ / (1 - y⁻¹) ^ 2)
      = (1 - x⁻¹) * (-((1 - y⁻¹) ^ 2)⁻¹ * (y ^ 2)⁻¹) := by ring
  have e5 : (1 - x) * (- -1 / (1 - y) ^ 2) = (1 - x) * ((1 - y) ^ 2)⁻¹ := by ring
  rw [e4, e5]
  rw [mul_one] at g
  have h2 := im_comb2 g v
  linarith

end Deriv
end QOU.Archimedean.FiveTermProof
