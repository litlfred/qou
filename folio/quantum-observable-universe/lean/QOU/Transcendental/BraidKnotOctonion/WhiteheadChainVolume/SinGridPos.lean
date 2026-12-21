import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol
import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds

/-!
# `WhiteheadChainVolume`, step 1 of 14: `sin_grid_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T3 sin_grid_pos
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- Numerator of `S_{M,k}`: `∏_{j=k+1}^{k+M} (2 sin(jπ/N))²`. -/
noncomputable def whiteheadNum (N M k : ℕ) : ℝ :=
  ∏ j ∈ Finset.Icc (k + 1) (k + M), (2 * Real.sin ((j : ℝ) * (π / N))) ^ 2

/-- Denominator of `S_{M,k}`: `∏_{j=1}^{M} 2 sin(jπ/N)`. -/
noncomputable def whiteheadDen (N M : ℕ) : ℝ :=
  ∏ j ∈ Finset.Icc 1 M, (2 * Real.sin ((j : ℝ) * (π / N)))

/-- One term of the Whitehead-chain Kashaev sum:
    `S_{M,k} = ∏_{j=1}^{M} 2 sin²((k+j)π/N)/sin(jπ/N)` (vdV Lemma 1),
    written as the reindexed quotient of `2 sin` products. -/
noncomputable def whiteheadTerm (N M k : ℕ) : ℝ :=
  whiteheadNum N M k / whiteheadDen N M

/-- The Whitehead-chain positive sum `P_M = Σ_{k=0}^{M} S_{M,k}` at
    `N = 2M+1` (the `N` parameter is kept general; the chain instance takes
    `N = 2M+1`).  By vdV Lemma 1 the invariant modulus is
    `|J_N(W_{a,b,c,d})| = N^b · P_M^{c+d}` for `b ≥ 2`, `N = 2M+1`. -/
noncomputable def whiteheadKashaev (N M : ℕ) : ℝ :=
  ∑ k ∈ Finset.range (M + 1), whiteheadTerm N M k

/-- Interior grid sines are positive: `0 < sin(jπ/N)` for `1 ≤ j ≤ N−1`. -/
theorem sin_grid_pos {N j : ℕ} (hj1 : 1 ≤ j) (hjN : j ≤ N - 1) :
    0 < Real.sin ((j : ℝ) * (π / N)) := by
  have hN2 : 2 ≤ N := by omega
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hj1' : (1:ℝ) ≤ (j:ℝ) := by exact_mod_cast hj1
  have hjN' : (j:ℝ) < (N:ℝ) := by exact_mod_cast (by omega : j < N)
  have hh : (0:ℝ) < π / N := by positivity
  have hfield : (N:ℝ) * (π / N) = π := by field_simp
  apply Real.sin_pos_of_pos_of_lt_pi
  · nlinarith
  · nlinarith

end QOU.Knot.FigureEightVolume
