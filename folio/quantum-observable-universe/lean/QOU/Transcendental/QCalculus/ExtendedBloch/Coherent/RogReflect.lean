import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.IsLiftOfExp
import QOU.Transcendental.QCalculus.ExtendedBloch.RogOfNotCut

/-!
# The Rogers dilogarithm at `1 - z`

For `z` that is not real, `R(1 - z; -b, -a) + R(z; a, b) = -π²/6` modulo `π²`.

Archimedean step: T3 rog_reflect
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.MathlibExt

/-- **The reflection formula** on the cover. -/
theorem rog_reflect {z a b : ℂ} (hz : z.im ≠ 0) (hl : IsLift (z, a, b)) :
    rog (1 - z, -b, -a) = -rog (z, a, b) + cls (-(Real.pi ^ 2 / 6)) := by
  have hz0 : z ≠ 0 := fun h => hz (by rw [h, zero_im])
  have hz1 : 1 - z ≠ 0 := fun h => hz (by rw [← sub_eq_zero.1 h, one_im])
  have hi : (1 - z).im ≠ 0 := by simpa using hz
  have hr := dilog_reflect (z := z) ⟨Or.inr hz, Or.inl hz⟩
  have hL : IsLift (1 - z, -b, -a) := by
    obtain ⟨-, -, ⟨p, hp⟩, q, hq⟩ := hl
    simp only at hp hq
    refine ⟨hz1, fun h => hz0 (by linear_combination -h), ⟨-q, ?_⟩, -p, ?_⟩
    · simp only
      rw [hq]
      push_cast
      ring
    · simp only
      rw [sub_sub_cancel, hp]
      push_cast
      ring
  rw [rog_of_notCut hl (Or.inl hz) (exp_log hz0), rog_of_notCut hL (Or.inl hi) (exp_log hz1), ← map_neg, ← map_add, sub_sub_cancel]
  refine congrArg cls ?_
  linear_combination hr

end ExtendedBloch
