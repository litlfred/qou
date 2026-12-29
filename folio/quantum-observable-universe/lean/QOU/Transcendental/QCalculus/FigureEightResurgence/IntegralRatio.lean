import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# The second derivative at the saddle

One step of the chain in `FigureEightResurgence.lean`.

The function `√3 arctan(2 sinh(s/3)/√3)` is an antiderivative.

Archimedean step: T3 integral_ratio
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `∫₀^∞ sinh(2s/3)/sinh s ds = √3 π/2`. -/
theorem integral_ratio : IntegrableOn (fun s : ℝ => Real.sinh (2 / 3 * s) / Real.sinh s) (Ioi 0) ∧
    ∫ s in Ioi (0 : ℝ), Real.sinh (2 / 3 * s) / Real.sinh s = √3 * Real.pi / 2 := by
  have h3 : 0 < √3 := Real.sqrt_pos.2 (by norm_num)
  have s3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  let A : ℝ → ℝ := fun s => √3 * Real.arctan (2 / √3 * Real.sinh (s / 3))
  have dA : ∀ s : ℝ, 0 < s → HasDerivAt A (Real.sinh (2 / 3 * s) / Real.sinh s) s := by
    intro s hs
    have d1 : HasDerivAt (fun s : ℝ => Real.sinh (s / 3)) (Real.cosh (s / 3) * (1 / 3)) s :=
      (Real.hasDerivAt_sinh _).comp s ((hasDerivAt_id s).div_const 3)
    refine (((d1.const_mul (2 / √3)).arctan).const_mul √3).congr_deriv ?_
    obtain ⟨r, hr⟩ : ∃ r, r = s / 3 := ⟨_, rfl⟩
    have r0 : 0 < r := by rw [hr]; positivity
    have S := Real.sinh_pos_iff.2 r0
    rw [show 2 / 3 * s = 2 * r by rw [hr]; ring, ← hr, show Real.sinh s = Real.sinh (3 * r) by rw [hr]; congr 1; ring,
      Real.sinh_two_mul, Real.sinh_three_mul, mul_pow, div_pow, s3]
    field_simp
    ring
  have cA : ContinuousWithinAt A (Ici 0) 0 := by
    have : Continuous A := by
      simp only [A]
      exact continuous_const.mul (Real.continuous_arctan.comp (by fun_prop))
    exact this.continuousWithinAt
  have lA : Tendsto A atTop (𝓝 (√3 * (Real.pi / 2))) := by
    refine Tendsto.const_mul _ ((Real.tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds).comp ?_)
    refine Tendsto.const_mul_atTop (by positivity) (tendsto_atTop_mono' _ ?_
      (tendsto_id.atTop_div_const (by norm_num : (0 : ℝ) < 3)))
    filter_upwards [eventually_ge_atTop 0] with s hs using
      Real.self_le_sinh_iff.2 (div_nonneg hs (by norm_num))
  have nn : ∀ s ∈ Ioi (0 : ℝ), 0 ≤ Real.sinh (2 / 3 * s) / Real.sinh s := fun s hs => by
    have hs0 : 0 < s := hs
    exact div_nonneg (Real.sinh_nonneg_iff.2 (by positivity)) (Real.sinh_nonneg_iff.2 hs0.le)
  refine ⟨integrableOn_Ioi_deriv_of_nonneg cA dA nn lA, ?_⟩
  rw [integral_Ioi_of_hasDerivAt_of_nonneg cA dA nn lA]
  simp [A]; ring

end QOU.QCalculus.FigureEightResurgence
