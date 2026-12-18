import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Data.Real.Sqrt
import QOU.Core.GeometricDepletion

/-!
# GeometricDepletion: the archimedean step

The algebraic part of this module lives in `QOU.Core.GeometricDepletion` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `abs_depletionKernel_le_unit` and the Euclidean norm `euclidNorm` (`Real.sqrt`). The bounds it rests on (`dot_sq_le`, …, `depletionKernel_sq_le_unit_add`) hold over any strictly ordered commutative ring and live in Core.

Archimedean step: T2 abs_depletionKernel_le_unit
-/
namespace QOU.FluidDynamics.GeometricDepletion

open Matrix

section Real

/-- Euclidean norm on `Fin 3 → ℝ` (the ambient `‖·‖` on this type is the sup
norm, so the Euclidean one is written out). -/
noncomputable def euclidNorm (v : Fin 3 → ℝ) : ℝ := Real.sqrt (v ⬝ᵥ v)

/-- **Pointwise geometric depletion.** For unit vectors,
`|D(e₁, e₂, e₃)| ≤ min(‖e₃ - e₂‖, ‖e₃ + e₂‖)` in the Euclidean norm. This is
the kernel-level reason a direction field that is Lipschitz *as a line field*
depletes vortex stretching. -/
theorem abs_depletionKernel_le_unit (e₁ e₂ e₃ : Fin 3 → ℝ)
    (h₁ : e₁ ⬝ᵥ e₁ = 1) (h₂ : e₂ ⬝ᵥ e₂ = 1) (h₃ : e₃ ⬝ᵥ e₃ = 1) :
    |depletionKernel e₁ e₂ e₃| ≤ min (euclidNorm (e₃ - e₂)) (euclidNorm (e₃ + e₂)) :=
  le_min (Real.abs_le_sqrt (depletionKernel_sq_le_unit_sub e₁ e₂ e₃ h₁ h₂ h₃))
    (Real.abs_le_sqrt (depletionKernel_sq_le_unit_add e₁ e₂ e₃ h₁ h₂ h₃))

end Real

end QOU.FluidDynamics.GeometricDepletion
