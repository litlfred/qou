import QOU.Transcendental.MathlibExt.FaddeevStateExtension.Defs

/-!
# `FaddeevStateExtension`, step 1 of 8: `pickLine_admissible`

One archimedean step per module; the overview is in `FaddeevStateExtension.lean`.

Archimedean step: T2 pickLine_admissible
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

theorem pickLine_admissible {b ζ : ℂ} (hb : 0 < b.re) (hζ : |ζ.re| < stripWidth b) :
    Admissible (pickLine b ζ) b ζ := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have hm : 0 < min b.re b⁻¹.re := lt_min hb hbi
  have m1 := min_le_left b.re b⁻¹.re
  have m2 := min_le_right b.re b⁻¹.re
  have hQ : (b + b⁻¹).re = b.re + b⁻¹.re := add_re _ _
  unfold stripWidth at hζ
  unfold Admissible pickLine
  rcases max_cases 0 (|ζ.re| - (b + b⁻¹).re / 2) with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1] <;>
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end Complex.Faddeev
