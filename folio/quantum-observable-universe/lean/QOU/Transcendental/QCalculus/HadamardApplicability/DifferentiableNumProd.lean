import QOU.Transcendental.QCalculus.HadamardApplicability.DifferentiableTprodOneAdd

/-!
# `HadamardApplicability`, step 4 of 5: `differentiable_numProd`

Split from `QOU.Transcendental.QCalculus.HadamardApplicability` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HadamardApplicability.lean`.

Archimedean step: T2 differentiable_numProd
-/

namespace QOU.Mathlib.HadamardApplicability

open Complex QOU.MathlibExt.PhiBProd

/-- The numerator half of the modular-double product is entire.

The domination hypothesis is carried EXPLICITLY, matching `PhiBProd`'s own
stated discipline: that file carries its `Multipliable` inputs as named
hypotheses rather than discharging them, because they are the analytic
convergence facts (geometric bounds for `Im b² > 0`). Same input, same
treatment — the point here is the STRUCTURAL claim that the numerator is entire
GIVEN convergence, which is what the ratio is not. -/
theorem differentiable_numProd {b : ℂ}
    (hdom : ∀ R : ℝ, 0 < R → ∃ u : ℕ → ℝ, Summable u ∧
        ∀ᶠ (k : ℕ) in Filter.atTop, ∀ z ∈ Metric.ball (0 : ℂ) R,
          ‖Complex.exp ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
            + 2 * (Real.pi : ℂ) * b * z)‖ ≤ u k) :
    Differentiable ℂ (fun z => ∏' k, numFactor b z k) := by
  have := differentiable_tprod_one_add
    (f := fun k z => Complex.exp ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * b * z))
    (fun k => (Complex.differentiable_exp.comp (by fun_prop))) hdom
  simpa [numFactor] using this

end QOU.Mathlib.HadamardApplicability
