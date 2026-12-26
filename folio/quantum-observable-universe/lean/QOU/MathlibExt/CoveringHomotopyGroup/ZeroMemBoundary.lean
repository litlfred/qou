import QOU.Transcendental.MathlibExt.CoveringHomotopyGroup.ScaleOne

/-!
# CoveringHomotopyGroup: `zero_mem_boundary`

* `zero_mem_boundary`
-/

open Topology unitInterval

variable {N E X : Type*} [TopologicalSpace E] [TopologicalSpace X]

namespace Cube

theorem zero_mem_boundary [Nonempty N] : (0 : I^N) ∈ boundary N :=
  let ⟨i⟩ := ‹Nonempty N›
  ⟨i, Or.inl rfl⟩

end Cube
