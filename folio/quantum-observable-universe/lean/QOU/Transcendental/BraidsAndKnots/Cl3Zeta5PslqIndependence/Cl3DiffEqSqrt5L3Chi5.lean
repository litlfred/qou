import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence.SummableCubeBound
import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence

/-!
# `Cl3Zeta5PslqIndependence`, step 7 of 7: `cl3_diff_eq_sqrt5_L3_chi5`

Split from `QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 cl3_diff_eq_sqrt5_L3_chi5
-/

namespace QOU.BraidKnot.Cl3Zeta5PslqIndependence

open Real

/-- **The difference is `(√5/2)·L(3, χ₅)`** ([`prop:cl3-zeta5-pslq-independence`],
the structural half).

    Cl₃(2π/5) − Cl₃(4π/5) = (√5/2) · Σ_{n≥1} χ₅(n)/n³. -/
theorem cl3_diff_eq_sqrt5_L3_chi5 :
    clausenCos3 (2 * π / 5) - clausenCos3 (4 * π / 5)
      = Real.sqrt 5 / 2 * ∑' n : ℕ, chi5 (n + 1) / ((n : ℝ) + 1) ^ 3 := by
  unfold clausenCos3
  have hs : ∀ θ : ℝ, Summable (fun n : ℕ => Real.cos ((n + 1 : ℝ) * θ) / ((n : ℝ) + 1) ^ 3) :=
    fun θ => summable_cube_bound _ fun n => Real.abs_cos_le_one _
  rw [← (hs _).tsum_sub (hs _), ← tsum_mul_left]
  refine tsum_congr fun n => ?_
  have h := cos_diff_eq_chi5 (n + 1)
  push_cast at h
  rw [← sub_div, h, mul_div_assoc]

/-! ### Removed 2026-08-30 — self-assuming projections

- `pslq_independence` — body was `ctx.claim_pslq_independence`: the conclusion was the projected
  field verbatim, so the declaration restated its own hypothesis.

**Why removal.** The content is not lost: it stays in the class field each
declaration projected, which asserts the same proposition under the same
hypotheses. Only the restatement goes. That is the disposition the vacuity
ledger records for this category — *"drop the pseudo-theorem and project the
field at use sites"* — and there were no use sites: each had **zero references
anywhere in the corpus**, including in this file. A caller wanting the fact
writes the projection directly, which is what the removed body did.
Bean `qou-z9ws`.
-/

/-- **`conj:bring-trilog-depth-3-witness`, typed on the analytic objects.**
    The `ζ₅` orbit sum of `Cl₃` is `−(24/25) ζ(3)`, with `Cl₃ = clausenCos3`
    and `ζ(3)` Mathlib's `riemannZeta 3`. Open in Lean; the predicate and its
    two-sided witnesses are `QOU.BraidKnot.Cl3OrbitSumIs` and its lemmas. -/
def BringTrilogDepth3Statement : Prop :=
  QOU.BraidKnot.Cl3OrbitSumIs (fun N k => clausenCos3 (2 * π * k / N)) (riemannZeta 3).re 5
    (-(24 / 25))

end QOU.BraidKnot.Cl3Zeta5PslqIndependence
