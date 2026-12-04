import MathlibExt.MertensConvolutionBound
import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# The Riemann hypothesis in its non-analytic Mertens form

`QOU.Infra.MertensConvolution.MertensSqrtBound` is a statement about integers only: the
partial sums `M(n)` of the convolution inverse `μ` of `ζ` in the Dirichlet ring satisfy
`M(n)^{2k} ≤ C n^{k+1}` for every `k ≥ 1`. Littlewood (1912) proved that this is equivalent
to the Riemann hypothesis (Titchmarsh, *The Theory of the Riemann Zeta-Function*, 2nd ed.,
§14.25). The proof needs Perron's formula and the analytic continuation of `1/ζ`, so the
equivalence lives behind the transcendental boundary.

`LittlewoodMertens` records the cited equivalence as a conditional class (§3b-cond): it is a
classical theorem not yet formalised in Mathlib, not a QOU conjecture. Under it, Mathlib's
`RiemannHypothesis` is exactly the integer statement. Neither side is claimed.
-/

namespace QOU.Transcendental.Zeta.MertensForm

open QOU.Infra.MertensConvolution

/-- **Littlewood's theorem (cited, not formalised).** Mathlib's `RiemannHypothesis` holds iff
the Mertens function satisfies the square-root bound `MertensSqrtBound`.
Ref: Littlewood, *Quelques conséquences de l'hypothèse que la fonction ζ(s) de Riemann n'a
pas de zéros dans le demi-plan Re(s) > 1/2*, C. R. Acad. Sci. Paris 154 (1912) 263–266;
Titchmarsh §14.25. -/
class LittlewoodMertens : Prop where
  /-- `RH ↔ ∀ k ≥ 1, ∃ C, ∀ n, M(n)^{2k} ≤ C n^{k+1}`. -/
  equiv : RiemannHypothesis ↔ MertensSqrtBound

/-- Under the cited equivalence, RH is a statement about integers only, and only its tail
matters: for any `N₀`, RH holds iff the bound holds for all `n ≥ N₀`. -/
theorem riemannHypothesis_iff_tail [LittlewoodMertens] (N₀ : ℕ) :
    RiemannHypothesis ↔ ∀ k : ℕ, 0 < k → ∃ C : ℕ, ∀ n : ℕ, N₀ ≤ n →
      (mertens n) ^ (2 * k) ≤ (C : ℤ) * (n : ℤ) ^ (k + 1) :=
  LittlewoodMertens.equiv.trans (mertensSqrtBound_iff_of_small N₀)

end QOU.Transcendental.Zeta.MertensForm
