import QOU.Transcendental.Zeta.GammaRohrlichLang
import QOU.Core.GammaMonomialAlgebra
import QOU.Core.GammaMonomialReduction
import QOU.Core.GammaLikeEvaluation
import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
import Mathlib.FieldTheory.Minpoly.Field

/-!
# Rohrlich–Lang: the cases the literature proves

Archimedean step: T1 gammaLike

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
-/

namespace QOU.Transcendental.Zeta.GammaStandard

open GammaRational Complex
open scoped Real

noncomputable section


/-! ### The archimedean step: `(Γ, π^{1/2})` is a Γ-like pair -/

theorem sqrtPi_eq : (π : ℂ) ^ ((1 : ℂ) / 2) = ((√π : ℝ) : ℂ) := by
  rw [Real.sqrt_eq_rpow, Complex.ofReal_cpow (le_of_lt Real.pi_pos)]; push_cast; ring_nf

theorem sqrtPi_ne_zero : ((√π : ℝ) : ℂ) ≠ 0 := by
  exact_mod_cast (Real.sqrt_pos.mpr Real.pi_pos).ne'

/-- `gammaMonomialValue` is `monoEval` at the pair `(a ↦ Γ(a), π^{1/2})`. -/
theorem gammaMonomialValue_eq_monoEval (v : GammaMonomial) :
    gammaMonomialValue v =
      monoEval (fun a : ℚ => Gamma (a : ℂ)) ((π : ℂ) ^ ((1 : ℂ) / 2)) v := by
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  simp only [gammaMonomialValue, monoEval]
  congr 1
  rw [cpow_def_of_ne_zero hpi, cpow_def_of_ne_zero hpi, ← Complex.exp_int_mul]
  congr 1
  ring

/-- Legendre duplication at `1/6`: `π^{−1/2} Γ(1/6) Γ(2/3) Γ(1/3)^{−1} = 2^{2/3}`. -/
theorem monoEval_multiplicationRel_two_one_sixth :
    monoEval (fun a : ℚ => Gamma (a : ℂ)) ((π : ℂ) ^ ((1 : ℂ) / 2))
      (multiplicationRel 2 (1 / 6)) = (2 : ℂ) ^ ((2 : ℂ) / 3) := by
  have hs : ((π : ℂ) ^ ((1 : ℂ) / 2)) ≠ 0 := by rw [sqrtPi_eq]; exact sqrtPi_ne_zero
  have hγ : ∀ a : ℚ, Admissible a → Gamma (a : ℂ) ≠ 0 := fun a ha =>
    gamma_ne_zero_of_admissible ha
  have A1 := isAdmissible_gammaBasis (admissible_of_pos (show (0 : ℚ) < 1 / 6 by norm_num))
  have A2 := isAdmissible_gammaBasis (admissible_of_pos (show (0 : ℚ) < 2 / 3 by norm_num))
  have A3 := isAdmissible_gammaBasis (admissible_of_pos (show (0 : ℚ) < 1 / 3 by norm_num))
  have A12 := IsAdmissible.add A1 A2
  have A123 := IsAdmissible.add A12 (IsAdmissible.neg A3)
  rw [multiplicationRel_two_one_sixth, sub_eq_add_neg, sub_eq_add_neg,
    monoEval_add hs hγ A123 (IsAdmissible.neg isAdmissible_sqrtPiBasis),
    monoEval_add hs hγ A12 (IsAdmissible.neg A3), monoEval_add hs hγ A1 A2,
    monoEval_neg, monoEval_neg, monoEval_gammaBasis, monoEval_gammaBasis,
    monoEval_gammaBasis, monoEval_sqrtPiBasis, sqrtPi_eq]
  have hdup := Complex.Gamma_mul_Gamma_add_half (1 / 6 : ℂ)
  have e1 : (1 / 6 : ℂ) + 1 / 2 = 2 / 3 := by norm_num
  have e2 : (2 : ℂ) * (1 / 6) = 1 / 3 := by norm_num
  have e3 : (1 : ℂ) - 1 / 3 = 2 / 3 := by norm_num
  rw [e1, e2, e3] at hdup
  have hG3 : Gamma (1 / 3 : ℂ) ≠ 0 := by
    have := gamma_ne_zero_of_admissible (admissible_of_pos (show (0 : ℚ) < 1 / 3 by norm_num))
    simpa using this
  push_cast
  rw [hdup]
  field_simp [sqrtPi_ne_zero]

