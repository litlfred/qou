import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.AvoidsBddMid

/-!
# The two transforms and their difference equations: `laplace_exp`

A step of `Equation`.

Archimedean step: T2 laplace_exp
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem laplace_exp {w : ℂ} (hw : w ∈ L.D) : L.laplace Complex.exp w = Complex.exp w := by
  have := laplace_exp_mul (L := L) (fun _ => 1) w
  rwa [laplace_one (by simpa using L.D_add w hw 1), mul_one,
      funext fun u => mul_one (Complex.exp u)] at this

end MathlibExt.TwoLevel.LaplaceKernel
