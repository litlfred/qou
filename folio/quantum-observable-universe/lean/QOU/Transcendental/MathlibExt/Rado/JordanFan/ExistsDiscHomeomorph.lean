/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.JordanFan.NormCplx

/-!
# The fan triangulation of a closed Jordan region: `exists_disc_homeomorph`

One step of `QOU.Transcendental.MathlibExt.Rado.JordanFan`.

Archimedean step: T3 `exists_disc_homeomorph`
-/

namespace MathlibExt.Rado

open Metric Schoenflies

/-- The closed unit disc is homeomorphic to a closed Jordan region, extending any chosen
homeomorphism from the unit circle onto the Jordan curve. -/
theorem exists_disc_homeomorph {C : Set Plane} (hC : IsJordanCurve C)
    (φ : sphere (0 : ℂ) 1 ≃ₜ C) :
    ∃ Ψ : closedBall (0 : ℂ) 1 ≃ₜ ↥(C ∪ inside C),
      ∀ (z : ℂ) (hz : z ∈ sphere (0 : ℂ) 1),
        (Ψ ⟨z, sphere_subset_closedBall hz⟩ : Plane) = φ ⟨z, hz⟩ := by
  let P : Set Plane := closedBall 0 1
  let eS : sphere (0 : ℂ) 1 ≃ₜ frontier P :=
    (cplx.toHomeomorph.subtype (p := (· ∈ sphere (0 : ℂ) 1)) (q := (· ∈ sphere (0 : Plane) 1))
      (fun z => by simp [mem_sphere_zero_iff_norm, norm_cplx])).trans
      (Homeomorph.setCongr (frontier_closedBall (0 : Plane) one_ne_zero).symm)
  have hne : (interior P).Nonempty := by
    rw [interior_closedBall (0 : Plane) one_ne_zero]; exact ⟨0, mem_ball_self one_pos⟩
  obtain ⟨Φ, hΦ⟩ := exists_homeomorph_convex_extending hC (convex_closedBall 0 1)
    isClosed_closedBall isBounded_closedBall hne (φ.symm.trans eS)
  let eB : closedBall (0 : ℂ) 1 ≃ₜ P :=
    cplx.toHomeomorph.subtype (p := (· ∈ closedBall (0 : ℂ) 1)) (q := (· ∈ P))
      (fun z => by simp [P, mem_closedBall_zero_iff, norm_cplx])
  refine ⟨eB.trans Φ.symm, fun z hz => ?_⟩
  have h1 := hΦ (φ ⟨z, hz⟩) (φ ⟨z, hz⟩).2
  have h2 : eB ⟨z, sphere_subset_closedBall hz⟩ = Φ ⟨φ ⟨z, hz⟩, Or.inl (φ ⟨z, hz⟩).2⟩ := by
    apply Subtype.ext
    rw [h1]
    simp [eB, eS]
    rfl
  simp only [Homeomorph.trans_apply, h2, Homeomorph.symm_apply_apply]

end MathlibExt.Rado
