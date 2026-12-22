import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax.KashaevProdSucc
import QOU.Transcendental.BraidKnotOctonion.KashaevFactorSigns
import QOU.Core.KashaevLevelProduct

/-!
# `KashaevArgmax`, step 3 of 3: `kashaevProd_le_argmax`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevArgmax` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaevProd_le_argmax
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-! ## Part 3 — the factor signs, and the algebra in Core

Everything from here on is the algebra of `QOU.Core.KashaevLevelProduct` (monotone runs
and the down–up–down argmax of a product of non-negative factors), applied to the factor
`y_j = 2 − 2cos(2πj/N) = (2 sin(jπ/N))²`. The one analytic input is
`kashaevFactor_signs` (in `KashaevFactorSigns`): where `2 sin(jπ/N)` crosses `1`.

The rising and falling runs are `levelProd_le_of_rising` / `levelProd_le_of_falling` in
Core, applied to `kashaevFactor N`. The Real-number wrappers that used to sit here
(`kashaevProd_le_succ`, `kashaevProd_le_of_rising`, …) were retired to the Recycle Bin on
2026-12-04 (owner card, fsh-guts `retired-lean/kashaev-strangler-2026-12-04`). -/

/-! ## Part 4 — the argmax -/

/-- **The largest Kashaev term is at `k = ⌊5N/6⌋`** — the discrete saddle, an instance
of the down–up–down argmax `QOU.Core.KashaevLevelProduct.levelProd_le_argmax` with
`n₁ = ⌊N/6⌋`. -/
theorem kashaevProd_le_argmax {N k : ℕ} (hN : 6 ≤ N) (hkN : k < N) :
    kashaevProd N k ≤ kashaevProd N (5 * N / 6) := by
  have hN0 : N ≠ 0 := by omega
  have hdiv5 := Nat.div_add_mod (5 * N) 6
  have hmod5 : 5 * N % 6 < 6 := Nat.mod_lt _ (by norm_num)
  have hdiv1 := Nat.div_add_mod N 6
  have hmod1 : N % 6 < 6 := Nat.mod_lt _ (by norm_num)
  have hend : 1 ≤ kashaevProd N (N - 1) := by
    rw [kashaevProd_endpoint hN0]
    have : (1 : ℝ) ≤ N := by exact_mod_cast (by omega : 1 ≤ N)
    nlinarith
  exact QOU.Core.KashaevLevelProduct.levelProd_le_argmax (fun j => (kashaevFactor_signs hN0 j).1)
    (n₁ := N / 6) (by omega)
    (fun j _ hj => ((kashaevFactor_signs hN0 j).2 (by omega)).1 (by omega))
    (fun j hj1 hj2 => ((kashaevFactor_signs hN0 j).2 (by omega)).2.1 (by omega) (by omega))
    (fun j hj1 hj2 => ((kashaevFactor_signs hN0 j).2 (by omega)).2.2 (by omega))
    hend hkN


end QOU.Knot.FigureEightVolume
