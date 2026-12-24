import MathlibExt.HomotopyGroupFunctor
import Mathlib.Topology.Homotopy.Lifting

/-!
# CoveringHomotopyGroup: `continuous_unitInterval_mul`

* `continuous_unitInterval_mul`

Archimedean step: T3 `continuous_unitInterval_mul`
-/

open Topology unitInterval

variable {N E X : Type*} [TopologicalSpace E] [TopologicalSpace X]

theorem continuous_unitInterval_mul {A : Type*} [TopologicalSpace A] {f g : A → I}
    (hf : Continuous f) (hg : Continuous g) : Continuous fun a => f a * g a :=
  Continuous.subtype_mk ((continuous_subtype_val.comp hf).mul (continuous_subtype_val.comp hg)) _
