import QOU.Transcendental.MassTheory.FormCDefectNoSecondOrderGerm.NoSecondOrderGerm

/-!
# The Form C two-loop defect has no second-order germ at the classical point

Bean `qou-aemx` / `qou-l4t2`. Audit `docs/audits/2026-12-13-formc-two-loop-coefficient.md`.

Form C's two-loop slot is `c₂ = habiroNorm q · Δ_{B₃}(q) / (π b₁)` with
`Δ_{B₃}(q) = ζ(3) − Li₃(q⁻²)` (`deltaB3`). This file proves, with no cited expansion and no
hypothesis class, that `Δ_{B₃}` is **not** of the form `a + b·x + O(x²)` near the classical point
`x = 2 log q = 0` (`no_second_order_germ`), and the same in the variable `log q`
(`no_second_order_germ_log`).

**Why it matters for the coefficient.** A function that is real-analytic at `q = 1` (a polynomial
or Laurent polynomial in `q`, a convergent power series in `ħ = log q`, the evaluation of a
Habiro-ring element where it converges) has a second-order germ there. So no such function equals
`Δ_{B₃}` on any interval `(1, 1 + ε)`, and a two-loop coefficient built from finitely many graph
values in such a class cannot produce `Δ_{B₃}`. Producing it needs a premise that sums infinitely
many terms (a thermal winding sum, or a planar resummation). This is the `x² log x` term of the
exact jet (module `QOU.Transcendental.MassTheory.BlochDefectExactJet`), proved here directly from the series, without the cited
expansion `BlochDefectJetExpansion`.

**Proof.** With `w = e^{−(n+1)x}`, the second difference that kills `a + b x`,
`3Δ(2x) − 2Δ(x) − Δ(4x)`, has the nonnegative terms `w(1 − w)²(2 + w)/(n+1)³`. For
`(n+1)x ≤ 1/2` each is at least `x²/(4(n+1))`, so at `x = 1/(2N)` the sum is at least
`x²·H_N/4`, where `H_N` is the harmonic sum. A second-order germ bounds it by `30 C x²`.
`H_N` is unbounded.

No measured value enters. No instance, no axiom, no `sorry`.

The file is split one archimedean step per module under `FormCDefectNoSecondOrderGerm/`, in proof
order; names are unchanged.

Archimedean step: T2 no_second_order_germ_log
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCDefectGerm

open Finset Filter
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_summable)

/-- **No second-order germ in `log q`.** There are no constants `a, b, C, ε` with
`|Δ_{B₃}(q) − a − b log q| ≤ C (log q)²` for all `1 < q < 1 + ε`. In particular `Δ_{B₃}` agrees
with no function real-analytic at `q = 1` on any interval `(1, 1 + ε)`. -/
theorem no_second_order_germ_log :
    ¬ ∃ a b C ε : ℝ, 0 < ε ∧ ∀ q : ℝ, 1 < q → q < 1 + ε →
      |deltaB3 q - a - b * Real.log q| ≤ C * (Real.log q) ^ 2 := by
  rintro ⟨a, b, C, ε, hε, h⟩
  apply no_second_order_germ
  refine ⟨a, b / 2, C / 4, 2 * Real.log (1 + ε), ?_, fun x hx hxε => ?_⟩
  · have : 0 < Real.log (1 + ε) := Real.log_pos (by linarith)
    linarith
  · have hq1 : 1 < Real.exp (x / 2) := Real.one_lt_exp_iff.mpr (by linarith)
    have hq2 : Real.exp (x / 2) < 1 + ε := by
      calc Real.exp (x / 2) < Real.exp (Real.log (1 + ε)) := Real.exp_lt_exp.mpr (by linarith)
        _ = 1 + ε := Real.exp_log (by linarith)
    have := h _ hq1 hq2
    rw [Real.log_exp] at this
    unfold germDefect
    calc |deltaB3 (Real.exp (x / 2)) - a - b / 2 * x|
        = |deltaB3 (Real.exp (x / 2)) - a - b * (x / 2)| := by ring_nf
      _ ≤ C * (x / 2) ^ 2 := this
      _ = C / 4 * x ^ 2 := by ring

end FormCDefectGerm
end QOU.Archimedean
