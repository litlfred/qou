import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieRow
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MDiffRow

/-!
# The derivative at the identity of a linear function of the first row

Archimedean step: T3 SU2Sphere.lieDeriv_comp
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)
local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

/-- The derivative at `1` of a complex function on `SU(2)`, a real-linear form on the Lie
algebra. -/
noncomputable def lieDeriv (f : SU₂ → ℂ) : 𝔤 →L[ℝ] ℂ := mfderiv (𝓡 3) 𝓘(ℝ, ℂ) f 1

theorem lieDeriv_comp (L : ℂ² →L[ℝ] ℂ) (ξ : 𝔤) :
    lieDeriv (fun u => L (homeo u)) ξ = L (lieRow ξ) := by
  refine (mfderiv_comp_apply (g := L) (f := fun u : SU₂ => (homeo u : ℂ²)) (1 : SU₂)
    L.mdifferentiableAt (mdiff_row 1) ξ).trans ?_
  rw [L.mfderiv_eq]; rfl

end SU2Sphere
