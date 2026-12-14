import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.LeSumKashaevProd

/-!
# `KashaevTailBound`, step 17 of 22: `le_kashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 le_kashaev
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ### The same two statements, phrased for `⟨4₁⟩_N`

`kashaev N` equals `∑ k ∈ Finset.range N, kashaevProd N k` (`kashaev_eq_sum`; since
bean qou-28qh it is defined from the Habiro element `figureEight`), so these
are the two theorems above with a one-line rewrite — but they are the ones to cite,
because they say "the Kashaev invariant" rather than "a sum". -/

/-- `⟨4₁⟩_N ≥ e^{−1}·m·g_{k*}` when `√3πm² ≤ N`. -/
theorem le_kashaev {N m : ℕ} (hN : 6 ≤ N) (hm : m ≤ 5 * N / 6)
    (hsq : Real.sqrt 3 * π * (m : ℝ) ^ 2 ≤ N) :
    kashaevProd N (5 * N / 6) * ((m : ℝ) * Real.exp (-1)) ≤ kashaev N := by
  rw [kashaev_eq_sum]; exact le_sum_kashaevProd hN hm hsq

end QOU.Knot.FigureEightVolume
