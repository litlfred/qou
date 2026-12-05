import QOU.Core.MonomialAlgebraicCut
import QOU.Core.PeriodTranscendenceCuts
import QOU.Core.GammaStep

/-!
# QOU.Core.GammaMonomialCuts — "`π^{b/2} ∏ Γ(aⱼ)^{mⱼ}` is algebraic", on cuts

Bean `qou-tnz2`; owner rulings 2026-12-04 (21:01Z "Adopt all families as drafted":
conjectures are restated on cuts; 21:56Z algebraic relations are solutions of
polynomial equations). Family: **Gamma**, governed by Rohrlich–Lang.

The Rohrlich–Lang conjecture (`QOU.Transcendental.Zeta.GammaStandard.RohrlichLangConjecture`,
named, not assumed) is about which Γ-monomials `π^{b/2} ∏ Γ(aⱼ)^{mⱼ}` are algebraic.
Here the *hypothesis* of that conjecture is written on cuts, for positive rational
arguments `aⱼ`:

* `gammaCut a` is the located Gauss-product cut of `Γ(a)` (`gammaStepQ`, tnz1);
* `piGammaCuts a` is the tuple `(π, Γ(a₁), …, Γ(aₖ))` of cuts;
* `GammaMonomialAlgebraicCut b a m` says that the square
  `π^{b} ∏ Γ(aⱼ)^{2mⱼ}` is algebraic on cuts (`MonomialAlgebraicCut`): a nonzero
  rational polynomial whose homogenisation is not apart from `0` at the tuple.
  Squaring removes the half-integer power of `π`; a real number is algebraic iff its
  square is, so nothing is lost (proved in the bridge).

No `√`, no `log`, no `ℝ`. The bridge
`QOU/Transcendental/Bridges/Gamma/GammaMonomial.lean` proves
`GammaMonomialAlgebraicCut b a m ↔ IsAlgebraic ℚ (√π^b · ∏ Real.Gamma(aⱼ)^{mⱼ})`.

Positive arguments suffice for the conjecture: translation `Γ(a+1) = aΓ(a)` moves
every admissible rational argument to `(0, 1]` at the cost of a rational factor.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.GammaMonomialCuts

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.GammaStep
open QOU.Core.MonomialAlgebraicCut QOU.Core.PeriodTranscendenceCuts

variable {k : ℕ}

/-- The located cut of `Γ(a)` at a positive rational `a`. -/
noncomputable def gammaCut (a : ℚ) (ha : 0 < a) : Cut ℚ := (gammaStepQ a ha).realCut

theorem gammaCut_located (a : ℚ) (ha : 0 < a) : (gammaCut a ha).Located :=
  (gammaStepQ a ha).located

/-- The tuple `(π, Γ(a₁), …, Γ(aₖ))` of cuts. -/
noncomputable def piGammaCuts (a : Fin k → ℚ) (ha : ∀ j, 0 < a j) : Fin (k + 1) → Cut ℚ :=
  Fin.cons piCut fun j => gammaCut (a j) (ha j)

theorem piGammaCuts_located (a : Fin k → ℚ) (ha : ∀ j, 0 < a j) :
    ∀ i, (piGammaCuts a ha i).Located := by
  intro i
  refine Fin.cases ?_ (fun j => ?_) i
  · exact piCut_located
  · exact gammaCut_located (a j) (ha j)

/-- Exponents of the squared monomial `π^{b} ∏ Γ(aⱼ)^{2mⱼ}`. -/
def squaredExponents (b : ℤ) (m : Fin k → ℤ) : Fin (k + 1) → ℤ :=
  Fin.cons b fun j => 2 * m j

/-- **`π^{b/2} ∏ Γ(aⱼ)^{mⱼ}` is algebraic, on cuts** (via its square). -/
def GammaMonomialAlgebraicCut (b : ℤ) (a : Fin k → ℚ) (ha : ∀ j, 0 < a j)
    (m : Fin k → ℤ) : Prop :=
  MonomialAlgebraicCut (squaredExponents b m) (piGammaCuts a ha)

end QOU.Core.GammaMonomialCuts