theorem isAlgebraic_two_cpow_two_thirds : IsAlgebraic ℚ ((2 : ℂ) ^ ((2 : ℂ) / 3)) := by
  refine IsAlgebraic.of_pow (n := 3) (by norm_num) ?_
  rw [← cpow_nat_mul]
  have : ((3 : ℕ) : ℂ) * (2 / 3) = ((2 : ℕ) : ℂ) := by push_cast; ring
  rw [this, cpow_natCast]
  have : ((2 : ℂ) ^ 2) = algebraMap ℚ ℂ 4 := by norm_num
  rw [this]; exact isAlgebraic_algebraMap _

/-- **The archimedean step.** `(a ↦ Γ(a), π^{1/2})` is a Γ-like pair: translation, reflection,
integer values and Legendre duplication at `1/6` give nonzero algebraic numbers. -/
def gammaLike : GammaLike where
  γ := fun a : ℚ => Gamma (a : ℂ)
  s := (π : ℂ) ^ ((1 : ℂ) / 2)
  s_ne := by rw [sqrtPi_eq]; exact sqrtPi_ne_zero
  γ_ne := fun a ha => gamma_ne_zero_of_admissible ha
  translation a ha := by
    rw [← gammaMonomialValue_eq_monoEval, gammaMonomialValue_translationRel ha]
    refine ⟨?_, fun h => ha 0 (by simpa using h)⟩
    have : ((a : ℂ)) = algebraMap ℚ ℂ a := by simp
    rw [this]; exact isAlgebraic_algebraMap _
  reflection a ha := by
    have h0 := admissible_of_not_int a ha
    have h1 := admissible_of_not_int (1 - a) (fun z hz => ha (1 - z) (by push_cast; linarith))
    rw [← gammaMonomialValue_eq_monoEval, gammaMonomialValue_reflectionRel h0 h1]
    refine ⟨(isAlgebraic_sin_pi_rat a).inv, ?_⟩
    apply inv_ne_zero
    intro hs
    obtain ⟨k, hk⟩ := Complex.sin_eq_zero_iff.mp hs
    have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    have : (a : ℂ) = k := by
      apply mul_left_cancel₀ hpi; rw [hk]; ring
    exact ha k (by exact_mod_cast this)
  integer n := by
    rw [← gammaMonomialValue_eq_monoEval, gammaMonomialValue_integerRel]
    refine ⟨?_, by exact_mod_cast n.factorial_ne_zero⟩
    have : ((n.factorial : ℂ)) = algebraMap ℚ ℂ n.factorial := by simp
    rw [this]; exact isAlgebraic_algebraMap _
  multiplication_sixth := by
    show IsAlgebraic ℚ (monoEval (fun a : ℚ => Gamma (a : ℂ)) ((π : ℂ) ^ ((1 : ℂ) / 2))
        (multiplicationRel 2 (1 / 6))) ∧ _ ≠ 0
    rw [monoEval_multiplicationRel_two_one_sixth]
    exact ⟨isAlgebraic_two_cpow_two_thirds,
      (cpow_ne_zero_iff_of_exponent_ne_zero (by norm_num)).mpr two_ne_zero⟩

theorem gammaLike_s_sq : gammaLike.s ^ 2 = (π : ℂ) := by
  show ((π : ℂ) ^ ((1 : ℂ) / 2)) ^ 2 = π
  rw [sqrtPi_eq, ← Complex.ofReal_pow, Real.sq_sqrt Real.pi_pos.le]

/-! ### Rohrlich–Lang with bounded denominators -/

/-- **Rohrlich–Lang for denominator `N`**: an admissible monomial in `π` and the `Γ(a)` with
`a ∈ (1/N)ℤ` whose value is algebraic lies in the saturation of the standard relations. -/
def RohrlichLangDenominator (N : ℕ) : Prop := RLDenominator gammaLike N

/-- The full conjecture implies every denominator instance. -/
theorem rohrlichLangDenominator_of_conjecture (h : RohrlichLangConjecture) (N : ℕ) :
    RohrlichLangDenominator N :=
  fun v hv _ halg => h v hv (by rw [gammaMonomialValue_eq_monoEval]; exact halg)

/-- Denominator `N` follows from any multiple `M` of `N`. -/
theorem RohrlichLangDenominator.of_dvd {N M : ℕ} (hNM : N ∣ M) (h : RohrlichLangDenominator M) :
    RohrlichLangDenominator N :=
  RLDenominator.of_dvd hNM h

