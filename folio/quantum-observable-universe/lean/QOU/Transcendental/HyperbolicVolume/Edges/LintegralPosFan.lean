import QOU.Transcendental.HyperbolicVolume.Edges.SubNeZeroOfCrossNe

set_option autoImplicit false

/-!
# Edge functions of a fan: `lintegral_posFan`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Edges`.

Archimedean step: T3 `lintegral_posFan`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- `∫ h` over the open positive fan on an arc `2θ ∈ (0, 2π)`. -/
theorem lintegral_posFan {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hπ : θ < π) :
    ∫⁻ w in posFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w
      = if θ < π / 2 then ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (2 * θ) / 2) else 0 := by
  have hK : cross ((o + R * exp ((α : ℝ) * I)) - o) ((o + R * exp ((α + 2 * θ : ℝ) * I)) - o)
      = R ^ 2 * Real.sin (2 * θ) := by
    rw [add_sub_cancel_left, add_sub_cancel_left, cross_exp]; congr 2; ring
  split_ifs with hθ
  · rw [← lintegral_closedFan hR h0 hθ (α := α)]
    apply setLIntegral_congr
    rw [ae_eq_set]
    constructor
    · have hsub : posFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)) ⊆
          closedFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)) :=
        fun w hw => ⟨hw.1.le, hw.2.1.le, hw.2.2.le⟩
      rw [diff_eq_empty.mpr hsub, measure_empty]
    · have hKpos : 0 < R ^ 2 * Real.sin (2 * θ) :=
        mul_pos (by positivity) (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith))
      apply measure_mono_null (t := {w | cross ((o + R * exp ((α : ℝ) * I)) - o) (w - o) = 0} ∪
        {w | cross ((o + R * exp ((α + 2 * θ : ℝ) * I)) - o) (w - o) = 0} ∪
        {w | cross ((o + R * exp ((α + 2 * θ : ℝ) * I)) - (o + R * exp ((α : ℝ) * I)))
          (w - (o + R * exp ((α : ℝ) * I))) = 0})
      · rintro w ⟨⟨a, b, c⟩, hw⟩
        simp only [posFan, mem_setOf_eq, not_and_or, not_lt] at hw
        simp only [mem_union, mem_setOf_eq]
        rcases hw with h | h | h
        · exact Or.inl (Or.inl (le_antisymm h a))
        · exact Or.inl (Or.inr (le_antisymm b h))
        · exact Or.inr (le_antisymm h c)
      · refine measure_union_null (measure_union_null ?_ ?_) ?_
        · rw [add_sub_cancel_left]; exact volume_line (exp_sub_ne_zero hR α) o
        · rw [add_sub_cancel_left]; exact volume_line (exp_sub_ne_zero hR _) o
        · refine volume_line ?_ _
          have := sub_ne_zero_of_cross_ne (a := (o + R * exp ((α : ℝ) * I)) - o)
            (b := (o + R * exp ((α + 2 * θ : ℝ) * I)) - o) (by rw [hK]; exact hKpos.ne')
          rwa [sub_sub_sub_cancel_right] at this
  · have hKle : R ^ 2 * Real.sin (2 * θ) ≤ 0 := by
      apply mul_nonpos_of_nonneg_of_nonpos (by positivity)
      have : Real.sin (2 * θ) = -Real.sin (2 * θ - π) := by
        rw [Real.sin_sub_pi]; ring
      rw [this, neg_nonpos]
      exact Real.sin_nonneg_of_nonneg_of_le_pi (by push_neg at hθ; linarith) (by linarith)
    have hempty : posFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)) = ∅ := by
      ext w
      simp only [posFan, mem_setOf_eq, mem_empty_iff_false, iff_false, not_and, not_lt]
      intro a b
      rw [cross_edge o, hK]; linarith
    rw [hempty, Measure.restrict_empty, lintegral_zero_measure]

end QOU.HyperbolicVolume
