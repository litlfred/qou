import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall.PNSq

/-!
# `FiveTwoInnerGronwall`, step 3 of 11: `norm_pN_pow`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerGronwall` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerGronwall.lean`.

Archimedean step: T1 norm_pN_pow
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

theorem norm_pN_pow (N k : ℕ) : ‖pN N ^ k‖ = 1 := by
  rw [pN_pow]; exact Complex.norm_exp_ofReal_mul_I _

end QOU.Knot.FiveTwoHorn
