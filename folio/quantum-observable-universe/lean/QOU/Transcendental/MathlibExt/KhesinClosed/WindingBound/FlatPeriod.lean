import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.FlatEq

/-!
# A bound for the winding number: `flat_period`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 flat_period
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

lemma flat_period (x : ℝ) (n : ℤ) : flat (x + n * (2 * Real.pi)) - flat x = n * (2 * Real.pi) := by
  have hper : Function.Periodic flatDens (2 * Real.pi) := fun u => by
    unfold flatDens; rw [Real.cos_add_two_pi]
  have h1 : ∫ u in (0 : ℝ)..(2 * Real.pi), flatDens u = 2 * Real.pi := by
    have hp := Real.pi_pos
    have e1 : ∫ u in (0 : ℝ)..(Real.pi / 2), flatDens u = 0 := by
      refine intervalIntegral.integral_zero_ae (Eventually.of_forall fun u hu => ?_)
      rw [uIoc_of_le (by linarith)] at hu
      exact flatDens_eq_zero (Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith [hu.1]) hu.2)
    have e2 : ∫ u in (Real.pi / 2)..(3 * Real.pi / 2), flatDens u = 2 * Real.pi := by
      have h2 : ∫ u in (Real.pi / 2)..(3 * Real.pi / 2), flatDens u =
          ∫ u in (Real.pi / 2)..(3 * Real.pi / 2), 4 * Real.cos u ^ 2 := by
        refine intervalIntegral.integral_congr fun u hu => ?_
        rw [uIcc_of_le (by linarith)] at hu
        have h3 : Real.cos u ≤ 0 := by
          have := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (x := u - Real.pi)
            (by linarith [hu.1]) (by linarith [hu.2])
          rw [Real.cos_sub_pi] at this; linarith
        change 4 * max 0 (-Real.cos u) ^ 2 = 4 * Real.cos u ^ 2
        rw [max_eq_right (by linarith), neg_sq]
      rw [h2, intervalIntegral.integral_const_mul, integral_cos_sq]
      have h4 : (3 * Real.pi / 2) = Real.pi / 2 + Real.pi := by ring
      rw [h4, Real.cos_add_pi, Real.cos_pi_div_two]; ring
    have e3 : ∫ u in (3 * Real.pi / 2)..(2 * Real.pi), flatDens u = 0 := by
      refine intervalIntegral.integral_zero_ae (Eventually.of_forall fun u hu => ?_)
      rw [uIoc_of_le (by linarith)] at hu
      refine flatDens_eq_zero ?_
      rw [← Real.cos_sub_two_pi]
      exact Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith [hu.1]) (by linarith [hu.2])
    have e4 := intervalIntegral.integral_add_adjacent_intervals
      (intervalIntegrable_flatDens 0 (Real.pi / 2))
      (intervalIntegrable_flatDens (Real.pi / 2) (3 * Real.pi / 2))
    have e5 := intervalIntegral.integral_add_adjacent_intervals
      (intervalIntegrable_flatDens 0 (3 * Real.pi / 2))
      (intervalIntegrable_flatDens (3 * Real.pi / 2) (2 * Real.pi))
    linarith
  rw [flat_sub]
  have h2 := hper.intervalIntegral_add_zsmul_eq n x intervalIntegrable_flatDens
  rw [hper.intervalIntegral_add_eq x 0, zero_add, zsmul_eq_mul, zsmul_eq_mul, h1] at h2
  exact h2

end MathlibExt.KhesinClosed
