import QOU.Transcendental.MathlibExt.StateHeight.HeightEq
import QOU.Transcendental.MathlibExt.StateHeight.HeightDeriv

/-!
# The exponent of the state integral is the height function

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 integral_height
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- **`∫₀^∞ (z − sinh(zs)/sinh s) ds/s² = height z`** for `|Re z| < 1`. -/
theorem integral_height {z : ℂ} (hz : |z.re| < 1) :
    IntegrableOn (fun s : ℝ => (z - sinh (z * s) / Real.sinh s) / s ^ 2) (Ioi 0) ∧
      ∫ s in Ioi (0 : ℝ), (z - sinh (z * s) / Real.sinh s) / s ^ 2 = height z := by
  obtain ⟨i, v⟩ := height_eq hz
  refine ⟨i, v.trans ?_⟩
  have mem : ∀ t ∈ Icc (0 : ℝ) 1, |((t : ℂ) * z).re| < 1 := fun t ht => by
    rw [re_ofReal_mul, abs_mul, abs_of_nonneg ht.1]
    exact (mul_le_of_le_one_left (abs_nonneg _) ht.2).trans_lt hz
  have h1 : ∀ t : ℝ, HasDerivAt (fun w : ℂ => w * z) (1 * z) t := fun t => (hasDerivAt_id (t : ℂ)).mul_const z
  have cL : ContinuousOn (fun t : ℝ => heightDer (t * z)) (Icc 0 1) := fun t ht =>
    ((hasDerivAt_height (mem t ht)).2.2.continuousAt.comp (f := fun t : ℝ => (t : ℂ) * z) (by fun_prop)).continuousWithinAt
  have cT : ContinuousOn (fun t : ℝ => Real.pi / 2 * tan (Real.pi * (t * z) / 2)) (Icc 0 1) := fun t ht => by
    have c0 : cos (Real.pi * (t * z) / 2) ≠ 0 := fun h => by
      have := slitPlane_ne_zero (hasDerivAt_height (mem t ht)).1; rw [h, mul_zero] at this; exact this rfl
    exact (continuousAt_const.mul ((continuousAt_tan.2 c0).comp (f := fun t : ℝ => (Real.pi * (t * z) / 2 : ℂ))
      (by fun_prop))).continuousWithinAt
  have d : ∀ t ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun t : ℝ => (1 - t : ℂ) * heightDer (t * z))
      (-heightDer (t * z) - z * ((1 - t : ℂ) * (Real.pi / 2 * tan (Real.pi * (t * z) / 2)))) t := fun t ht => by
    rw [uIcc_of_le zero_le_one] at ht
    have h2 := ((hasDerivAt_id (t : ℂ)).const_sub 1).mul ((hasDerivAt_height (mem t ht)).2.2.comp (t : ℂ) (h1 t))
    refine h2.comp_ofReal.congr_deriv ?_
    simp only [id, Function.comp_apply]; ring
  have i1 := cL.fun_neg.intervalIntegrable_of_Icc zero_le_one (μ := volume)
  have i2 : IntervalIntegrable (fun t : ℝ => z * ((1 - t : ℂ) * (Real.pi / 2 * tan (Real.pi * (t * z) / 2)))) volume 0 1 :=
    (continuousOn_const.mul ((by fun_prop : Continuous fun t : ℝ => (1 - t : ℂ)).continuousOn.mul cT)).intervalIntegrable_of_Icc
      zero_le_one
  have w := intervalIntegral.integral_eq_sub_of_hasDerivAt d (i1.sub i2)
  rw [intervalIntegral.integral_sub i1 i2, intervalIntegral.integral_neg, intervalIntegral.integral_const_mul] at w
  have L0 : heightDer 0 = Real.log 2 := by
    rw [heightDer, mul_zero, zero_div, cos_zero, mul_one, ofReal_log two_pos.le, ofReal_ofNat]
  simp only [ofReal_one, ofReal_zero, sub_self, zero_mul, sub_zero, one_mul, zero_sub, L0] at w
  rw [height]
  linear_combination z * w

end Complex.StateHeight
