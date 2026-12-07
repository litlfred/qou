import QOU.Transcendental.MassTheory.OrthoschemeRotation.MeasurableSetWedgeAt

/-!
# `OrthoschemeRotation`, step 13 of 16: `wedgeAt_subset_disk`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T3 wedgeAt_subset_disk
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- The rotated wedge still lies strictly inside the disk — rotation fixes
`x² + y²`. -/
theorem wedgeAt_subset_disk {R θ ψ : ℝ} (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    ∀ w ∈ wedgeAt R θ ψ, w.1 ^ 2 + w.2 ^ 2 < R ^ 2 := by
  intro w hw
  rw [wedgeAt_eq_image] at hw
  obtain ⟨v, hv, rfl⟩ := hw
  rw [rotL_normSq]
  exact wedge_subset_disk hψ0 hψ v hv

end QOU.Archimedean.HyperbolicVolume
