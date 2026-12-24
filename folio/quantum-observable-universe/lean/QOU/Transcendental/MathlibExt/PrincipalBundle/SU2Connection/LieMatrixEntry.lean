import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.DEntryEq
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieDerivD
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieMatrixEq

/-!
# The entries of the matrix of a Lie algebra element

Archimedean step: T3 SU2Sphere.lieMatrix_entry
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

/-- The entries of `lieMatrix ξ` are the entries of `u`, differentiated at `1` along `ξ`. -/
theorem lieMatrix_entry (ξ : 𝔤) (i j : Fin 2) : (lieMatrix ξ).1 i j = dEntry 1 i j ξ := by
  obtain ⟨e0, e1, e2, e3⟩ := UqSl2Mod.slMk_entries (lieDeriv (fun u => (toSL2 u).a) ξ)
    (lieDeriv (fun u => (toSL2 u).b) ξ) (lieDeriv (fun u => (toSL2 u).c) ξ)
  fin_cases i <;> fin_cases j
  · exact e0
  · exact e1
  · exact e2
  · exact e3.trans (lieDeriv_d ξ).symm

end SU2Sphere
