import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.BddLaplace

/-!
# The two transforms and their difference equations: `laplace_congr`

A step of `Equation`.

Archimedean step: T2 laplace_congr
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem laplace_congr {h k : ℂ → ℂ} (e : ∀ s, h (L.ω s) = k (L.ω s)) (w : ℂ) : L.laplace h w =
    L.laplace k w := by
  simp only [LaplaceKernel.laplace, e]

end MathlibExt.TwoLevel.LaplaceKernel
