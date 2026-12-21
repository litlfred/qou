import QOU.Transcendental.Nuclear.BarOddLadderShape.EventuallySignFlipA
import QOU.Transcendental.Nuclear.LeverLogDerivative
import Mathlib.Order.Filter.Basic
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `BarOddLadderShape`, step 3 of 4: `eventually_sign_flip_S`

Split from `QOU.Transcendental.Nuclear.BarOddLadderShape` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_sign_flip_S
-/

set_option autoImplicit false


namespace QOU.QBeta

open Filter

namespace BarOddLadderShape

variable {S A u : ℝ → ℝ} {qstar A' : ℝ}


/-- **The S sign-flip across `q*`** — the "hard fact" of the S-leak audit
(`S(muon) > 0 > S(proton)` with `q_p < q* < q_μ`), derived: the positive
lever `u³` preserves the numerator's sign. -/
theorem eventually_sign_flip_S [h : BarOddLadderShape S A u qstar A'] :
    ∀ᶠ q in nhdsWithin qstar {qstar}ᶜ,
      (qstar < q → 0 < S q) ∧ (q < qstar → S q < 0) := by
  filter_upwards [eventually_sign_flip_A (S := S) (A := A) (u := u) (A' := A')] with q hq
  have hu3 : 0 < u q ^ 3 := pow_pos (h.u_pos q) 3
  refine ⟨fun hlt => ?_, fun hlt => ?_⟩
  · rw [h.ladder q]
    exact div_pos (hq.1 hlt) hu3
  · rw [h.ladder q]
    exact div_neg_of_neg_of_pos (hq.2 hlt) hu3


end BarOddLadderShape
end QOU.QBeta
