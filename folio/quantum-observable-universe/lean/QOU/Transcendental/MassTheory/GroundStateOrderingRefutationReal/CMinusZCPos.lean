import QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal.CPlusZCPos

/-!
# `GroundStateOrderingRefutationReal`, step 4 of 7: `cMinus_zC_pos`

Split from `QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GroundStateOrderingRefutationReal.lean`.

Archimedean step: T3 cMinus_zC_pos
-/

namespace QOU.MassTheory.GroundStateOrderingRefutation

theorem cMinus_zC_pos {q : ℝ} (hq : 1 < q) : 0 < cMinus q (zC q) :=
  cMinus_pos (lt_trans zero_lt_one hq) (zC_lt_self hq)

end QOU.MassTheory.GroundStateOrderingRefutation
