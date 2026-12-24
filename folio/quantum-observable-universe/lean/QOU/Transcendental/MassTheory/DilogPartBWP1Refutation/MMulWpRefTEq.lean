import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.EndpointEq

/-!
# `DilogPartBWP1Refutation`, step 12 of 24: `m_mul_wpRefT_eq`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T1 m_mul_wpRefT_eq
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- Algebraic identity `m·t_m = L − β_m`. -/
theorem m_mul_wpRefT_eq (m : ℕ) :
    (m : ℝ) * wpRefT x m = wpRefL x - wpRefBeta x m := by
  unfold wpRefT wpRefBeta
  have hd : (m : ℝ) + Real.exp (-(m : ℝ)) ≠ 0 := ne_of_gt (wpRef_denom_pos m)
  field_simp
  ring

end QOU.Archimedean
