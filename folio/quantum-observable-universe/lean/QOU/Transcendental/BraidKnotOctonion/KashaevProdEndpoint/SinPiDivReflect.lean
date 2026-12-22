import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint.SumLogTwoSinEndpoint
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct

/-!
# `KashaevProdEndpoint`, step 4 of 5: `sin_pi_div_reflect`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sin_pi_div_reflect
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- The single-factor reflection `sin((N−i)π/N) = sin(iπ/N)`, from
`sin(π − x) = sin x`. -/
theorem sin_pi_div_reflect {N i : ℕ} (hi : i ≤ N) (hN : N ≠ 0) :
    Real.sin ((((N - i : ℕ) : ℝ)) * π / N) = Real.sin ((i : ℝ) * π / N) := by
  have hNR : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN
  have harg : (((N - i : ℕ) : ℝ)) * π / N = π - (i : ℝ) * π / N := by
    rw [Nat.cast_sub hi]
    field_simp
  rw [harg, Real.sin_pi_sub]


end QOU.Knot.FigureEightVolume
