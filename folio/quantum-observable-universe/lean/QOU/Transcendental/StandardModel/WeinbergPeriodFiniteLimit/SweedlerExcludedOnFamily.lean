import QOU.StandardModel.WeinbergPeriodFiniteLimit
import QOU.Transcendental.StandardModel.WeinbergPeriodFiniteLimit.SweedlerUnbounded

/-!
# `WeinbergPeriodFiniteLimit`, archimedean step 2 of 2: `sweedler_excluded_on_family`

Split from `QOU.StandardModel.WeinbergPeriodFiniteLimit` so that each module here carries one
archimedean step (`qou-lean-rules` §7e). It combines the algebraic step
`sin2_neg_of_period_large` (instantiated at `ℝ`) with `sweedler_unbounded`.
The overview is in `QOU/StandardModel/WeinbergPeriodFiniteLimit.lean`.

Archimedean step: T3 sweedler_excluded_on_family
-/

namespace QOU.StandardModel.WeinbergPeriodFiniteLimit

/-- Under the named uniformity premise (`A ≤ B` and the one-loop form on all of `(1, Q₀)`),
the Sweedler period forces `sin² < 0` somewhere on the family. -/
theorem sweedler_excluded_on_family (Q0 B : ℝ) (hQ0 : 1 < Q0)
    (A s : ℝ → ℝ) (hA : ∀ Q, 1 < Q → Q < Q0 → 0 < A Q ∧ A Q ≤ B)
    (hform : ∀ Q, 1 < Q → Q < Q0 → 24 * A Q * s Q = 9 * A Q - 109 * tS Q) :
    ∃ Q, 1 < Q ∧ Q < Q0 ∧ s Q < 0 := by
  obtain ⟨Q, h1, h2, hbig⟩ := sweedler_unbounded (9 * B / 109) Q0 hQ0
  refine ⟨Q, h1, h2, ?_⟩
  obtain ⟨hApos, hAB⟩ := hA Q h1 h2
  exact sin2_neg_of_period_large (A Q) (s Q) (tS Q) hApos (hform Q h1 h2) (by linarith)

end QOU.StandardModel.WeinbergPeriodFiniteLimit
