/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunOfMapSub

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `algebraMap_eq`

Archimedean step: T3 `algebraMap_eq`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

/-- The constants. -/
def constHom : ℂ →+* MeroFun X where
  toFun c := ofMap (fun _ => c) fun _ => MeromorphicAt.const c _
  map_zero' := rfl
  map_one' := rfl
  map_add' _ _ := rfl
  map_mul' _ _ := rfl

noncomputable instance : Algebra ℂ (MeroFun X) := constHom.toAlgebra

theorem algebraMap_eq (c : ℂ) : algebraMap ℂ (MeroFun X) c = ofMap (fun _ => c) fun _ => MeromorphicAt.const c _ := rfl

end MeroFun

end RiemannSurfaceField
