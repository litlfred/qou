import QOU.Transcendental.MathlibExt.StateHeight.IntegralLogTwo

/-!
# The exponent of the state integral in closed form

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 height_eq
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- `∫₀^∞ (z − sinh(zs)/sinh s) ds/s² = z log 2 − z² ∫₀¹ (1 − t) (π/2) tan(πtz/2) dt` for `|Re z| < 1`. -/
theorem height_eq {z : ℂ} (hz : |z.re| < 1) :
    IntegrableOn (fun s : ℝ => (z - sinh (z * s) / Real.sinh s) / s ^ 2) (Ioi 0) ∧
      ∫ s in Ioi (0 : ℝ), (z - sinh (z * s) / Real.sinh s) / s ^ 2 =
        z * Real.log 2 - z ^ 2 * ∫ t in (0 : ℝ)..1, (1 - t : ℂ) * (Real.pi / 2 * tan (Real.pi * (t * z) / 2)) := by
  obtain ⟨i1, v1⟩ := integral_log_two
  obtain ⟨i3, v3⟩ := sinh_ratio_average hz (φ := fun t => (1 - t : ℂ)) (by fun_prop)
  have pt : ∀ s ∈ Ioi (0 : ℝ), (z - sinh (z * s) / Real.sinh s) / s ^ 2 =
      z * ((1 - s / Real.sinh s) / s ^ 2 : ℂ) -
        z ^ 2 * ∫ t in (0 : ℝ)..1, (1 - t : ℂ) * (sinh (t * z * s) / Real.sinh s) := fun s hs => by
    have s0 : (s : ℂ) ≠ 0 := by exact_mod_cast (ne_of_gt hs)
    have S0 : (Real.sinh s : ℂ) ≠ 0 := by exact_mod_cast (Real.sinh_pos_iff.2 hs).ne'
    have d : ∀ t ∈ uIcc (0 : ℝ) 1, HasDerivAt
        (fun t : ℝ => ((1 - t) * (cosh (t * z * s) * (z * s)) + sinh (t * z * s)) / (s ^ 2 * Real.sinh s))
        (z ^ 2 * ((1 - t : ℂ) * (sinh (t * z * s) / Real.sinh s))) t := fun t _ => by
      have h0 : HasDerivAt (fun w : ℂ => w * z * s) (1 * z * s) t :=
        ((hasDerivAt_id (t : ℂ)).mul_const z).mul_const (s : ℂ)
      have h1 : HasDerivAt (fun w : ℂ => ((1 - w) * (cosh (w * z * s) * (z * s)) + sinh (w * z * s)) / (s ^ 2 * Real.sinh s))
          ((-1 * (cosh (t * z * s) * (z * s)) + (1 - t) * (sinh (t * z * s) * (1 * z * s) * (z * s)) +
            cosh (t * z * s) * (1 * z * s)) / (s ^ 2 * Real.sinh s)) t :=
        ((((hasDerivAt_id (t : ℂ)).const_sub 1).mul (h0.ccosh.mul_const _)).add h0.csinh).div_const _
      refine h1.comp_ofReal.congr_deriv ?_
      field_simp; ring
    rw [← intervalIntegral.integral_const_mul,
      intervalIntegral.integral_eq_sub_of_hasDerivAt d (Continuous.intervalIntegrable (by fun_prop) _ _)]
    push_cast
    push_cast at S0
    rw [zero_mul, zero_mul, cosh_zero, sinh_zero, one_mul]
    field_simp
    ring
  constructor
  · exact (integrableOn_congr_fun pt measurableSet_Ioi).2 ((i1.const_mul z).sub (i3.const_mul (z ^ 2)))
  · rw [setIntegral_congr_fun measurableSet_Ioi pt, integral_sub (i1.const_mul z) (i3.const_mul (z ^ 2)),
      integral_const_mul, integral_const_mul, v1, v3]

end Complex.StateHeight
