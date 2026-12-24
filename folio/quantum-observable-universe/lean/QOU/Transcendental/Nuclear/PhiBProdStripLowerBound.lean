import QOU.Transcendental.Nuclear.PhiBProdStripBound
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Topology.Algebra.InfiniteSum.Field

/-!
# `phiBProd` denominator lower bound ⇒ unconditional strip bound (growth epic, brick G2 + G3)

Route-B brick **G2** of the Faddeev growth-estimate epic (`qou-mz4f`): the denominator
product's **lower** bound, the one genuine estimate the scoping doc flagged. Combined with
G1 (`PhiBProdStripBound`, merged) it discharges the `δ` hypothesis of the conditional G3,
giving the **unconditional** `phiBProd` strip bound.

* `norm_tprod_one_add_ge` (general): `exp(∑' log(1 − ‖gₖ‖)) ≤ ‖∏' (1 + gₖ)‖` when every
  `‖gₖ‖ < 1` — from `‖1 + g‖ ≥ 1 − ‖g‖ > 0`, `log` monotone, and `∏‖·‖ = exp(∑ log‖·‖)`.
* **G2** — `norm_tprod_denFactor_ge`: the denominator lower bound, valid where every
  `‖denFactorₖ − 1‖ < 1` (deep-strip regime, e.g. large `Im z` in the dual direction).
* **G3 unconditional** — `norm_phiBProd_le`: `‖phiBProd b z‖ ≤ exp(∑' ‖numFactorₖ − 1‖) ·
  exp(−∑' log(1 − ‖denFactorₖ − 1‖))`, with **no carried `δ` hypothesis** — the denominator
  lower bound supplies it internally.

Verified `lean`-direct against the pinned Mathlib `Log.Summable` + `InfiniteSum.Field`
cones + `PhiBProd`. Sorry-free.

-- Ref: [leitner2026] docs/workplans/2026-07-26-faddeev-growth-estimate-epic-scope.md

Archimedean step: T3 `norm_tprod_one_add_ge`. The remaining 3 statement(s) of this file are one per module in the `PhiBProdStripLowerBound/` chain; import `QOU.Transcendental.Nuclear.PhiBProdStripLowerBound.NormPhiBProdLe` for all of them.

-/

open Complex
open QOU.MathlibExt.PhiBProd
open QOU.QBeta.PhiBProdStripBound

namespace QOU.QBeta.PhiBProdStripLowerBound

/-- **General product-norm lower bound.** For a norm-summable complex family `g` with every
`‖gₖ‖ < 1`, `exp(∑' k, log(1 − ‖gₖ‖)) ≤ ‖∏' k, (1 + gₖ)‖`. Proof: `‖∏‖ = ∏‖·‖`; each
`‖1 + gₖ‖ ≥ 1 − ‖gₖ‖ > 0`; `log` monotone; `∏‖1+gₖ‖ = exp(∑ log‖1+gₖ‖)`. -/
theorem norm_tprod_one_add_ge {g : ℕ → ℂ} (hg : Summable (fun k => ‖g k‖))
    (hsmall : ∀ k, ‖g k‖ < 1) :
    Real.exp (∑' k, Real.log (1 - ‖g k‖)) ≤ ‖∏' k, (1 + g k)‖ := by
  have hmul : Multipliable (fun k => 1 + g k) := multipliable_one_add_of_summable hg
  rw [hmul.norm_tprod]
  have hpos2 : ∀ k, 0 < 1 - ‖g k‖ := fun k => by linarith [hsmall k]
  have hge : ∀ k, 1 - ‖g k‖ ≤ ‖1 + g k‖ := by
    intro k
    have h := norm_sub_norm_le (1 : ℂ) (-g k)
    simp only [norm_one, norm_neg, sub_neg_eq_add] at h
    exact h
  have hpos1 : ∀ k, 0 < ‖1 + g k‖ := fun k => lt_of_lt_of_le (hpos2 k) (hge k)
  have hlogsum1 : Summable (fun k => Real.log ‖1 + g k‖) := hg.summable_log_norm_one_add
  have hlogsum2 : Summable (fun k => Real.log (1 - ‖g k‖)) := by
    have h := Real.summable_log_one_add_of_summable (f := fun k => -‖g k‖) hg.neg
    simpa [sub_eq_add_neg] using h
  have heq : ∏' k, ‖1 + g k‖ = Real.exp (∑' k, Real.log ‖1 + g k‖) :=
    (Real.rexp_tsum_eq_tprod hpos1 hlogsum1).symm
  rw [heq]
  exact Real.exp_le_exp.mpr
    (Summable.tsum_le_tsum (fun k => Real.log_le_log (hpos2 k) (hge k)) hlogsum2 hlogsum1)


end QOU.QBeta.PhiBProdStripLowerBound
