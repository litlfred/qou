import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.EntryEq
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.MDiffRow

/-!
# The matrix entries are differentiable

Archimedean step: T3 SU2Sphere.mdiff_entry
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem mdiff_entry (i j : Fin 2) :
    MDifferentiable (𝓡 3) 𝓘(ℝ, ℂ) fun h : SU₂ => h.1 i j := fun u => by
  rw [funext fun h : SU₂ => entry_eq h i j]
  exact (entryMap i j).mdifferentiableAt.comp u (mdiff_row u)

end SU2Sphere