/-- The reduction step: `RohrlichLangDenominator N` from a single `Γ(g)` independent of `π` to
which all `Γ(k/N)`, `1 ≤ k ≤ N`, reduce. -/
theorem rohrlichLangDenominator_of_reduction {g : ℚ} (hg : 0 < g) {N : ℕ} (hN : 0 < N)
    (hind : AlgebraicIndependent ℚ ![(π : ℂ), Gamma (g : ℂ)])
    (hunit : ∀ k : ℤ, 0 < k → k ≤ N → gammaBasis (k / N) ∈ reducibleTo (goodRel gammaLike) g) :
    RohrlichLangDenominator N := by
  refine rlDenominator_of_reduction hg hN ?_ hunit
  have : (![gammaLike.s ^ 2, gammaLike.γ g] : Fin 2 → ℂ) = ![(π : ℂ), Gamma (g : ℂ)] := by
    rw [gammaLike_s_sq]; rfl
  rw [this]; exact hind

/-! ### Cited theorems (named, not assumed) -/

/-- **Chudnovsky** (G. V. Chudnovsky, 1976; *Contributions to the Theory of Transcendental
Numbers*, Math. Surveys Monogr. 19, AMS 1984; see Waldschmidt, *Les travaux de G. V. Čudnovskiĭ
sur les nombres transcendants*, Sém. Bourbaki exp. 488, 1975/76): `π` and `Γ(1/3)` are
algebraically independent over `ℚ`. (From the algebraic independence of `π` and a period `ω` of a
CM elliptic curve, via the Chowla–Selberg formula for `ℚ(√−3)`.) -/
class ChudnovskyOneThird : Prop where
  algebraicIndependent : AlgebraicIndependent ℚ ![(π : ℂ), Gamma ((1 / 3 : ℚ) : ℂ)]

/-- **Chudnovsky** (same sources): `π` and `Γ(1/4)` are algebraically independent over `ℚ`
(Chowla–Selberg for `ℚ(i)`). -/
class ChudnovskyOneFourth : Prop where
  algebraicIndependent : AlgebraicIndependent ℚ ![(π : ℂ), Gamma ((1 / 4 : ℚ) : ℂ)]

/-- **Nesterenko** (Yu. V. Nesterenko, *Modular functions and transcendence questions*,
Sb. Math. 187:9 (1996) 1319–1348, doi:10.1070/SM1996v187n09ABEH000158): `π`, `e^π` and `Γ(1/4)`
are algebraically independent over `ℚ`. -/
class NesterenkoQuarter : Prop where
  algebraicIndependent :
    AlgebraicIndependent ℚ ![(π : ℂ), Complex.exp (π : ℂ), Gamma ((1 / 4 : ℚ) : ℂ)]

/-- **Nesterenko** (same paper, the `ℚ(√−3)` case): `π`, `e^{π√3}` and `Γ(1/3)` are
algebraically independent over `ℚ`. -/
class NesterenkoThird : Prop where
  algebraicIndependent : AlgebraicIndependent ℚ
    ![(π : ℂ), Complex.exp ((π : ℂ) * ((√3 : ℝ) : ℂ)), Gamma ((1 / 3 : ℚ) : ℂ)]


/-- Nesterenko's theorem contains Chudnovsky's for `Γ(1/4)`. -/
instance (priority := 100) [h : NesterenkoQuarter] : ChudnovskyOneFourth :=
  ⟨algebraicIndependent_pair_of_triple h.algebraicIndependent⟩

/-- Nesterenko's theorem contains Chudnovsky's for `Γ(1/3)`. -/
instance (priority := 100) [h : NesterenkoThird] : ChudnovskyOneThird :=
  ⟨algebraicIndependent_pair_of_triple h.algebraicIndependent⟩

/-- **Grinspan** (P. Grinspan, *Measures of simultaneous approximation for quasi-periods of
abelian varieties*, J. Number Theory 94 (2002)): two of `π, Γ(1/5), Γ(2/5)` are algebraically
independent over `ℚ` (which two is not determined). -/
class GrinspanFifths : Prop where
  exists_pair : ∃ i j : Fin 3, i ≠ j ∧ AlgebraicIndependent ℚ
    ![![(π : ℂ), Gamma ((1 / 5 : ℚ) : ℂ), Gamma ((2 / 5 : ℚ) : ℂ)] i,
      ![(π : ℂ), Gamma ((1 / 5 : ℚ) : ℂ), Gamma ((2 / 5 : ℚ) : ℂ)] j]

