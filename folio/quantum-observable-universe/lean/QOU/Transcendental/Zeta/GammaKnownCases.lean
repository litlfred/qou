import QOU.Transcendental.Zeta.GammaKnownCases.TranscendentalGammaFifthOr

/-!
# Rohrlich–Lang: the cases the literature proves

The values `Γ(a)` enter through `gammaMonomialValue` (`GammaStandardRelations`, T1). Everything
below is algebra on the exponent lattice plus Mathlib's reflection and duplication formulas; the
transcendence input is cited, never assumed.

**Cited (named classes, no instances in the repository):**

* `ChudnovskyOneThird`, `ChudnovskyOneFourth` — Chudnovsky (1976; AMS Math. Surveys Monogr. 19,
  1984): `π, Γ(1/3)` resp. `π, Γ(1/4)` are algebraically independent over `ℚ`.
* `NesterenkoQuarter`, `NesterenkoThird` — Nesterenko, Sb. Math. 187 (1996): `π, e^π, Γ(1/4)`
  resp. `π, e^{π√3}, Γ(1/3)` are algebraically independent. They give the Chudnovsky classes
  (`algebraicIndependent_pair_of_triple`, proved).
* `GrinspanFifths` — Grinspan, J. Number Theory 94 (2002): two of `π, Γ(1/5), Γ(2/5)` are
  algebraically independent.
* `WolfartWustholzBeta` — Wolfart–Wüstholz, Math. Ann. 273 (1985): `B(a, b)` is transcendental
  for `a, b ∈ ℚ`, `a, b, a + b ∉ ℤ` (transcendence form only).
* Anderson–Brownawell–Papanikolas, Ann. of Math. 160 (2004): the characteristic-`p` analogue of
  Rohrlich–Lang holds for geometric `Γ`-values. Docstring citation only.

**Proved (sorry-free) from those classes:**

* `rohrlichLangDenominator_six` : Rohrlich–Lang for every admissible monomial in `π` and the
  `Γ(a)`, `a ∈ (1/6)ℤ`, from `ChudnovskyOneThird`.
* `rohrlichLangDenominator_four` : the same for `a ∈ (1/4)ℤ`, from `ChudnovskyOneFourth`.
* `rohrlichLangDenominator_of_mem` : hence for each denominator `N ∈ {1, 2, 3, 4, 6}`.
* `rohrlichLang_betaMonomial` : Rohrlich–Lang on each Beta monomial, from Wolfart–Wüstholz (such a
  monomial is never algebraic).
* `transcendental_gamma_one_third`, `transcendental_gamma_one_fourth`,
  `transcendental_gamma_fifth_or`.

**Method.** `reducibleTo g` is the subgroup of monomials `w` with
`2w ≡ x·Γ(g) + y·π^{1/2}` modulo `goodRelations` (standard relations whose value is a nonzero
algebraic number). Translation reduces every admissible `Γ(a)` to `Γ(r)`, `r ∈ (0, 1]`
(`exists_unit_representative`). The table for `g = 1/3`: `Γ(1/2)` by reflection at `1/2`,
`Γ(2/3)` by reflection at `1/3`, `Γ(1/6)` by Legendre duplication at `1/6`
(value `2^{2/3}`), `Γ(5/6)` by reflection at `1/6`. For `g = 1/4`: `Γ(3/4)` by reflection.
Then an algebraic `v` gives an algebraic `Γ(g)^X π^{Y/2}`, and algebraic independence forces
`X = Y = 0` (`eq_zero_of_isAlgebraic_zpow_mul_zpow`, via the minimal polynomial), so `2v` is a
standard relation.

**Gap.** Rohrlich–Lang for a monomial mixing `Γ(1/3)` and `Γ(1/4)` (denominator `12`) needs
`π, Γ(1/3), Γ(1/4)` jointly algebraically independent: open. Denominator `5` needs
`π, Γ(1/5), Γ(2/5)` jointly independent; Grinspan gives two of the three, not all three: open.
Denominators `7, 8, 9, …` have no cited input here.

The earlier steps of this file are a chain of modules under `GammaKnownCases/`, one
archimedean step each (issue #12834).

Archimedean step: T1 rohrlichLang_betaMonomial
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- The Beta monomial `Γ(a)Γ(b)Γ(a+b)^{−1}`. -/
def betaMonomial (a b : ℚ) : GammaMonomial := gammaBasis a + gammaBasis b - gammaBasis (a + b)

/-- **Wolfart–Wüstholz gives Rohrlich–Lang on Beta monomials**: such a monomial is never
algebraic, so the conjecture holds for it. -/
theorem rohrlichLang_betaMonomial [h : WolfartWustholzBeta] {a b : ℚ} (ha : ∀ z : ℤ, a ≠ z)
    (hb : ∀ z : ℤ, b ≠ z) (hab : ∀ z : ℤ, a + b ≠ z)
    (halg : IsAlgebraic ℚ (gammaMonomialValue (betaMonomial a b))) :
    betaMonomial a b ∈ saturation := by
  exfalso
  have Aa := isAdmissible_gammaBasis (admissible_of_not_int a ha)
  have Ab := isAdmissible_gammaBasis (admissible_of_not_int b hb)
  have Aab := isAdmissible_gammaBasis (admissible_of_not_int (a + b) hab)
  rw [gammaMonomialValue_eq_monoEval] at halg
  change IsAlgebraic ℚ (monoEval gammaLike.γ gammaLike.s _) at halg
  rw [betaMonomial, sub_eq_add_neg, gammaLike.eval_add (IsAdmissible.add Aa Ab)
    (IsAdmissible.neg Aab), gammaLike.eval_add Aa Ab, monoEval_neg,
    gammaLike.eval_gammaBasis, gammaLike.eval_gammaBasis,
    gammaLike.eval_gammaBasis, ← div_eq_mul_inv] at halg
  exact h.transcendental a b ha hb hab halg

end

end QOU.Transcendental.Zeta.GammaStandard
