import QOU.Core.SubRealNonzero
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# The Cauchy transform determines the total mass

`z ∫ dP(x) / (z - x)` tends to the total mass of the finite measure `P` as `z = i n` goes to infinity, by dominated convergence:
`|z / (z - x)| ≤ 1` on the imaginary axis.

Archimedean step: T1 mass_eq_of_cauchyTransform
-/

set_option autoImplicit false

namespace MeasureTheory.CauchyTransform

open MeasureTheory Filter Topology

theorem mass_eq_of_cauchyTransform {P Q : Measure ℝ} [IsFiniteMeasure P] [IsFiniteMeasure Q]
    (h : ∀ z : ℂ, z.im ≠ 0 → ∫ x, 1 / (z - x) ∂P = ∫ x, 1 / (z - x) ∂Q) : P Set.univ = Q Set.univ := by
  set v : ℕ → ℂ := fun n => ((n : ℝ) + 1 : ℝ) * Complex.I with hv
  have him : ∀ n, (v n).im = n + 1 := fun n => by simp [hv]
  have hne : ∀ n, (v n).im ≠ 0 := fun n => by rw [him]; positivity
  have key : ∀ (R : Measure ℝ) [IsFiniteMeasure R],
      Tendsto (fun n => v n * ∫ x, 1 / (v n - x) ∂R) atTop (𝓝 ((R.real Set.univ : ℝ) : ℂ)) := fun R _ => by
    have h1 : Tendsto (fun n => ∫ x, v n * (1 / (v n - x)) ∂R) atTop (𝓝 (∫ _, (1 : ℂ) ∂R)) := by
      refine tendsto_integral_of_dominated_convergence (fun _ => 1) (fun n => ?_) (integrable_const _)
        (fun n => Eventually.of_forall fun x => ?_) (Eventually.of_forall fun x => ?_)
      · exact (continuous_const.mul (continuous_const.div (continuous_const.sub Complex.continuous_ofReal)
          (Complex.sub_ofReal_ne_zero (hne n)))).aestronglyMeasurable
      · have e : ‖v n‖ = |(v n - x).im| := by
          simp only [hv, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs]
          simp
        rw [mul_one_div, norm_div, div_le_one (norm_pos_iff.2 (Complex.sub_ofReal_ne_zero (hne n) x)), e]
        exact Complex.abs_im_le_norm _
      · have e : ∀ n, v n * (1 / (v n - x)) = 1 + x * (v n - x)⁻¹ := fun n => by
          have := Complex.sub_ofReal_ne_zero (hne n) x
          field_simp; ring
        simp only [e]
        have h0 : Tendsto (fun n => (v n - x)⁻¹) atTop (𝓝 0) := by
          refine squeeze_zero_norm (a := fun n : ℕ => 1 / ((n : ℝ) + 1)) (fun n => ?_) tendsto_one_div_add_atTop_nhds_zero_nat
          rw [norm_inv]
          simp only [one_div]
          refine inv_anti₀ (by positivity) ?_
          have h2 := Complex.abs_im_le_norm (v n - x)
          rw [Complex.sub_im, him, Complex.ofReal_im, sub_zero, abs_of_pos (by positivity)] at h2
          exact h2
        simpa using (h0.const_mul (x : ℂ)).const_add 1
    simpa [integral_const_mul, integral_const] using h1
  have h2 := tendsto_nhds_unique (key P) ((key Q).congr fun n => by rw [h _ (hne n)])
  have h3 : P.real Set.univ = Q.real Set.univ := by exact_mod_cast h2
  exact (measureReal_eq_measureReal_iff (measure_ne_top _ _) (measure_ne_top _ _)).1 h3

end MeasureTheory.CauchyTransform
