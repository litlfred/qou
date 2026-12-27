import QOU.Transcendental.MathlibExt.TwoLevelSummation.Transform.AvoidsDifferentiableTotal

/-!
# The sum of the square, for a general kernel: `Avoids.total_asymptotic`

A step of `Transform`.

Archimedean step: T2 Avoids.total_asymptotic
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem Avoids.total_asymptotic (H : L.Avoids) (N : ℕ) : ∃ B : ℝ, 0 ≤ B ∧ ∀ w ∈ L.D,
    ‖L.total w - ∑ m ∈ range N, PowerSeries.coeff m (eulerSeries (Complex.exp L.ℓ ^ 2) ^ 2) *
      Complex.exp w ^ m‖ ≤ B * L.kernelNorm w * ‖Complex.exp w‖ ^ N := by
  obtain ⟨B, hB⟩ := H.total_expansion N
  refine ⟨|B|, abs_nonneg _, fun w hw => ?_⟩
  have h := hB w hw
  simp only [midCoeff_eq (Complex.exp_ne_zero L.ℓ)] at h
  refine h.trans ?_
  have := kernelNorm_nonneg (L := L) w
  gcongr
  exact le_abs_self B

end LaplaceKernel

end MathlibExt.TwoLevel
