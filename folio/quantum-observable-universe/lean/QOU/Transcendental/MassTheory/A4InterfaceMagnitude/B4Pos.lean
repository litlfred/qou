import QOU.Transcendental.MassTheory.A4InterfaceMagnitude.DetGEqSpectralProduct

/-!
# `A4InterfaceMagnitude`, step 2 of 9: `b4_pos`

Split from `QOU.Transcendental.MassTheory.A4InterfaceMagnitude` so that each module carries one archimedean step
(issue #12834). The file's overview is in `A4InterfaceMagnitude.lean`.

Archimedean step: T3 b4_pos
-/

namespace QOU.MassTheory.A4InterfaceMagnitude

open Real

/-- The connected 4-body cumulant magnitude in the derived form: `b₄(m) = −ln det(I + G)`,
the attractive branch (positive on the physical region). -/
noncomputable def b4 (m : ℝ) : ℝ := - Real.log (detG m)

/-- **`b₄` is strictly positive on the physical region** `(0, 1/√5)`: `det ∈ (0,1)` there,
so `log det < 0`, hence `b₄ = −log det > 0`. -/
theorem b4_pos (m : ℝ) (hm : 0 < m) (hceil : 5 * m ^ 2 < 1) : 0 < b4 m := by
  obtain ⟨hpos, hlt1⟩ := detG_mem_Ioo m hm hceil
  have : Real.log (detG m) < 0 := Real.log_neg hpos hlt1
  unfold b4; linarith

end QOU.MassTheory.A4InterfaceMagnitude
