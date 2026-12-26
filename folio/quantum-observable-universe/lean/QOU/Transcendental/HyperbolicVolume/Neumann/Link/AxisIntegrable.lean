import Mathlib.Analysis.SpecialFunctions.Integrability.Basic
import Mathlib.MeasureTheory.Integral.Pi

/-!
# The inverse of the distance to an axis of `ℝ³` is locally integrable

Archimedean step: T3 integrableOn_inv_axis
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set

/-- The square of the distance to the first axis. -/
def axisSq (y : Fin 3 → ℝ) : ℝ := y 1 ^ 2 + y 2 ^ 2

theorem axisSq_nonneg (y : Fin 3 → ℝ) : 0 ≤ axisSq y := add_nonneg (sq_nonneg _) (sq_nonneg _)

theorem continuous_axisSq : Continuous axisSq := ((continuous_apply 1).pow 2).add ((continuous_apply 2).pow 2)

/-- `1/ρ ≤ |y₁|^(-1/2) |y₂|^(-1/2)`. -/
theorem inv_axis_le {y : Fin 3 → ℝ} (h1 : y 1 ≠ 0) (h2 : y 2 ≠ 0) :
    (Real.sqrt (axisSq y))⁻¹ ≤ |y 1| ^ (-(1 / 2) : ℝ) * |y 2| ^ (-(1 / 2) : ℝ) := by
  have a1 := abs_pos.2 h1
  have a2 := abs_pos.2 h2
  rw [← Real.mul_rpow a1.le a2.le, Real.rpow_neg (by positivity), ← Real.sqrt_eq_rpow]
  refine inv_anti₀ (Real.sqrt_pos.2 (by positivity)) (Real.sqrt_le_sqrt ?_)
  rw [axisSq, ← sq_abs (y 1), ← sq_abs (y 2)]
  nlinarith [sq_nonneg (|y 1| - |y 2|)]

/-- **The inverse of the distance to the axis is integrable over a cube.** -/
theorem integrableOn_inv_axis (M : ℝ) :
    IntegrableOn (fun y : Fin 3 → ℝ => (Real.sqrt (axisSq y))⁻¹) (Icc (fun _ => -M) fun _ => M) := by
  have h1 : IntegrableOn (fun t : ℝ => |t| ^ (-(1 / 2) : ℝ)) (Icc (-M) M) := by
    have h2 : ∀ a b : ℝ, IntervalIntegrable (fun t : ℝ => |t| ^ (-(1 / 2) : ℝ)) volume a b := by
      have h3 : ∀ b : ℝ, 0 ≤ b → IntervalIntegrable (fun t : ℝ => |t| ^ (-(1 / 2) : ℝ)) volume 0 b := fun b hb =>
        (intervalIntegral.intervalIntegrable_rpow' (r := -(1 / 2)) (by norm_num)).congr fun t ht => by
          rw [uIoc_of_le hb] at ht
          show t ^ (-(1 / 2) : ℝ) = |t| ^ (-(1 / 2) : ℝ)
          rw [abs_of_pos ht.1]
      have h4 : ∀ b : ℝ, IntervalIntegrable (fun t : ℝ => |t| ^ (-(1 / 2) : ℝ)) volume 0 b := fun b => by
        rcases le_total 0 b with hb | hb
        · exact h3 b hb
        · rw [IntervalIntegrable.iff_comp_neg]
          simpa using h3 (-b) (by linarith)
      exact fun a b => (h4 a).symm.trans (h4 b)
    by_cases hM : -M ≤ M
    · rw [integrableOn_Icc_iff_integrableOn_Ioc]
      exact (intervalIntegrable_iff_integrableOn_Ioc_of_le hM).1 (h2 _ _)
    · rw [Icc_eq_empty hM]; exact integrableOn_empty
  let f : Fin 3 → ℝ → ℝ := ![(Icc (-M) M).indicator fun _ => 1, (Icc (-M) M).indicator fun t => |t| ^ (-(1 / 2) : ℝ),
    (Icc (-M) M).indicator fun t => |t| ^ (-(1 / 2) : ℝ)]
  have hf : ∀ i, Integrable (f i) := fun i => by
    fin_cases i
    · exact (integrable_indicator_iff measurableSet_Icc).2 (integrableOn_const (by simp))
    · exact (integrable_indicator_iff measurableSet_Icc).2 h1
    · exact (integrable_indicator_iff measurableSet_Icc).2 h1
  have hp : Integrable fun y : Fin 3 → ℝ => ∏ i, f i (y i) := Integrable.fintype_prod hf
  have hne : ∀ i : Fin 3, ∀ᵐ y : Fin 3 → ℝ, y i ≠ 0 := fun i =>
    Measure.ae_eval_ne (μ := fun _ : Fin 3 => (volume : Measure ℝ)) i 0
  refine Integrable.mono' hp.integrableOn ((Real.continuous_sqrt.comp continuous_axisSq).measurable.inv.aestronglyMeasurable) ?_
  filter_upwards [ae_restrict_mem measurableSet_Icc, ae_restrict_of_ae (hne 1), ae_restrict_of_ae (hne 2)] with y hy h1 h2
  have hy' : ∀ i, y i ∈ Icc (-M) M := fun i => ⟨hy.1 i, hy.2 i⟩
  rw [Real.norm_of_nonneg (by positivity), Fin.prod_univ_three]
  simpa [f, indicator_of_mem (hy' _)] using inv_axis_le h1 h2

end QOU.HyperbolicVolume.Neumann
