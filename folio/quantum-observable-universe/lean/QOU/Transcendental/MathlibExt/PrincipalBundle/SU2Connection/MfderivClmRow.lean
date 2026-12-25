import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MDiffRow

/-!
# The derivative of a linear function of the first row

Archimedean step: T3 SU2Sphere.mfderiv_clm_row
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem mfderiv_clm_row (L : ℂ² →L[ℝ] ℂ) (u : SU₂) (ζ : TangentSpace (𝓡 3) u) :
    mfderiv (𝓡 3) 𝓘(ℝ, ℂ) (fun h : SU₂ => L (homeo h)) u ζ =
      L (mfderiv (𝓡 3) 𝓘(ℝ, ℂ²) (fun h : SU₂ => (homeo h : ℂ²)) u ζ) := by
  refine (mfderiv_comp_apply (g := L) (f := fun u : SU₂ => (homeo u : ℂ²)) u
    L.mdifferentiableAt (mdiff_row u) ζ).trans ?_
  rw [L.mfderiv_eq]; rfl

end SU2Sphere
