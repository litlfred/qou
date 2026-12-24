import QOU.Transcendental.MathlibExt.LatticeGreen.AeNeZero
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegrableNormRpow
import QOU.Transcendental.MathlibExt.LatticeGreen.NormSqLe
import Mathlib.Analysis.MeanInequalities
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.Analysis.Fourier.AddCircleMulti

/-!
# The inverse of the standard symbol is integrable from dimension three on

By the inequality of arithmetic and geometric means, `(∑ᵢ ‖uᵢ‖²)⁻¹ ≤ d⁻¹ ∏ᵢ ‖uᵢ‖^{-2/d}`. The
right side is a product of functions of one variable, integrable because `2/d < 1`.

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 integrable_inv_symbol
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι]

/-- The inverse of the standard symbol is integrable in dimension at least three. -/
theorem integrable_inv_symbol (hι : 3 ≤ Fintype.card ι) :
    MeasureTheory.Integrable fun u : UnitAddTorus ι => (∑ i, (1 - (fourier 1 (u i)).re))⁻¹ := by
  set d : ℝ := (Fintype.card ι : ℝ)
  have hd : 3 ≤ d := by simp only [d]; exact_mod_cast hι
  have hprod : Integrable fun u : UnitAddTorus ι => ∏ i, ‖u i‖ ^ (-(2 / d)) := by
    refine Integrable.fintype_prod (f := fun _ u => ‖u‖ ^ (-(2 / d))) fun i =>
      integrable_norm_rpow ?_
    have : 2 / d < 1 := (div_lt_one (by linarith)).2 (by linarith)
    linarith
  have hae : ∀ᵐ u : UnitAddTorus ι, ∀ i, u i ≠ 0 := by
    rw [ae_all_iff]
    intro i
    exact (measurePreserving_eval (fun _ : ι => (volume : Measure UnitAddCircle)) i |>.quasiMeasurePreserving).ae
      ae_ne_zero
  refine (hprod.const_mul (1 / (8 * d))).mono' ?_ ?_
  · refine Measurable.aestronglyMeasurable (Measurable.inv (Continuous.measurable ?_))
    fun_prop
  · filter_upwards [hae] with u hu
    have hn : ∀ i, 0 < ‖u i‖ := fun i => norm_pos_iff.2 (hu i)
    have hP : 0 < ∏ i, ‖u i‖ ^ (2 / d) := Finset.prod_pos fun i _ => Real.rpow_pos_of_pos (hn i) _
    have hag := Real.geom_mean_le_arith_mean_weighted Finset.univ (fun _ : ι => 1 / d)
      (fun i => ‖u i‖ ^ 2) (fun _ _ => by positivity) (by simp [d]; field_simp)
      (fun _ _ => by positivity)
    have e1 : ∀ i, (‖u i‖ ^ 2) ^ (1 / d) = ‖u i‖ ^ (2 / d) := fun i => by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (hn i).le]; congr 1; push_cast; ring
    simp only [e1, ← Finset.mul_sum] at hag
    have hs : 8 * d * ∏ i, ‖u i‖ ^ (2 / d) ≤ ∑ i, (1 - (fourier 1 (u i)).re) := by
      calc 8 * d * ∏ i, ‖u i‖ ^ (2 / d) ≤ 8 * d * (1 / d * ∑ i, ‖u i‖ ^ 2) := by gcongr
        _ = ∑ i, 8 * ‖u i‖ ^ 2 := by rw [← Finset.mul_sum]; field_simp
        _ ≤ _ := Finset.sum_le_sum fun i _ => norm_sq_le (u i)
    have hpos : 0 < 8 * d * ∏ i, ‖u i‖ ^ (2 / d) := by positivity
    rw [Real.norm_of_nonneg (inv_nonneg.2 (hpos.le.trans hs))]
    refine (inv_anti₀ hpos hs).trans_eq ?_
    simp only [Real.rpow_neg (hn _).le, Finset.prod_inv_distrib]
    field_simp

end LatticeGreen
