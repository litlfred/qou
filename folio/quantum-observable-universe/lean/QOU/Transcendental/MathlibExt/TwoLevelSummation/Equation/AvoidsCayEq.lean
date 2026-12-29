import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.AvoidsBddInv

/-!
# The two transforms and their difference equations: `Avoids.cay_eq`

A step of `Equation`.

Archimedean step: T2 Avoids.cay_eq
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem Avoids.cay_eq (H : L.Avoids) (s : S) : cay (L.ω s) = -1 + 2 *
    (1 - Complex.exp (L.ω s))⁻¹ := by
  have := H.ne₁ s
  rw [cay]; field_simp; ring

end MathlibExt.TwoLevel.LaplaceKernel
