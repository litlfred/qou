import QOU.Transcendental.MathlibExt.DilogPartAConvergence.ArchimedeanLimitIoo

/-!
# Part A of `conj:dilogarithm-archimedean-limit` — the convergence core (Brick 3)

The remaining analytic core of Part A: the geometric-partition Riemann sum
`(1-q)·Σ_{k<n} −log(1 - x qᵏ)` (= `log Φ_n`, Brick 1; = a left-Riemann sum,
Brick 2) converges to `∫₀¹ −log(1 - x u)/u du = Li₂(x)` as `q → 1⁻`,
`n(1-q) → ∞`.

Sub-bricks:

* **B3.1 `integral_zero_one_eq_LiTwo`** — `∫₀¹ −log(1 - x u)/u du = Li₂(x)`, the
  change of variables `t = x u` from `LiTwo_eq_integral` (Brick A / PR #4088).
  This is the integral the Riemann sum targets.

Further sub-bricks (B3.2 Lipschitz bound on the integrand, B3.3 Riemann-sum
error, B3.4 tail control, B3.5 the `ArchimedeanLimit` instance) build on B3.1.
No `ArchimedeanLimit` instance is fabricated — the convergence is proved, not
axiomatised.

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit

The earlier steps of this file are a chain of modules under `DilogPartAConvergence/`, one
archimedean step each (issue #12834).

Archimedean step: T3 partialProduct_to_LiTwo_Ioo
-/

namespace DilogPartAConvergence
open _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory

/-- **Unconditional Part-A limit on `(0,1)`.**  With `archimedeanLimit_Ioo` the
    `[ArchimedeanLimit x]` typeclass gate on the conditional consumer
    `partialProduct_to_LiTwo` is discharged for every `x ∈ (0,1)`: the Faddeev-
    scaling convergence `(1-q)·log Φ_n(x;q) → Li₂(x)` holds outright, no instance
    hypothesis required. -/
theorem partialProduct_to_LiTwo_Ioo {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ δ > (0 : ℝ), ∀ (q : ℝ) (n : ℕ),
      (1 - δ < q) ∧ (q < 1) ∧ (n : ℝ) * (1 - q) > δ⁻¹ →
        ‖(1 - q) * Real.log (partialProductLocal q x n) - LiTwo x‖ < ε :=
  haveI := archimedeanLimit_Ioo hx0 hx1
  partialProduct_to_LiTwo x ε hε

end DilogPartAConvergence
