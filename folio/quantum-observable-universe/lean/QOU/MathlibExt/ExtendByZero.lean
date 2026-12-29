import Mathlib.Algebra.Notation.Indicator
import Mathlib.Topology.OpenPartialHomeomorph.Basic
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Topology.OpenPartialHomeomorph.IsImage

/-!
# Extension by zero of a function in a chart

For a chart `e` of `X` with values in `H` and a function `φ` on `H`, `ext e φ` is `φ ∘ e` on the
source of `e` and `0` outside. No structure on the values is used except `0`.
-/

set_option autoImplicit false

open Set

namespace CompactSurface

variable {X H M : Type*} [TopologicalSpace X] [TopologicalSpace H] [Zero M]

/-- `φ ∘ e`, extended by `0`. -/
noncomputable def ext (e : OpenPartialHomeomorph X H) (φ : H → M) : X → M :=
  e.source.indicator fun x => φ (e x)

theorem ext_of_mem {e : OpenPartialHomeomorph X H} {φ : H → M} {x : X} (hx : x ∈ e.source) :
    ext e φ x = φ (e x) := indicator_of_mem hx _

theorem ext_of_notMem {e : OpenPartialHomeomorph X H} {φ : H → M} {x : X} (hx : x ∉ e.source) :
    ext e φ x = 0 := indicator_of_notMem hx _

end CompactSurface
