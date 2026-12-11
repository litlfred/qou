import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant.LogWhiteheadDenEq

/-!
# `whiteheadTerm_eq_sqrt_mul_qbinom_sq`

One link of `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant`:
WhiteheadSharpConstant.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 whiteheadTerm_eq_sqrt_mul_qbinom_sq
-/
namespace QOU.Knot.FigureEightVolume

open Real

/-- The quantum binomial `[k+M choose M]_q` at `q = e^{iπ/N}`, written with the
balanced quantum integers `[j] = sin(jπ/N)/sin(π/N)`; the common factor
`2 sin(π/N)` cancels in the ratio, leaving
`∏_{j=k+1}^{k+M} 2 sin(jπ/N) / ∏_{j=1}^{M} 2 sin(jπ/N)`. -/
noncomputable def whiteheadQBinom (N M k : ℕ) : ℝ :=
  (∏ j ∈ Finset.Icc (k + 1) (k + M), (2 * Real.sin ((j : ℝ) * (π / N))))
    / whiteheadDen N M

/-- **Exact `U_q(su₂)` form of the Whitehead term.** For `N = 2M + 1`,
`S_{M,k} = √N · [k+M choose M]_q²` at `q = e^{iπ/N}`, so
`P_M = √N · Σ_{k=0}^{M} [k+M choose M]_q²`. -/
theorem whiteheadTerm_eq_sqrt_mul_qbinom_sq (M k : ℕ) :
    whiteheadTerm (2 * M + 1) M k
      = Real.sqrt ((2 * M + 1 : ℕ) : ℝ) * whiteheadQBinom (2 * M + 1) M k ^ 2 := by
  have hD := whiteheadDen_eq_sqrt M
  unfold whiteheadTerm whiteheadNum whiteheadQBinom
  rw [Finset.prod_pow, hD]
  set P := ∏ j ∈ Finset.Icc (k + 1) (k + M), (2 * Real.sin ((j : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))))
  set r := Real.sqrt ((2 * M + 1 : ℕ) : ℝ) with hr
  have hrpos : 0 < r := Real.sqrt_pos.mpr (by positivity)
  field_simp

end QOU.Knot.FigureEightVolume
