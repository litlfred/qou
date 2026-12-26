import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Alternating.Basic
import MathlibExt.MultilinearValues

/-!
# The Hilbert space of equivariant alternating forms with values in a Hilbert space, step 1 of 6: `continuous_ext`

The overview is in `QOU.Transcendental.MathlibExt.EquivariantForms`.

Archimedean step: T3 `EquivariantForms.continuous_ext`
-/

namespace MathlibExt.EquivariantForms

open Function MultilinearValues

variable {E H β κ : Type*} [AddCommGroup E] [Module ℝ E] [Fintype β]
  (b : Module.Basis β ℝ E) {n : ℕ}

variable [NormedAddCommGroup H] [InnerProductSpace ℝ H]

theorem continuous_ext (v : Fin n → E) :
    Continuous fun F : PiLp 2 fun _ : Fin n → β => H => ext b F v := by
  simp only [ext_apply]
  fun_prop

end MathlibExt.EquivariantForms
