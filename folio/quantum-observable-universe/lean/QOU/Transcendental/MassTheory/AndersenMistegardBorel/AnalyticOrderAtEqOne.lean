import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.Asymptotics.Defs
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# `AndersenMistegardBorel`, step 1 of 17: `analyticOrderAt_eq_one`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T3 analyticOrderAt_eq_one
-/

namespace QOU.Mass.AndersenMistegard

open Complex Filter Asymptotics Finset
open scoped Real

/-! ## The pole-set sub-claim, in the variable `w = κ√ζ` -/

section Poles

/-- A zero with non-vanishing derivative is simple. -/
theorem analyticOrderAt_eq_one {f : ℂ → ℂ} {x : ℂ} (hf : AnalyticAt ℂ f x) (h0 : f x = 0)
    (hd : deriv f x ≠ 0) : analyticOrderAt f x = 1 := by
  rw [show (1 : ℕ∞) = ((1 : ℕ) : ℕ∞) from rfl, hf.analyticOrderAt_eq_natCast]
  obtain ⟨p, hp⟩ := hf
  refine ⟨dslope f x, ⟨_, hp.has_fpower_series_dslope_fslope⟩, by rwa [dslope_same], ?_⟩
  filter_upwards with z
  rw [pow_one, sub_smul_dslope, h0, sub_zero]

end Poles
end QOU.Mass.AndersenMistegard