/-- **Wolfart–Wüstholz** (J. Wolfart, G. Wüstholz, *Der Überlagerungsradius gewisser algebraischer
Kurven und die Werte der Betafunktion an rationalen Stellen*, Math. Ann. 273 (1985),
doi:10.1007/BF01455911), transcendence form: for rational `a, b` with `a, b, a + b ∉ ℤ` the Beta
value `B(a, b) = Γ(a)Γ(b)/Γ(a+b)` is transcendental. (Their theorem is stronger: the
`Q̄`-linear relations among such Beta values are exactly those of Koblitz–Ogus type; only the
transcendence corollary is named here.) -/
class WolfartWustholzBeta : Prop where
  transcendental : ∀ a b : ℚ, (∀ z : ℤ, a ≠ z) → (∀ z : ℤ, b ≠ z) → (∀ z : ℤ, a + b ≠ z) →
    Transcendental ℚ (Gamma (a : ℂ) * Gamma (b : ℂ) / Gamma ((a + b : ℚ) : ℂ))

/-! Anderson–Brownawell–Papanikolas (*Determination of the algebraic relations among special
`Γ`-values in positive characteristic*, Ann. of Math. 160 (2004) 237–313): for Goss–Thakur
geometric `Γ`-values over `𝔽_q(T)`, every algebraic relation comes from the standard ones (the
function-field Rohrlich–Lang theorem). It is cited only; its objects live in characteristic `p`
and are not stated here. -/

/-! ### What the cited theorems prove -/

/-- **Rohrlich–Lang for denominators dividing 6**, from Chudnovsky's `π, Γ(1/3)`. -/
theorem rohrlichLangDenominator_six [h : ChudnovskyOneThird] : RohrlichLangDenominator 6 :=
  rohrlichLangDenominator_of_reduction (g := 1 / 3) (by norm_num) (by norm_num)
    h.algebraicIndependent (gammaBasis_sixths_mem (standardMem_goodRel gammaLike))

/-- **Rohrlich–Lang for denominators dividing 4**, from Chudnovsky's `π, Γ(1/4)`. -/
theorem rohrlichLangDenominator_four [h : ChudnovskyOneFourth] : RohrlichLangDenominator 4 :=
  rohrlichLangDenominator_of_reduction (g := 1 / 4) (by norm_num) (by norm_num)
    h.algebraicIndependent (gammaBasis_quarters_mem (standardMem_goodRel gammaLike))

/-- **Rohrlich–Lang for each denominator `N ∈ {1, 2, 3, 4, 6}`**, from the two Chudnovsky
theorems. (A monomial mixing `Γ(1/3)` and `Γ(1/4)` has denominator 12 and is not covered.) -/
theorem rohrlichLangDenominator_of_mem [ChudnovskyOneThird] [ChudnovskyOneFourth] {N : ℕ}
    (hN : N ∈ ({1, 2, 3, 4, 6} : Finset ℕ)) : RohrlichLangDenominator N := by
  simp only [Finset.mem_insert, Finset.mem_singleton] at hN
  rcases hN with rfl | rfl | rfl | rfl | rfl
  · exact rohrlichLangDenominator_six.of_dvd (by norm_num)
  · exact rohrlichLangDenominator_six.of_dvd (by norm_num)
  · exact rohrlichLangDenominator_six.of_dvd (by norm_num)
  · exact rohrlichLangDenominator_four
  · exact rohrlichLangDenominator_six

/-- Chudnovsky gives the transcendence of `Γ(1/3)`. -/
theorem transcendental_gamma_one_third [h : ChudnovskyOneThird] :
    Transcendental ℚ (Gamma ((1 / 3 : ℚ) : ℂ)) := by
  simpa using h.algebraicIndependent.transcendental 1

/-- Chudnovsky gives the transcendence of `Γ(1/4)`. -/
theorem transcendental_gamma_one_fourth [h : ChudnovskyOneFourth] :
    Transcendental ℚ (Gamma ((1 / 4 : ℚ) : ℂ)) := by
  simpa using h.algebraicIndependent.transcendental 1

/-- Grinspan gives: `Γ(1/5)` or `Γ(2/5)` is transcendental. -/
theorem transcendental_gamma_fifth_or [h : GrinspanFifths] :
    Transcendental ℚ (Gamma ((1 / 5 : ℚ) : ℂ)) ∨ Transcendental ℚ (Gamma ((2 / 5 : ℚ) : ℂ)) := by
  obtain ⟨i, j, hij, hind⟩ := h.exists_pair
  have h0 := hind.transcendental 0
  have h1 := hind.transcendental 1
  fin_cases i <;> fin_cases j <;> simp_all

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
