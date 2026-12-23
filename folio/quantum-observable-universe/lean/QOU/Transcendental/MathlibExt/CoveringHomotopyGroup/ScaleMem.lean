import QOU.MathlibExt.CoveringHomotopyGroup.ZeroMemBoundary

/-!
# CoveringHomotopyGroup: `scale_mem`

* `scale_mem`

Archimedean step: T3 `scale_mem`
-/

open Topology unitInterval

variable {N E X : Type*} [TopologicalSpace E] [TopologicalSpace X]

namespace Cube

theorem scale_mem {y : I^N} {i : N} (h : y i = 0) (t : I) : scale y t ∈ boundary N :=
  ⟨i, Or.inl ((congrArg (t * ·) h).trans (mul_zero t))⟩

end Cube
