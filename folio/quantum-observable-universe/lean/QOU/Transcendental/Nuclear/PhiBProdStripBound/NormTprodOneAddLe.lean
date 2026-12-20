import QOU.Transcendental.QCalculus.PhiBProd
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Topology.Algebra.InfiniteSum.Field

/-!
# `PhiBProdStripBound`, step 1 of 7: `norm_tprod_one_add_le`

Split from `QOU.Transcendental.Nuclear.PhiBProdStripBound` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_tprod_one_add_le
-/

open Complex
open QOU.MathlibExt.PhiBProd

namespace QOU.QBeta.PhiBProdStripBound

/-- **General product-norm upper bound.** For a norm-summable complex family `g` with no
vanishing factor `1 + gₖ`, `‖∏' k, (1 + gₖ)‖ ≤ exp(∑' k, ‖gₖ‖)`. Proof: `‖∏‖ = ∏‖·‖`
(`Multipliable.norm_tprod`); with all factors positive, `∏‖1+gₖ‖ = exp(∑ log‖1+gₖ‖)`
(`rexp_tsum_eq_tprod`); and `log‖1+gₖ‖ ≤ ‖1+gₖ‖ − 1 ≤ ‖gₖ‖`. -/
theorem norm_tprod_one_add_le {g : ℕ → ℂ} (hg : Summable (fun k => ‖g k‖))
    (hnz : ∀ k, 1 + g k ≠ 0) :
    ‖∏' k, (1 + g k)‖ ≤ Real.exp (∑' k, ‖g k‖) := by
  have hmul_factor : Multipliable (fun k => 1 + g k) := multipliable_one_add_of_summable hg
  rw [hmul_factor.norm_tprod]
  have hpos : ∀ k, 0 < ‖1 + g k‖ := fun k => norm_pos_iff.mpr (hnz k)
  have hlogsum : Summable (fun k => Real.log ‖1 + g k‖) := hg.summable_log_norm_one_add
  have heq : ∏' k, ‖1 + g k‖ = Real.exp (∑' k, Real.log ‖1 + g k‖) :=
    (Real.rexp_tsum_eq_tprod hpos hlogsum).symm
  rw [heq]
  refine Real.exp_le_exp.mpr (Summable.tsum_le_tsum (fun k => ?_) hlogsum hg)
  calc Real.log ‖1 + g k‖ ≤ ‖1 + g k‖ - 1 := Real.log_le_sub_one_of_pos (hpos k)
    _ ≤ ‖g k‖ := by
        have h := norm_add_le (1 : ℂ) (g k)
        simp only [norm_one] at h
        linarith
end QOU.QBeta.PhiBProdStripBound
