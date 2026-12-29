import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.AvoidsBddCay

/-!
# The two transforms and their difference equations: `Avoids.bdd_G`

A step of `Equation`.

Archimedean step: T2 Avoids.bdd_G
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

variable (L) in
/-- `G = L((1 + ξ)/(1 - ξ))`, the first sum. -/
noncomputable def G : ℂ → ℂ := L.laplace cay

variable (L) in
/-- The continuation of the first transform. -/
noncomputable def mid (u : ℂ) : ℂ := (1 - Complex.exp u ^ 2 / Complex.exp L.ℓ)⁻¹ * L.G u

variable (L) in
/-- The sum. -/
noncomputable def total : ℂ → ℂ := L.laplace L.mid

theorem Avoids.bdd_G (H : L.Avoids) : L.Bdd L.G := by simpa [G] using H.bdd_cay.laplace 0

end MathlibExt.TwoLevel.LaplaceKernel
