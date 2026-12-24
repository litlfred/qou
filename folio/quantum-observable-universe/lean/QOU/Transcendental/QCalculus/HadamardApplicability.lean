import QOU.Transcendental.QCalculus.HadamardApplicability.DifferentiableNumProd

/-
  Does the Hadamard chain apply to its stated target? — a scoping check.

  WHY THIS FILE EXISTS. `HadamardFactorization` opens by stating its
  motivation: the residual leg of `PentagonRigidity.uniqueUpToScalar` reduces to
  "the analytic fact that the canonical minimal Faddeev solution `phiBProd` is
  selected among all `phiBProd·(elliptic)` multiples by a growth/minimality
  principle", and "that principle is a special case of the **Hadamard
  factorization theorem**".

  Hadamard's theorem is about ENTIRE functions. `phiBProd` is not one.

  WHAT IS PROVED HERE. `QOU.MathlibExt.PhiBProd.phiBProd` is defined as a RATIO
  of two infinite products,

      phiBProd b z = (∏' k, numFactor b z k) / (∏' k, denFactor b z k),

  and the theorem below exhibits, for EVERY `b ≠ 0`, an explicit `z` at which the
  `k = 0` denominator factor vanishes:

      z₀ = (i·b/2)·(1 + 1/b²)     ⟹     denFactor b z₀ 0 = 0.

  The point is not exotic and not a boundary case: it exists for every `b ≠ 0`,
  including the substrate `b = √(ln q₀/2π)·e^{iπ/4}` this corpus uses.

  WHAT THAT DOES AND DOES NOT ESTABLISH — the distinction matters.

    PROVED (here, sorry-free): a denominator FACTOR vanishes at an explicit
    point, for every `b ≠ 0`.

    NOT PROVED (standard, but not formalised): that the denominator PRODUCT
    therefore vanishes there — that needs the multipliability hypotheses
    `phiBProd`'s own theorems carry — and that the numerator does not vanish to
    matching order, which would make the singularity removable. Neither is
    expected to fail, but neither is checked.

  So the honest conclusion is not "phiBProd has a pole at z₀" but the weaker and
  sufficient: **`Differentiable ℂ (phiBProd b)` cannot be assumed, and therefore
  `IsEntireOfOrderLE (phiBProd b) ρ` — whose first conjunct is exactly that
  differentiability — is not available for any `ρ` without an argument nobody has
  made.** The Hadamard chain's stated application is unestablished.

  THE REPAIR — PROVED BELOW, not merely recorded. Each `numFactor`/`denFactor`
  is entire in `z`, and given locally uniform convergence the NUMERATOR and
  DENOMINATOR are separately entire:

      differentiable_tprod_one_add   general: entire factors + summable
                                     domination on every ball  ⟹  ∏' is entire
      differentiable_numProd         the numerator half is entire
      differentiable_denProd         the denominator half is entire

  So Hadamard applies to each half. The convergence input is carried as an
  EXPLICIT hypothesis, matching `PhiBProd`'s own stated discipline — that file
  carries its `Multipliable` inputs as named hypotheses rather than discharging
  them, since they are the analytic facts (geometric bounds for `Im b² > 0`).
  The structural claim, which is what was missing, is discharged here.

  WHAT REMAINS OPEN, and it is not a translation: whether the minimality
  principle that motivated the chain survives being restated about the two
  halves rather than the quotient. Nobody has checked that, and it does not
  follow from anything here.

  Bean qou-c3if (the roast that produced this check), bean qou-v4if (the chain).

  -- Ref: [faddeev1995] Faddeev, Lett. Math. Phys. 34 (1995) 249.

The earlier steps of this file are a chain of modules under `HadamardApplicability/`, one
archimedean step each (issue #12834).

Archimedean step: T2 differentiable_denProd
-/

namespace QOU.Mathlib.HadamardApplicability

open Complex QOU.MathlibExt.PhiBProd

/-- The denominator half is entire, on the same terms. Together with
`differentiable_numProd` this is the repair: Hadamard applies to each half,
never to `phiBProd` itself. -/
theorem differentiable_denProd {b : ℂ}
    (hdom : ∀ R : ℝ, 0 < R → ∃ u : ℕ → ℝ, Summable u ∧
        ∀ᶠ (k : ℕ) in Filter.atTop, ∀ z ∈ Metric.ball (0 : ℂ) R,
          ‖Complex.exp (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
            + 2 * (Real.pi : ℂ) * z / b)‖ ≤ u k) :
    Differentiable ℂ (fun z => ∏' k, denFactor b z k) := by
  have := differentiable_tprod_one_add
    (f := fun k z => Complex.exp (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * z / b))
    (fun k => (Complex.differentiable_exp.comp (by fun_prop))) hdom
  simpa [denFactor] using this

end QOU.Mathlib.HadamardApplicability
