/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.SubsetTet

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral: `vol_coneSet`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

variable {p : Fin 4 → H3}

/-! ### The volume -/

theorem vol_coneSet (p : Fin 4 → H3) (A : Set (Fin 4 → ℝ)) (m : MeasurableSet {x : ℂ × ℝ | 0 < x.2 ∧ halfRay x ∈ comb (fun i => coneVec (p i)) '' A}) :
    H3.vol (coneSet p A) = ∫⁻ x : ℂ × ℝ in {x | 0 < x.2 ∧ halfRay x ∈ comb (fun i => coneVec (p i)) '' A}, ENNReal.ofReal ((x.2 ^ 3)⁻¹) := by
  have e : H3.coords '' coneSet p A = {x : ℂ × ℝ | 0 < x.2 ∧ halfRay x ∈ comb (fun i => coneVec (p i)) '' A} := by
    ext x
    constructor
    · rintro ⟨q, hq, rfl⟩; exact ⟨q.pos, hq⟩
    · rintro ⟨h1, h2⟩; exact ⟨⟨x.1, x.2, h1⟩, h2, rfl⟩
  rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply, e, H3.coordVol, withDensity_apply _ m]
  rfl

end

end QOU.TaylorWoodward
