import MathlibExt.UqSl2SpinOne
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieDerivEntries

/-!
# The matrix of an element of the Lie algebra of `SU(2)`

Archimedean step: T3 SU2Sphere.lieMatrix_eq
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

/-- The matrix of an element of the Lie algebra of `SU(2)`: the entries of `u`, differentiated at
`1`. It is traceless, by `lieDeriv_entries` and `range_lieRow`. -/
noncomputable def lieMatrix (ξ : 𝔤) : LieAlgebra.SpecialLinear.sl (Fin 2) ℂ :=
  UqSl2Mod.slMk (lieDeriv (fun u => (toSL2 u).a) ξ) (lieDeriv (fun u => (toSL2 u).b) ξ)
    (lieDeriv (fun u => (toSL2 u).c) ξ)

theorem lieMatrix_eq (ξ : 𝔤) :
    lieMatrix ξ = UqSl2Mod.slMk (lieRow ξ 0) (lieRow ξ 1) (-star (lieRow ξ 1)) := by
  obtain ⟨h1, h2, h3, -⟩ := lieDeriv_entries ξ
  rw [lieMatrix, h1, h2, h3]

end SU2Sphere
