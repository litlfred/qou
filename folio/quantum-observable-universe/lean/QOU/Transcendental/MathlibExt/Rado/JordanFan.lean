/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.JordanFan.DiscRegionHomeoSphere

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

The earlier results, one per module, are in `JordanFan/`.

Archimedean step: T3 `jordanFanTriangulation_homeo_ψ`
-/

namespace MathlibExt.Rado

open Metric Schoenflies

variable {C : Set Plane} {m : ℕ}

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
