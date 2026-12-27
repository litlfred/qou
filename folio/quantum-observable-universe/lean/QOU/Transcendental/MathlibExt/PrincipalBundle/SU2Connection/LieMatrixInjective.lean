import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieMatrixEq
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieRowInjective

/-!
# The matrix determines the element of the Lie algebra

Archimedean step: T3 SU2Sphere.lieMatrix_injective
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem lieMatrix_injective : Function.Injective lieMatrix := by
  intro ξ η h
  rw [lieMatrix_eq, lieMatrix_eq] at h
  obtain ⟨h1, h2, -⟩ := UqSl2Mod.slMk_inj h
  refine lieRow_injective ?_
  ext i
  fin_cases i
  · exact h1
  · exact h2

end SU2Sphere
