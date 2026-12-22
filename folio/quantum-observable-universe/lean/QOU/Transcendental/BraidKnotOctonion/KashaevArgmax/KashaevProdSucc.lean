import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax
import QOU.Transcendental.BraidKnotOctonion.KashaevFactorSigns
import QOU.Core.KashaevLevelProduct

/-!
# `KashaevArgmax`, step 2 of 3: `kashaevProd_succ`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevArgmax` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaevProd_succ
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-! ## Part 2 — the exact ratio of successive terms -/

/-- **`kashaevProd N (k+1) = kashaevProd N k · (2 sin((k+1)π/N))²`.**
The whole argument is this identity plus where `2 sin` crosses `1`. -/
theorem kashaevProd_succ (N k : ℕ) :
    kashaevProd N (k + 1)
      = kashaevProd N k * (2 * Real.sin (((k : ℝ) + 1) * π / N)) ^ 2 := by
  have hcast : ((k + 1 : ℕ) : ℝ) = (k : ℝ) + 1 := by push_cast; ring
  unfold kashaevProd
  rw [Finset.prod_Icc_succ_top (by omega) _, kashaev_factor_eq_sin_sq N (k + 1),
    hcast]


end QOU.Knot.FigureEightVolume
