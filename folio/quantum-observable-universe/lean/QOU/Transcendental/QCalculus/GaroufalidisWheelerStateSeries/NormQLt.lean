import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.Defs

/-!
# `GaroufalidisWheelerStateSeries`, step 3 of 6: `norm_q_lt`

One archimedean step per module; the overview is in `GaroufalidisWheelerStateSeries.lean`.

Archimedean step: T2 norm_q_lt
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- `‖q‖ < 1` and `‖q̃‖ < 1` for `Re b, Im b > 0`. -/
theorem norm_q_lt {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) :
    ‖e (b ^ 2)‖ < 1 ∧ ‖e (-1 / b ^ 2)‖ < 1 := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hn : nome b = e (b ^ 2) := by unfold nome e; rw [sq]
  have hd : dualNome b = e (-1 / b ^ 2) := by
    unfold dualNome e; congr 1; field_simp
  exact ⟨hn ▸ norm_nome_lt_one hb hi, hd ▸ norm_dualNome_lt_one hb hi⟩

end QOU.QCalculus.GaroufalidisWheelerFigureEight
