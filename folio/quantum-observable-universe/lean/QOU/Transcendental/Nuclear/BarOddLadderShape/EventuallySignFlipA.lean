import QOU.Transcendental.Nuclear.BarOddLadderShape
import QOU.Transcendental.Nuclear.LeverLogDerivative
import Mathlib.Order.Filter.Basic
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `BarOddLadderShape`, step 2 of 4: `eventually_sign_flip_A`

Split from `QOU.Transcendental.Nuclear.BarOddLadderShape` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_sign_flip_A
-/

set_option autoImplicit false


namespace QOU.QBeta

open Filter

namespace BarOddLadderShape

variable {S A u : ℝ → ℝ} {qstar A' : ℝ}


/-- **The numerator sign-flips across `q*`** (simple zero, positive slope):
eventually on the punctured neighborhood, `A > 0` right of `q*` and `A < 0`
left of it. -/
theorem eventually_sign_flip_A [h : BarOddLadderShape S A u qstar A'] :
    ∀ᶠ q in nhdsWithin qstar {qstar}ᶜ,
      (qstar < q → 0 < A q) ∧ (q < qstar → A q < 0) := by
  have hslope : Tendsto (slope A qstar)
      (nhdsWithin qstar {qstar}ᶜ) (nhds A') :=
    hasDerivAt_iff_tendsto_slope.mp h.deriv_at_qstar
  have hpos : ∀ᶠ q in nhdsWithin qstar {qstar}ᶜ, 0 < slope A qstar q :=
    hslope.eventually_const_lt h.slope_pos
  filter_upwards [hpos, self_mem_nhdsWithin] with q hq hne
  have hne' : q - qstar ≠ 0 :=
    sub_ne_zero.mpr (Set.mem_compl_singleton_iff.mp hne)
  have hAq : A q = slope A qstar q * (q - qstar) := by
    rw [slope_def_field, h.zero_at_qstar, sub_zero, div_mul_cancel₀ _ hne']
  constructor
  · intro hlt
    rw [hAq]
    exact mul_pos hq (sub_pos.mpr hlt)
  · intro hlt
    rw [hAq]
    exact mul_neg_of_pos_of_neg hq (sub_neg.mpr hlt)


end BarOddLadderShape
end QOU.QBeta
