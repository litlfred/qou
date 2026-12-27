import QOU.Transcendental.MathlibExt.TwoLevelSummation.Transform.AvoidsTotalEq

/-!
# The sum of the square, for a general kernel: `Avoids.differentiable_mid`

A step of `Transform`.

Archimedean step: T2 Avoids.differentiable_mid
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem Avoids.differentiable_mid (H : L.Avoids) {w : ℂ} (hw : w ∈ L.D)
    (h : Complex.exp w ^ 2 ≠ Complex.exp L.ℓ) : DifferentiableAt ℂ L.mid w := by
  have h1 : DifferentiableAt ℂ L.G w :=
      (differentiableOn_laplace H.bdd_cay).differentiableAt (L.D_open.mem_nhds hw)
  have h2 : 1 - Complex.exp w ^ 2 / Complex.exp L.ℓ ≠ 0 := fun h0 => h
    ((div_eq_one_iff_eq (Complex.exp_ne_zero _)).1 (sub_eq_zero.1 h0).symm)
  have h3 : DifferentiableAt ℂ (fun u => 1 - Complex.exp u ^ 2 / Complex.exp L.ℓ) w := by fun_prop
  unfold mid
  exact (h3.inv h2).mul h1

end LaplaceKernel

end MathlibExt.TwoLevel
