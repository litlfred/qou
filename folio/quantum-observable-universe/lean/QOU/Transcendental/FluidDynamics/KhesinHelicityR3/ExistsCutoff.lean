import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.HasFDerivAtDot

/-!
# `KhesinHelicityR3`: `exists_cutoff`

A cut-off on `ℝ³`, as a product of three bump functions on `ℝ`. The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 exists_cutoff
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory

/-- A `C²` cut-off on `ℝ³`: compactly supported and equal to `1` on a ball. -/
theorem exists_cutoff {R : ℝ} (hR : 0 < R) : ∃ χ : E3 → ℝ, ContDiff ℝ 2 χ ∧ HasCompactSupport χ ∧
    ∀ y ∈ Metric.ball (0 : E3) R, χ y = 1 := by
  let b : ContDiffBump (0 : ℝ) := ⟨R, R + 1, hR, by linarith⟩
  refine ⟨fun y => ∏ i, b (y i), contDiff_prod fun i _ => b.contDiff.comp (contDiff_apply ℝ ℝ i),
    HasCompactSupport.intro (isCompact_closedBall (0 : E3) (R + 1)) fun y hy => ?_, fun y hy => ?_⟩
  · rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg (by linarith)] at hy
    push_neg at hy
    obtain ⟨i, hi⟩ := hy
    exact Finset.prod_eq_zero (Finset.mem_univ i) (b.zero_of_le_dist (by simpa using hi.le))
  · refine Finset.prod_eq_one fun i _ => b.one_of_mem_closedBall ?_
    rw [mem_closedBall_zero_iff]
    exact (norm_le_pi_norm y i).trans (mem_ball_zero_iff.mp hy).le

end QOU.FluidDynamics.KhesinHelicityR3
