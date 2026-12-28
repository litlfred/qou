/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan
import QOU.Transcendental.MathlibExt.Rado.ConvexDisc
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# The fan triangulation of a closed Jordan region

A closed Jordan region `C ∪ inside C` in the plane is homeomorphic to the closed unit disc in
`ℂ` by a homeomorphism that restricts to any chosen homeomorphism `φ` from the unit circle onto
`C` (Schoenflies, via `exists_homeomorph_convex_extending`). Composing with the fan
triangulation of the disc (`Fan.discTriangulation`) triangulates the region as the cone over
`m ≥ 3` boundary points. The boundary vertex `k` sits at `φ (exp (2πik/m · i))`, so two regions
whose boundary parametrisations agree on a common arc are triangulated compatibly along it.

## Main declarations

* `exists_disc_homeomorph`: the closed disc is homeomorphic to `C ∪ inside C`, extending `φ`.
* `jordanFanTriangulation`: the fan triangulation of `C ∪ inside C`.
* `jordanFanTriangulation_homeo_ψ`: on the boundary, the triangulation's homeomorphism is `φ`.
-/

namespace MathlibExt.Rado

open Metric Schoenflies

/-- The standard linear isometry from `ℂ` onto the Euclidean plane. -/
noncomputable def cplx : ℂ ≃ₗᵢ[ℝ] Plane := Complex.orthonormalBasisOneI.repr

theorem norm_cplx (z : ℂ) : ‖cplx z‖ = ‖z‖ := cplx.norm_map z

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

variable {C : Set Plane} {m : ℕ}

/-- The chosen homeomorphism of the closed disc onto the Jordan region. -/
noncomputable def discRegionHomeo (hC : IsJordanCurve C) (φ : sphere (0 : ℂ) 1 ≃ₜ C) :
    closedBall (0 : ℂ) 1 ≃ₜ ↥(C ∪ inside C) :=
  (exists_disc_homeomorph hC φ).choose

theorem discRegionHomeo_sphere (hC : IsJordanCurve C) (φ : sphere (0 : ℂ) 1 ≃ₜ C) (z : ℂ)
    (hz : z ∈ sphere (0 : ℂ) 1) :
    (discRegionHomeo hC φ ⟨z, sphere_subset_closedBall hz⟩ : Plane) = φ ⟨z, hz⟩ :=
  (exists_disc_homeomorph hC φ).choose_spec z hz

/-- The fan triangulation of a closed Jordan region, coning an interior point to the `m ≥ 3`
boundary points `φ (exp (2πik/m · i))`. -/
noncomputable def jordanFanTriangulation (hC : IsJordanCurve C) (φ : sphere (0 : ℂ) 1 ≃ₜ C)
    (hm : 3 ≤ m) : FiniteTriangulation ↥(C ∪ inside C) where
  V := Option (Fin m)
  faces := Fan.faces m (by omega)
  card_face := (Fan.discTriangulation hm).card_face
  vertex_mem := (Fan.discTriangulation hm).vertex_mem
  homeo := (Fan.discHomeo hm).symm.trans (discRegionHomeo hC φ)

/-- On the boundary circle the triangulation's homeomorphism is `φ`: the point with fan
coordinates `ψ z`, `‖z‖ = 1`, goes to `φ z`. -/
theorem jordanFanTriangulation_homeo_ψ (hC : IsJordanCurve C) (φ : sphere (0 : ℂ) 1 ≃ₜ C)
    (hm : 3 ≤ m) (z : ℂ) (hz : z ∈ sphere (0 : ℂ) 1) :
    ((jordanFanTriangulation hC φ hm).homeo
        ⟨Fan.ψ m z, Fan.ψ_mapsTo hm (by rw [mem_sphere_zero_iff_norm] at hz; exact hz.le)⟩ :
      Plane) = φ ⟨z, hz⟩ := by
  have : (Fan.discHomeo hm).symm
      ⟨Fan.ψ m z, Fan.ψ_mapsTo hm (by rw [mem_sphere_zero_iff_norm] at hz; exact hz.le)⟩ =
      ⟨z, sphere_subset_closedBall hz⟩ := by
    rw [Homeomorph.symm_apply_eq]; rfl
  change ((discRegionHomeo hC φ) ((Fan.discHomeo hm).symm _) : Plane) = _
  exact (congrArg (fun p => ((discRegionHomeo hC φ p : ↥(C ∪ inside C)) : Plane)) this).trans
    (discRegionHomeo_sphere hC φ z hz)

end MathlibExt.Rado
