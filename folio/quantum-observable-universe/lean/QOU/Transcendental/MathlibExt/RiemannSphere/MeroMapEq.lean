/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.Points
import QOU.Transcendental.MathlibExt.RiemannSphere.Charts

/-!
# The map to the sphere given by a meromorphic function

A meromorphic function `F` on a compact Riemann surface sends a pole to `∞` and any other point to
the value of `F` there (`meroMap_eq`).

Archimedean step: T3 meroMap_eq
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.RiemannSphere

open Set Topology Filter CompactSurface
open scoped Manifold

universe u

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- The map to the sphere given by a meromorphic function. -/
noncomputable def meroMap (F : Mero X) (x : X) : Sphere :=
  if ord x F < 0 then infinity else ofPlane (regular F x)

/-- The map sends a pole to `∞` and any other point to the value there. -/
theorem meroMap_eq (F : Mero X) (x : X) : (ord x F < 0 → meroMap F x = infinity) ∧
    (0 ≤ ord x F → meroMap F x = ofPlane (regular F x)) :=
  ⟨fun h => if_pos h, fun h => if_neg (not_lt.2 h)⟩

end MathlibExt.RiemannSphere
