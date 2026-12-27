import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieDerivEntries
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.ReLieRow

/-!
# The Lie algebra of `SU(2)` is traceless

Archimedean step: T3 SU2Sphere.lieDeriv_d
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

/-- The fourth entry of `u`, differentiated at `1`, is the one that makes the trace zero. -/
theorem lieDeriv_d (ξ : 𝔤) :
    lieDeriv (fun u => (toSL2 u).d) ξ = -lieDeriv (fun u => (toSL2 u).a) ξ := by
  obtain ⟨h1, -, -, h4⟩ := lieDeriv_entries ξ
  rw [h1, h4]
  exact Complex.ext (by simp [re_lieRow]) (by simp)

end SU2Sphere
