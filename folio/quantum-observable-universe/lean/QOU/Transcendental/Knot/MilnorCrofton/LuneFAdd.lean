import QOU.Transcendental.Knot.MilnorCrofton.LuneVolDirDir
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 26 of 30: `luneF_add`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 luneF_add
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Volume
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
section Plane
variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)

include h₁ h₂ h₁₂ in
/-- **`F` is additive on `[0, π]`.** -/
theorem luneF_add {t s : ℝ} (ht : 0 ≤ t) (hs : 0 ≤ s) (hts : t + s ≤ π) :
    luneF e₁ e₂ (t + s) = luneF e₁ e₂ t + luneF e₁ e₂ s := by
  rcases ht.eq_or_lt with rfl | ht'
  · rw [zero_add, luneF_zero, zero_add]
  rcases hs.eq_or_lt with rfl | hs'
  · rw [add_zero, luneF_zero, add_zero]
  rw [← luneVol_dir_dir h₁ h₂ h₁₂ t s, luneF, luneF]
  have hy := dir_ne_zero h₁ h₂ h₁₂ (e₁ := e₁) (e₂ := e₂) t
  rcases hts.eq_or_lt with hπ | hπ
  · -- `t + s = π`: the far edge is `-e₁`
    rw [hπ, dir_pi]
    refine luneVol_split hy ?_ ?_
    · rintro u ⟨h1, _⟩; exact ⟨h1, by rw [inner_neg_right]; linarith⟩
    · rintro u ⟨h1, h2⟩
      rw [inner_neg_right] at h2
      exact ⟨by linarith, by rw [inner_neg_right]; linarith⟩
  · have st : 0 < sin t := sin_pos_of_pos_of_lt_pi ht' (by linarith)
    have ss : 0 < sin s := sin_pos_of_pos_of_lt_pi hs' (by linarith)
    have sts : 0 < sin (t + s) := sin_pos_of_pos_of_lt_pi (by linarith) hπ
    refine luneVol_split hy ?_ ?_
    · rintro u ⟨h1, h2⟩
      refine ⟨h1, ?_⟩
      have := sine_rule (e₁ := e₁) (e₂ := e₂) t s u
      by_contra hc; push_neg at hc
      nlinarith [mul_pos ss h1, mul_nonneg st.le hc, mul_neg_of_pos_of_neg sts h2]
    · rintro u ⟨h1, h2⟩
      refine ⟨?_, h2⟩
      have := sine_rule (e₁ := e₁) (e₂ := e₂) t s u
      by_contra hc; push_neg at hc
      nlinarith [mul_nonpos_of_nonneg_of_nonpos ss.le hc, mul_neg_of_pos_of_neg st h2,
        mul_pos sts h1]
end Plane
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
