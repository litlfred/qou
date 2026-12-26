import QOU.Transcendental.MathlibExt.ReebFlow.Simulation.BaseEq

/-!
# Simulation, step 5 of 8: `over_injective`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Simulation.CodeInjective`.

Archimedean step: T3 over_injective
-/

set_option autoImplicit false

open Set Turing Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.ReebSphere MathlibExt.ReversibleTape MathlibExt.TapeBlocks

theorem over_injective {x y x' y' : ℝ} (h : over x y = over x' y') : x = x' ∧ y = y' := by
  have := congrArg Prod.fst h
  exact ⟨congrArg re this, congrArg im this⟩

end MathlibExt.SliceFlow

end
