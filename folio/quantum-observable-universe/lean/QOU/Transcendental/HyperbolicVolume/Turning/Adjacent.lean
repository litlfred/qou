import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Analysis.NormedSpace.HahnBanach.Separation
import Mathlib.Analysis.Complex.Basic

/-!
# Segments that meet only at their common end


Archimedean step: T3 exists_pos_of_adjacent
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.Turning

/-- Two segments that meet only at their common end do not have opposite directions. -/
theorem exists_pos_of_adjacent {a b c : ℂ} (hab : a ≠ b) (hbc : b ≠ c)
    (h : segment ℝ a b ∩ segment ℝ b c ⊆ {b}) : ∃ f : ℂ →L[ℝ] ℝ, 0 < f (b - a) ∧ 0 < f (c - a) ∧ 0 < f (c - b) := by
  have h0 : (0 : ℂ) ∉ segment ℝ (b - a) (c - b) := by
    rintro ⟨s, t, hs, ht, hst, e⟩
    simp only [real_smul] at e
    have hs0 : 0 < s := hs.lt_of_ne fun h1 => by
      have : t = 1 := by linarith
      rw [← h1, this, ofReal_zero, ofReal_one] at e
      exact hbc (by linear_combination -e)
    have ht0 : 0 < t := ht.lt_of_ne fun h1 => by
      have : s = 1 := by linarith
      rw [← h1, this, ofReal_zero, ofReal_one] at e
      exact hab (by linear_combination -e)
    -- the point `b - s t (b - a)` lies on both segments
    have hc : (s : ℂ) + t = 1 := by exact_mod_cast hst
    have m1 : b - s * t * (b - a) ∈ segment ℝ a b :=
      ⟨s * t, 1 - s * t, by positivity, by nlinarith, by ring, by
        simp only [real_smul]; push_cast; ring⟩
    have m2 : b - s * t * (b - a) ∈ segment ℝ b c :=
      ⟨1 - t * t, t * t, by nlinarith, by positivity, by ring, by
        simp only [real_smul]; push_cast; linear_combination t * e⟩
    have := h ⟨m1, m2⟩
    have e2 : (s : ℂ) * t * (b - a) = 0 := by linear_combination -(Set.mem_singleton_iff.1 this)
    exact (mul_ne_zero (mul_ne_zero (ofReal_ne_zero.2 hs0.ne') (ofReal_ne_zero.2 ht0.ne'))
      (sub_ne_zero.2 hab.symm)) e2
  have hcl : IsClosed (segment ℝ (b - a) (c - b)) := by
    rw [segment_eq_image]
    exact (isCompact_Icc.image (by fun_prop)).isClosed
  obtain ⟨f, u, h1, h2⟩ := geometric_hahn_banach_point_closed (convex_segment (b - a) (c - b)) hcl h0
  rw [map_zero] at h1
  have hx := h1.trans (h2 _ (left_mem_segment ℝ _ _))
  have hz := h1.trans (h2 _ (right_mem_segment ℝ _ _))
  refine ⟨f, hx, ?_, hz⟩
  rw [show c - a = (b - a) + (c - b) by ring, map_add]
  linarith

end QOU.HyperbolicVolume.Turning
