import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.KashaevLeSplit

/-!
# `KashaevTailBound`, step 19 of 22: `exp_neg_le_one_div`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 exp_neg_le_one_div
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ## Part 10 — collapsing the below-window region against the peak

`Core.sum_levelProd_below_le` bounds that region by `w·max 1 g_w`, which is
`O(N)` times an ENDPOINT value.  Two facts turn it into `O(1)` times the PEAK:

  * `N² ≤ g_{k*}` (`sq_le_kashaevProd_argmax`), so the `1` costs `g_{k*}/N²`;
  * `g_w ≤ g_{k*}·e^{−x}` with `x = πD(D−1)/(√3N)`, `D = k*−w`
    (`kashaevProd_left_tail`), and `e^{−x} ≤ 1/x`.

`e^{−x} ≤ 1/x` rather than a threshold on `N` is deliberate: it is `x ≤ e^x`,
one line from `Real.add_one_le_exp`, and it keeps the statement free of any
"for `N` large enough". -/

/-- `e^{−x} ≤ 1/x` for `x > 0` — from `x + 1 ≤ e^x`. -/
theorem exp_neg_le_one_div {x : ℝ} (hx : 0 < x) : Real.exp (-x) ≤ 1 / x := by
  rw [Real.exp_neg, ← one_div]
  exact one_div_le_one_div_of_le hx (by linarith [Real.add_one_le_exp x])

end QOU.Knot.FigureEightVolume
