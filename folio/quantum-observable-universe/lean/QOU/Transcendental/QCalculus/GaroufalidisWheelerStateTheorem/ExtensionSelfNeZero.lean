import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.Defs

/-!
# `GaroufalidisWheelerStateTheorem`, step 5 of 7: `extension_self_ne_zero`

One archimedean step per module; the overview is in `GaroufalidisWheelerStateTheorem.lean`.

Archimedean step: T2 extension_self_ne_zero
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- `extension b b` has no zero for `Re b > 0`. -/
theorem extension_self_ne_zero {b : ℂ} (hb : 0 < b.re) : extension b b ≠ 0 := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have h := extension_mul_extension (w := b) hb (not_pole hb (by linarith) (by linarith) hb.ne')
    (by rw [add_sub_cancel_left]; exact not_pole hb (by linarith) (by linarith) hbi.ne')
  intro h0
  rw [h0, zero_mul] at h
  exact exp_ne_zero _ h.symm

end QOU.QCalculus.GaroufalidisWheelerFigureEight
