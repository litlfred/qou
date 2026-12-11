import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant.WhiteheadDenEqSqrt

/-!
# `log_whiteheadDen_eq`

One link of `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant`:
WhiteheadSharpConstant.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 log_whiteheadDen_eq
-/
namespace QOU.Knot.FigureEightVolume

open Real

/-- The term-log identity with the exact constant:
`log S_{M,k} = 2·(s_{k+M} − s_k) − ½·log N`, `N = 2M + 1`. -/
theorem log_whiteheadDen_eq (M : ℕ) :
    Real.log (whiteheadDen (2 * M + 1) M) = Real.log ((2 * M + 1 : ℕ) : ℝ) / 2 := by
  rw [whiteheadDen_eq_sqrt, Real.log_sqrt (by positivity)]

/-! ## The `U_q(su₂)` form: each term is `√N` times a squared quantum binomial -/

end QOU.Knot.FigureEightVolume
