import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.LogTwoSinTaylor

/-!
# `WhiteheadWindowTaylor`, step 3 of 16: `Gs_succ`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T1 Gs_succ
-/

namespace QOU.Knot.WhiteheadInner
open Real

open QOU.Knot.FigureEightVolume

/-- The grid log-sine `g(t) = log(2 sin(tπ/N))`. -/
noncomputable def lg (N : ℕ) (t : ℝ) : ℝ := Real.log (2 * Real.sin (t * (π / N)))

/-- Partial sums `G(K) = Σ_{j=1}^K g(j)`. -/
noncomputable def Gs (N K : ℕ) : ℝ := ∑ j ∈ Finset.Icc 1 K, lg N (j : ℝ)

theorem Gs_succ (N K : ℕ) : Gs N (K + 1) = Gs N K + lg N ((K + 1 : ℕ) : ℝ) := by
  unfold Gs
  rw [Finset.sum_Icc_succ_top (by omega : 1 ≤ K + 1)]

end QOU.Knot.WhiteheadInner
