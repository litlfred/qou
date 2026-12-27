import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.IntegrableKMul

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`: `norm_laplace_le`

A step of `Kernel`.

Archimedean step: T2 norm_laplace_le
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

theorem norm_laplace_le {w : ℂ} (hw : w ∈ L.D) {h : ℂ → ℂ} {C : ℝ} (hC : ∀ s, ‖h (L.ω s)‖ ≤ C) :
    ‖L.laplace h w‖ ≤ L.kernelNorm w * C := by
  have hi : Integrable (fun s => L.K (L.ω s - w)) μ := by
    have := integrable_K_mul hw (L := L) (h := fun _ => 1) ⟨aestronglyMeasurable_const, ‖(1 : ℂ)‖,
        fun _ => le_rfl⟩
    simpa only [mul_one] using this
  refine (norm_integral_le_of_norm_le (hi.norm.mul_const C)
    (.of_forall fun s => ?_)).trans_eq (integral_mul_const _ _)
  rw [norm_mul]
  exact mul_le_mul_of_nonneg_left (hC s) (norm_nonneg _)

end LaplaceKernel

end MathlibExt.TwoLevel
