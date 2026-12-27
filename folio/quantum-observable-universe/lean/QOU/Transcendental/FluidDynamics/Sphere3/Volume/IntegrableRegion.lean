import QOU.Transcendental.FluidDynamics.Sphere3.Volume.MeasurableSetRegion

/-!
# The volume of a ball in the 3-sphere: `integrable_region`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

Archimedean step: T3 `integrable_region`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma integrable_region (R : ℝ) : Integrable fun x : ℝ × ℝ =>
      (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R x.1 r) x.2 := by
  have hbox : Integrable ((Icc (-1 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1).indicator fun _ : ℝ × ℝ => (1 : ℝ)) :=
    (integrable_indicator_iff (measurableSet_Icc.prod measurableSet_Icc)).2 (integrableOn_const
      ((isCompact_Icc.prod isCompact_Icc).measure_lt_top).ne)
  have hreg : Measurable fun x : ℝ × ℝ => region R x.1 x.2 :=
    Measurable.ite (measurableSet_region R) measurable_const measurable_const
  have hmeas : Measurable fun x : ℝ × ℝ =>
      (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R x.1 r) x.2 := by
    have : (fun x : ℝ × ℝ => (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R x.1 r) x.2)
        = {x : ℝ × ℝ | 0 < x.2}.indicator fun x => x.2 ^ 2 * region R x.1 x.2 := by
      funext x; rfl
    rw [this]
    exact ((measurable_snd.pow_const 2).mul hreg).indicator
      (measurableSet_lt measurable_const measurable_snd)
  refine hbox.mono' hmeas.aestronglyMeasurable (Filter.Eventually.of_forall fun x => ?_)
  by_cases h0 : x.2 ∈ Ioi (0 : ℝ)
  · rw [Set.indicator_of_mem h0, region]
    split_ifs with h
    · have b1 : x.1 ^ 2 ≤ 1 := by nlinarith [sq_nonneg x.2, h.2.1]
      have b2 : x.2 ^ 2 ≤ 1 := by nlinarith [sq_nonneg x.1, h.2.1]
      have hx : x ∈ Icc (-1 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1 :=
        ⟨abs_le.1 (abs_le_one_iff_mul_self_le_one.2 (by nlinarith)),
          abs_le.1 (abs_le_one_iff_mul_self_le_one.2 (by nlinarith))⟩
      rw [Set.indicator_of_mem hx, mul_one, Real.norm_of_nonneg (sq_nonneg _)]; exact b2
    · rw [mul_zero, norm_zero]; exact Set.indicator_nonneg (fun _ _ => zero_le_one) _
  · rw [Set.indicator_of_notMem h0, norm_zero]
    exact Set.indicator_nonneg (fun _ _ => zero_le_one) _

end QOU.FluidDynamics.S3
