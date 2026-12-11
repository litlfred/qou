import QOU.Transcendental.MassTheory.FiveTwoInnerMirror.SNSq

/-!
# `FiveTwoInnerMirror`, step 2 of 9: `sN_eq_conj`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerMirror` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerMirror.lean`.

Archimedean step: T1 sN_eq_conj
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- `s = conj p`: the mirror unit is the conjugate of the half-angle unit `pN` of
`FiveTwoInnerGronwall`, so its norms are those of `pN` (`norm_one_add_sN_pow`). -/
theorem sN_eq_conj (N : ℕ) : sN N = (starRingEnd ℂ) (pN N) := by
  rw [pN, sN, ← Complex.exp_conj, map_mul, Complex.conj_ofReal, Complex.conj_I]
  congr 1; push_cast; ring

end QOU.Knot.FiveTwoHorn
