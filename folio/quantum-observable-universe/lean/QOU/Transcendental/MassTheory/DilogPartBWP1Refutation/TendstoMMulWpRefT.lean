import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.MMulWpRefTEq

/-!
# `DilogPartBWP1Refutation`, step 13 of 24: `tendsto_m_mul_wpRefT`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 tendsto_m_mul_wpRefT
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- `m·t_m → L`. -/
theorem tendsto_m_mul_wpRefT (hx0 : 0 < x) :
    Tendsto (fun m : ℕ => (m : ℝ) * wpRefT x m) atTop (𝓝 (wpRefL x)) := by
  have h : Tendsto (fun m : ℕ => wpRefL x - wpRefBeta x m) atTop (𝓝 (wpRefL x - 0)) :=
    tendsto_const_nhds.sub (tendsto_wpRefBeta_zero hx0)
  rw [sub_zero] at h
  exact h.congr (fun m => (m_mul_wpRefT_eq m).symm)

end QOU.Archimedean
