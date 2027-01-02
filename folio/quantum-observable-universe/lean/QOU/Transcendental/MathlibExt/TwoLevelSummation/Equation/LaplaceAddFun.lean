import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.LaplaceCongr

/-!
# The two transforms and their difference equations: `laplace_add_fun`

A step of `Equation`.

Archimedean step: T2 laplace_add_fun
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem laplace_add_fun {w : ℂ} (h k : ℂ → ℂ)
    (hh : Integrable (fun s => L.K (L.ω s - w) * h (L.ω s)) μ)
    (hk : Integrable (fun s => L.K (L.ω s - w) * k (L.ω s)) μ) :
    L.laplace (fun u => h u + k u) w = L.laplace h w + L.laplace k w := by
  simp only [LaplaceKernel.laplace, mul_add]
  exact integral_add hh hk

end MathlibExt.TwoLevel.LaplaceKernel
