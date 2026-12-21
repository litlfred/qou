import QOU.Transcendental.QCalculus.ComplexDilogarithmUnique
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Analytic.IsolatedZeros

/-!
# `ComplexDilogarithmUnique`, step 2 of 3: `eqOn_cLiTwoExt_hypotheses_satisfiable`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmUnique` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eqOn_cLiTwoExt_hypotheses_satisfiable
-/


namespace QOU.MathlibExt

open Complex Set


/-- **Non-vacuity.** `eqOn_cLiTwoExt_of_eqOn_ball` is universally quantified over
`g`, and a uniqueness theorem whose hypotheses nothing satisfies proves nothing.
They are satisfiable: `cLiTwoExt` itself meets them.

The check with real bite is numerical and lives in Route 23 G1: mpmath's
`polylog(2, ·)` is an **independently implemented** analytic continuation
(functional equations and series acceleration, nothing to do with this integral),
so uniqueness predicts it must agree with `cLiTwoExt` everywhere off the cut. It
does — to 30 dps at `‖y‖ = 40`, far outside the disc where the series diverges. -/
theorem eqOn_cLiTwoExt_hypotheses_satisfiable :
    AnalyticOnNhd ℂ cLiTwoExt notCut ∧ ∀ z : ℂ, ‖z‖ < 1 → cLiTwoExt z = cLiTwo z :=
  ⟨analyticOnNhd_cLiTwoExt, fun _ hz => cLiTwoExt_eq_cLiTwo hz⟩


end QOU.MathlibExt
