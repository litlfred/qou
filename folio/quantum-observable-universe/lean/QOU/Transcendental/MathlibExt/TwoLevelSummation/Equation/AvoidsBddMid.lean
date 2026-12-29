import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.AvoidsBddG

/-!
# The two transforms and their difference equations: `Avoids.bdd_mid`

A step of `Equation`.

Archimedean step: T2 Avoids.bdd_mid
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem Avoids.bdd_mid (H : L.Avoids) : L.Bdd L.mid := by
  obtain ⟨M, hM⟩ := H.bdd₂
  have h1 : L.Bdd fun u => (1 - Complex.exp u ^ 2 / Complex.exp L.ℓ)⁻¹ :=
      .of_measurable (by fun_prop) hM
  exact h1.mul H.bdd_G

end MathlibExt.TwoLevel.LaplaceKernel
