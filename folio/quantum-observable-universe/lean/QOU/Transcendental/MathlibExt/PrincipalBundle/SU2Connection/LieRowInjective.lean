import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieRowEq
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MDiffHomeoSymm

/-!
# The derivative of the first row is injective

Archimedean step: T3 SU2Sphere.lieRow_injective
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

theorem lieRow_injective : Function.Injective lieRow := by
  intro ξ η h
  rw [lieRow_eq, lieRow_eq] at h
  have h1 := mfderiv_coe_sphere_injective _ h
  have key : ∀ ζ : 𝔤, mfderiv (𝓡 3) (𝓡 3) homeo.symm (homeo 1)
      (mfderiv (𝓡 3) (𝓡 3) homeo 1 ζ) = ζ := fun ζ => by
    refine (mfderiv_comp_apply (g := homeo.symm) (1 : SU₂) (mdiff_homeo_symm _)
      (mdiff_homeo 1) ζ).symm.trans ?_
    rw [homeo.symm_comp_self, mfderiv_id]; rfl
  rw [← key ξ, ← key η, h1]

end SU2Sphere
