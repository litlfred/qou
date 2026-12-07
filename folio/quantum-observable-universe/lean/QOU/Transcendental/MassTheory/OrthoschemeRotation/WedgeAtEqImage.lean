import QOU.Transcendental.MassTheory.OrthoschemeRotation.InnerVRotL

/-!
# `OrthoschemeRotation`, step 11 of 16: `wedgeAt_eq_image`

Split from `QOU.Transcendental.MassTheory.OrthoschemeRotation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeRotation.lean`.

Archimedean step: T1 wedgeAt_eq_image
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **The rotated-frame wedge IS the rotated wedge** — the theorem the
Cartesian definition exists in order to make provable. -/
theorem wedgeAt_eq_image (R θ ψ : ℝ) : wedgeAt R θ ψ = rotL θ '' wedge R ψ := by
  ext w
  constructor
  · intro hw
    -- the rotation-back of `w` is the witness; its coordinates ARE the two
    -- dot products, by `inner_u_rotL` / `inner_v_rotL`
    have hrot : rotL θ (rotL (-θ) w) = w := by
      simpa using rotL_neg_rotL (-θ) w
    have hu : w.1 * Real.cos θ + w.2 * Real.sin θ = (rotL (-θ) w).1 := by
      have h := inner_u_rotL θ (rotL (-θ) w); rwa [hrot] at h
    have hv : -(w.1 * Real.sin θ) + w.2 * Real.cos θ = (rotL (-θ) w).2 := by
      have h := inner_v_rotL θ (rotL (-θ) w); rwa [hrot] at h
    refine ⟨rotL (-θ) w, ⟨?_, ?_⟩, hrot⟩
    · rw [← hu]; exact hw.1
    · rw [← hu, ← hv]; exact hw.2
  · rintro ⟨v, hv, rfl⟩
    exact ⟨by rw [inner_u_rotL]; exact hv.1,
      by rw [inner_u_rotL, inner_v_rotL]; exact hv.2⟩

end QOU.Archimedean.HyperbolicVolume
