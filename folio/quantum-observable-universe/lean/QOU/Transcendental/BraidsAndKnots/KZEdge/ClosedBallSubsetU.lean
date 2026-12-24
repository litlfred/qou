import QOU.Transcendental.BraidsAndKnots.KZEdge.HasDerivAtFS

/-!
# `KZEdge`, step 9 of 13: `closedBall_subset_U`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 closedBall_subset_U
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem closedBall_subset_U {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1) :
    Metric.closedBall (s : ℂ) (1 / 10) ⊆ U := by
  intro z hz
  have h1 : dist (s : ℂ) (1 / 2) < 1 / 2 := by
    rw [dist_eq_norm, show (s : ℂ) - 1 / 2 = ((s - 1 / 2 : ℝ) : ℂ) by push_cast; ring,
      Complex.norm_real, Real.norm_eq_abs, abs_lt]
    constructor <;> linarith [hs.1, hs.2]
  have h2 := dist_triangle z (s : ℂ) (1 / 2)
  simp only [U, Metric.mem_ball]
  rw [Metric.mem_closedBall] at hz
  linarith

end QOU.KZ.KZEdge
