import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 2 of 14: `isOpen_openAnnulus`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isOpen_openAnnulus
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- An open annulus is open. -/
theorem isOpen_openAnnulus {r R : ℝ} : IsOpen {z : ℂ | r < ‖z‖ ∧ ‖z‖ < R} := by
  have : {z : ℂ | r < ‖z‖ ∧ ‖z‖ < R} = (fun z : ℂ => ‖z‖) ⁻¹' (Set.Ioo r R) := by
    ext z; simp [Set.mem_Ioo]
  rw [this]
  exact isOpen_Ioo.preimage continuous_norm

end QOU.QBeta.C1Poles
