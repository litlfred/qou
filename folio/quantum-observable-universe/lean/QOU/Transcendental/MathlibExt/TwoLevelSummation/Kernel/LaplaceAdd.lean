import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.LaplaceExpMul

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `laplace_add`

A step of `Kernel`.

Archimedean step: T2 laplace_add
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

/-- `σ L = L σ`. -/
theorem laplace_add (h : ℂ → ℂ) (w : ℂ) :
    L.laplace (fun u => h (u + L.ℓ)) w = L.laplace h (w + L.ℓ) := by
  rw [laplace, laplace, ← L.τ_mp.integral_comp' (g := fun s => L.K (L.ω s - (w + L.ℓ)) * h (L.ω s))]
  refine integral_congr_ae (.of_forall fun s => ?_)
  simp only [L.ω_τ]
  congr 2; ring

end LaplaceKernel

end MathlibExt.TwoLevel
