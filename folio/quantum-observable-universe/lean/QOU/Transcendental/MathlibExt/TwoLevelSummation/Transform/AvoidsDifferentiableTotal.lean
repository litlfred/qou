import QOU.Transcendental.MathlibExt.TwoLevelSummation.Transform.AvoidsDifferentiableMid

/-!
# The sum of the square, for a general kernel: `Avoids.differentiable_total`

A step of `Transform`.

Archimedean step: T2 Avoids.differentiable_total
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem Avoids.differentiable_total (H : L.Avoids) {w : ℂ} (hw : w ∈ L.D) : DifferentiableAt ℂ
    L.total w :=
  (differentiableOn_laplace H.bdd_mid).differentiableAt (L.D_open.mem_nhds hw)

end LaplaceKernel

end MathlibExt.TwoLevel
