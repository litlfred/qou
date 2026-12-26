import QOU.Transcendental.MathlibExt.FaddeevStateExtension.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateExtension.PickLineAdmissible
import QOU.Transcendental.MathlibExt.FaddeevStateExtension.StateStripEq

/-!
# `FaddeevStateExtension`, step 7 of 8: `stateWide_step`

One archimedean step per module; the overview is in `FaddeevStateExtension.lean`.

Archimedean step: T2 stateWide_step
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- The difference equation on the largest strip, for the step `β` with `Re β < 2 min`. -/
theorem stateWide_step {b β ζ : ℂ} (hb : 0 < b.re) (hβ : β = b ∨ β = b⁻¹)
    (h2 : β.re < 2 * min b.re b⁻¹.re) (hζ : |ζ.re| + β.re < stripWidth b) :
    stateWide (ζ + β) b + stateWide (ζ - β) b =
      (2 - exp (-(2 * Real.pi * I * ζ * β))) * stateWide ζ b := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have hm : 0 < min b.re b⁻¹.re := lt_min hb hbi
  have hp : 0 < β.re := by rcases hβ with rfl | rfl <;> assumption
  have m1 := min_le_left b.re b⁻¹.re
  have m2 := min_le_right b.re b⁻¹.re
  have hz := abs_nonneg ζ.re
  have t1 : |(ζ + β).re| ≤ |ζ.re| + β.re := by
    rw [add_re]; exact (abs_add_le _ _).trans_eq (by rw [abs_of_pos hp])
  have t2 : |(ζ - β).re| ≤ |ζ.re| + β.re := by
    rw [sub_re]; exact (abs_sub _ _).trans_eq (by rw [abs_of_pos hp])
  unfold stripWidth at hζ
  have hQ : (b + b⁻¹).re = b.re + b⁻¹.re := add_re _ _
  -- an abscissa close to the poles
  obtain ⟨k, k1, k2⟩ := exists_between (max_lt (max_lt hm (by linarith :
    |ζ.re| + β.re - (b + b⁻¹).re / 2 < min b.re b⁻¹.re))
    (by linarith : β.re - min b.re b⁻¹.re < min b.re b⁻¹.re))
  obtain ⟨k3, k4⟩ := max_lt_iff.1 k1
  obtain ⟨k5, k6⟩ := max_lt_iff.1 k3
  have adm : ∀ z : ℂ, |z.re| ≤ |ζ.re| + β.re → stateWide z b = stateStrip (-k) b z := fun z hz' =>
    stateStrip_eq hb (pickLine_admissible hb (by unfold stripWidth; linarith))
      ⟨by linarith, by linarith, by linarith, by linarith⟩
  rw [adm _ t1, adm _ t2, adm ζ (by linarith)]
  exact stateStrip_step hb hβ (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
    (by linarith)

end Complex.Faddeev
