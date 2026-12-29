/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.JordanFan.ExistsDiscHomeomorph

/-!
# The fan triangulation of a closed Jordan region: `discRegionHomeo_sphere`

One step of `QOU.Transcendental.MathlibExt.Rado.JordanFan`.

Archimedean step: T3 `discRegionHomeo_sphere`
-/

namespace MathlibExt.Rado

open Metric Schoenflies

variable {C : Set Plane} {m : ℕ}

/-- The chosen homeomorphism of the closed disc onto the Jordan region. -/
noncomputable def discRegionHomeo (hC : IsJordanCurve C) (φ : sphere (0 : ℂ) 1 ≃ₜ C) :
    closedBall (0 : ℂ) 1 ≃ₜ ↥(C ∪ inside C) :=
  (exists_disc_homeomorph hC φ).choose

theorem discRegionHomeo_sphere (hC : IsJordanCurve C) (φ : sphere (0 : ℂ) 1 ≃ₜ C) (z : ℂ)
    (hz : z ∈ sphere (0 : ℂ) 1) :
    (discRegionHomeo hC φ ⟨z, sphere_subset_closedBall hz⟩ : Plane) = φ ⟨z, hz⟩ :=
  (exists_disc_homeomorph hC φ).choose_spec z hz

end MathlibExt.Rado
