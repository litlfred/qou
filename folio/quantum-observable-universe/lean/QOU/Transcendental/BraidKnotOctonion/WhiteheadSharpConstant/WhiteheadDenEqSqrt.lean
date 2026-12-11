import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant.WhiteheadDenSq

/-!
# `whiteheadDen_eq_sqrt`

One link of `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant`:
WhiteheadSharpConstant.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 whiteheadDen_eq_sqrt
-/
namespace QOU.Knot.FigureEightVolume

open Real

/-- **The half-product is `√N`.** For `N = 2M + 1`,
`∏_{j=1}^{M} 2 sin(jπ/N) = √N`: the Whitehead-chain denominator is exact. -/
theorem whiteheadDen_eq_sqrt (M : ℕ) :
    whiteheadDen (2 * M + 1) M = Real.sqrt ((2 * M + 1 : ℕ) : ℝ) := by
  have hpos := whiteheadDen_pos (N := 2 * M + 1) (M := M) (by omega)
  rw [← whiteheadDen_sq M, Real.sqrt_sq hpos.le]

end QOU.Knot.FigureEightVolume
