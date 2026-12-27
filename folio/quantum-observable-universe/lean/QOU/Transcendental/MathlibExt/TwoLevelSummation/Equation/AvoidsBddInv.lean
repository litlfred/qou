import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.LaplaceConstMul

/-!
# The two transforms and their difference equations: `Avoids.bdd_inv`

A step of `Equation`.

Archimedean step: T2 Avoids.bdd_inv
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem Avoids.bdd_inv (H : L.Avoids) : L.Bdd fun u => (1 - Complex.exp u)⁻¹ := by
  obtain ⟨M, hM⟩ := H.bdd₁
  exact .of_measurable (by fun_prop) hM

end MathlibExt.TwoLevel.LaplaceKernel
