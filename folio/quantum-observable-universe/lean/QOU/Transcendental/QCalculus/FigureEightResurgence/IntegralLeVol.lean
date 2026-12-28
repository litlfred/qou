import QOU.Transcendental.QCalculus.FigureEightResurgence.ConvexOnSinh
import QOU.Transcendental.QCalculus.FigureEightResurgence.IntegralCritical
import QOU.Transcendental.QCalculus.FigureEightResurgence.IntegralSinhRatio

/-!
# The exponent is largest at `2/3`, where it is the volume

One step of the chain in `FigureEightResurgence.lean`.

`sinh` is convex on `[0, ∞)`, so it lies above its tangent at `2s/3`. Integrate, and use
`integral_critical`. The value is `integral_sinh_ratio` at `x = 1/6`.

Archimedean step: T3 integral_le_vol
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `∫₀^∞ (x − sinh(xs)/sinh s) ds/s²` is largest at `x = 2/3`, with value `Cl₂(π/3)/π`. -/
theorem integral_le_vol {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    IntegrableOn (fun s : ℝ => (x - Real.sinh (x * s) / Real.sinh s) / s ^ 2) (Ioi 0) ∧
      (∀ s : ℝ, 0 < s → 0 ≤ (x - Real.sinh (x * s) / Real.sinh s) / s ^ 2) ∧
      ∫ s in Ioi (0 : ℝ), (x - Real.sinh (x * s) / Real.sinh s) / s ^ 2 ≤ volR := by
  have bd : ∀ x : ℝ, 0 ≤ x → x ≤ 1 → ∀ s : ℝ, 0 < s → 0 ≤ (x - Real.sinh (x * s) / Real.sinh s) / s ^ 2 ∧
      (x - Real.sinh (x * s) / Real.sinh s) / s ^ 2 ≤ 2 * (1 + s ^ 2)⁻¹ := by
    intro x hx0 hx1 s hs
    have S := Real.sinh_pos_iff.2 hs
    have a1 : Real.sinh (x * s) ≤ x * Real.sinh s := by
      have cv := convexOn_sinh.2 (mem_Ici.2 (le_refl (0 : ℝ))) (show s ∈ Ici 0 from hs.le)
        (by linarith : 0 ≤ 1 - x) hx0 (by ring)
      simpa using cv
    have a2 : x * s ≤ Real.sinh (x * s) := Real.self_le_sinh_iff.2 (by positivity)
    have a3 : Real.sinh (x * s) / Real.sinh s ≤ x := by rwa [div_le_iff₀ S]
    have a4 : x * (s / Real.sinh s) ≤ Real.sinh (x * s) / Real.sinh s := by
      rw [← mul_div_assoc]; gcongr
    obtain ⟨k1, k2⟩ := kernel_le hs
    refine ⟨div_nonneg (by linarith) (sq_nonneg _), ?_⟩
    calc _ ≤ (x * (1 - s / Real.sinh s)) / s ^ 2 := by gcongr; linarith
      _ = x * ((1 - s / Real.sinh s) / s ^ 2) := by ring
      _ ≤ 1 * ((1 - s / Real.sinh s) / s ^ 2) := by gcongr
      _ ≤ _ := by rw [one_mul]; exact k2
  have int : ∀ x : ℝ, 0 ≤ x → x ≤ 1 →
      IntegrableOn (fun s : ℝ => (x - Real.sinh (x * s) / Real.sinh s) / s ^ 2) (Ioi 0) := fun x h0 h1 => by
    refine ((integrable_inv_one_add_sq.const_mul 2).integrableOn).mono' ?_
      ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun s hs => ?_))
    · exact (by fun_prop : Measurable fun s : ℝ => (x - Real.sinh (x * s) / Real.sinh s) / s ^ 2).aestronglyMeasurable
    · obtain ⟨h2, h3⟩ := bd x h0 h1 s hs
      rw [Real.norm_of_nonneg h2]; exact h3
  refine ⟨int x hx0 hx1, fun s hs => (bd x hx0 hx1 s hs).1, ?_⟩
  obtain ⟨ic, ec⟩ := integral_critical
  have i2 := int (2 / 3) (by norm_num) (by norm_num)
  have v : ∫ s in Ioi (0 : ℝ), (2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2 = volR := by
    have := integral_sinh_ratio (x := 1 / 6) (by norm_num) (by norm_num)
    rw [show 2 * Real.pi * (1 / 6) = Real.pi / 3 by ring] at this
    rw [volR, ← this]
    refine setIntegral_congr_fun measurableSet_Ioi fun s _ => ?_
    rw [show s * (1 - 2 * (1 / 6)) = 2 / 3 * s by ring]; norm_num
  calc _ ≤ ∫ s in Ioi (0 : ℝ), ((2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2 -
          (x - 2 / 3) * ((s * Real.cosh (2 * s / 3) / Real.sinh s - 1) / s ^ 2)) := by
        refine setIntegral_mono_on (int x hx0 hx1) (i2.sub (ic.const_mul _)) measurableSet_Ioi fun s hs => ?_
        have hs0 : (0 : ℝ) < s := hs
        have S := Real.sinh_pos_iff.2 hs0
        have tan : Real.sinh (2 / 3 * s) + (x - 2 / 3) * s * Real.cosh (2 / 3 * s) ≤ Real.sinh (x * s) := by
          have d := Real.hasDerivAt_sinh (2 / 3 * s)
          have m1 : 2 / 3 * s ∈ Ici (0 : ℝ) := by simp only [mem_Ici]; positivity
          have m2 : x * s ∈ Ici (0 : ℝ) := by simp only [mem_Ici]; positivity
          rcases lt_trichotomy x (2 / 3) with h | h | h
          · have hl : x * s < 2 / 3 * s := by gcongr
            have := convexOn_sinh.slope_le_of_hasDerivAt m2 m1 hl d
            rw [slope_def_field, div_le_iff₀ (by linarith)] at this
            linarith
          · rw [h]; simp
          · have hl : 2 / 3 * s < x * s := by gcongr
            have := convexOn_sinh.le_slope_of_hasDerivAt m1 m2 hl d
            rw [slope_def_field, le_div_iff₀ (by linarith)] at this
            linarith
        rw [← mul_div_assoc, ← sub_div]
        refine div_le_div_of_nonneg_right ?_ (sq_nonneg s)
        have : (Real.sinh (2 / 3 * s) + (x - 2 / 3) * s * Real.cosh (2 / 3 * s)) / Real.sinh s ≤
          Real.sinh (x * s) / Real.sinh s := by gcongr
        rw [add_div] at this
        rw [show 2 * s / 3 = 2 / 3 * s by ring]
        have e : (x - 2 / 3) * (s * Real.cosh (2 / 3 * s) / Real.sinh s - 1) =
          (x - 2 / 3) * s * Real.cosh (2 / 3 * s) / Real.sinh s - (x - 2 / 3) := by ring
        rw [e]; linarith
    _ = volR := by rw [integral_sub i2 (ic.const_mul _), integral_const_mul, ec, v, mul_zero, sub_zero]

end QOU.QCalculus.FigureEightResurgence
