import Mathlib.Algebra.Order.Archimedean.Basic
import QOU.Core.CutLimit
import Mathlib.Tactic
import Mathlib.Data.Real.Basic

/-!
# Inverse-square series as located cuts, with an explicit rate

**Algebraic part, moved out of `QOU.Transcendental.Core.InvSquareSeriesLocatedCut`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Owner rulings 2026-11-27 (one non-constructive axiom, Lawvere `coev = 0`) and
2026-11-30 ("push coev": no theorem takes `[Coev E]`; locatedness comes from an
explicit rate). Strangler step of brief S-CV, drained by
`scripts/coev-routing-audit.py`.

A `tsum` is a limit whose existence is not witnessed. For a series dominated by
`1/(k+1)²` the limit is replaced by its cut, with a rate:

* `abs_partial_sub_tsum_le`: `|∑_{k<n} f k − ∑' k, f k| ≤ 2/(n+1)`, from
  `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)` telescoping;
* `convergesTo_tsum_of_abs_le_inv_sq`: the sequence cut of the partial sums is
  located and contains the sum (`QOU.Core.CutLimit.ConvergesTo`); the modulus is
  `N > 2/ε` (`convergesTo_of_rate`).

Applied to three transcendental quantities of the corpus:

* the Clausen function `Cl₂ θ` (`ClausenFunctionMathlibFiller.Cl_2`), for every `θ`; Catalan's
  `G = Cl₂(π/2)` and `Cl₂(π/3)` inherit the rate;
* the dilogarithm `Li₂ x` (`QOU.QPochhammer.LiTwo`) on its closed disc `|x| ≤ 1`;
* Catalan's constant `G = ∑ (−1)ⁿ/(2n+1)²` (`QOU.Knot.WhiteheadVC.catalanG`,
  and its copy `QOU.Transcendental.Volumes.catalanConstant`);
* `Cl₂(π/3)` as `QOU.Transcendental.Volumes.clausenPiThird`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

section Rate

end Rate

/-- `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)`: the telescoping majorant. -/
theorem inv_sq_le_telescope (k : ℝ) (hk : 0 ≤ k) :
    1 / (k + 1) ^ 2 ≤ 2 / (k + 1) - 2 / (k + 2) := by
  have h1 : 0 < k + 1 := by linarith
  have h2 : 0 < k + 2 := by linarith
  rw [div_sub_div _ _ h1.ne' h2.ne', div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith

section General

variable {f : ℕ → ℝ} (hf : ∀ k : ℕ, |f k| ≤ 1 / ((k : ℝ) + 1) ^ 2)

end General

/-! ### The Clausen function `Cl₂` -/

/-! ### The dilogarithm `Li₂` on its closed disc -/

theorem abs_liTwoTerm_le {x : ℝ} (hx : |x| ≤ 1) (k : ℕ) :
    |x ^ (k + 1) / ((k : ℝ) + 1) ^ 2| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hk, abs_pow]
  gcongr
  exact pow_le_one₀ (abs_nonneg x) hx

/-! ### Catalan's constant `G = ∑ (−1)ⁿ/(2n+1)²` -/

theorem abs_catalanTerm_le (k : ℕ) :
    |(-1 : ℝ) ^ k / (2 * k + 1) ^ 2| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk : (0 : ℝ) < (2 * (k : ℝ) + 1) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hk, abs_pow, abs_neg, abs_one, one_pow]
  gcongr
  linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]

end QOU.Transcendental.InvSquareSeriesLocatedCut
