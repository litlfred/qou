/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunOfMapDiv
import QOU.MathlibExt.FunctionPoints.Basic
import Mathlib.Geometry.Manifold.Complex

set_option autoImplicit false

/-!
# Orders of meromorphic functions on a compact Riemann surface: `mero_const`

Archimedean step: T3 `mero_const`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem mero_const (c : ℂ) (p : X) : MeroAt (fun _ => c) p := MeromorphicAt.const c _

end RiemannSurfaceField
