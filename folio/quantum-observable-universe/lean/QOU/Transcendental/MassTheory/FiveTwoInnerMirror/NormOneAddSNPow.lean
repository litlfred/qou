import QOU.Transcendental.MassTheory.FiveTwoInnerMirror.SNEqConj

/-!
# `FiveTwoInnerMirror`, step 3 of 9: `norm_one_add_sN_pow`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerMirror` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerMirror.lean`.

Archimedean step: T3 norm_one_add_sN_pow
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

theorem norm_one_add_sN_pow {N k : ℕ} (hN : N ≠ 0) (hk : k ≤ N) :
    ‖1 + sN N ^ k‖ = 2 * Real.cos ((k : ℝ) * π / (2 * N)) := by
  rw [sN_eq_conj, ← map_pow, ← map_one (starRingEnd ℂ), ← map_add, Complex.norm_conj,
    norm_one_add_pN_pow hN hk]

end QOU.Knot.FiveTwoHorn
