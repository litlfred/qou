import QOU.Transcendental.Zeta.GammaRohrlichLang
import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
import Mathlib.FieldTheory.Minpoly.Field

/-!
# Rohrlich–Lang: the cases the literature proves

Archimedean step: T1 rohrlichLangDenominator_of_reduction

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

open QOU.MathlibExt.GammaRational Complex
open scoped Real

noncomputable section

/-- The basis vector `Γ(c)`. -/
def gammaBasis (c : ℚ) : GammaMonomial := (Finsupp.single c 1, 0)

/-- The basis vector `π^{1/2}`. -/
def sqrtPiBasis : GammaMonomial := (0, 1)

theorem isAdmissible_zero : IsAdmissible 0 := by
  intro a ha; simp at ha

theorem IsAdmissible.add {v w : GammaMonomial} (hv : IsAdmissible v) (hw : IsAdmissible w) :
    IsAdmissible (v + w) := by
  intro a ha
  rcases Finset.mem_union.mp (Finsupp.support_add ha) with h | h
  · exact hv a h
  · exact hw a h

theorem IsAdmissible.neg {v : GammaMonomial} (hv : IsAdmissible v) : IsAdmissible (-v) := by
  intro a ha
  exact hv a (by simpa using ha)

theorem gammaMonomialValue_zero : gammaMonomialValue 0 = 1 := by
  simp [gammaMonomialValue]

theorem gammaMonomialValue_neg (v : GammaMonomial) :
    gammaMonomialValue (-v) = (gammaMonomialValue v)⁻¹ := by
  simp only [gammaMonomialValue, Prod.fst_neg, Prod.snd_neg]
  rw [Finsupp.prod_neg_index (by simp)]
  have hpow : (π : ℂ) ^ (((-v.2 : ℤ) : ℂ) / 2) = ((π : ℂ) ^ ((v.2 : ℂ) / 2))⁻¹ := by
    rw [← cpow_neg]; push_cast; ring_nf
  rw [hpow, mul_inv]
  congr 1
  simp only [Finsupp.prod, zpow_neg, Finset.prod_inv_distrib]

theorem gammaMonomialValue_add {v w : GammaMonomial} (hv : IsAdmissible v)
    (hw : IsAdmissible w) :
    gammaMonomialValue (v + w) = gammaMonomialValue v * gammaMonomialValue w := by
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  simp only [gammaMonomialValue, Prod.fst_add, Prod.snd_add]
  rw [Finsupp.prod_add_index]
  · push_cast
    rw [add_div, cpow_add _ _ hpi]; ring
  · intro a _; simp
  · intro a ha b₁ b₂
    have hG : Gamma (a : ℂ) ≠ 0 := by
      rcases Finset.mem_union.mp ha with h | h
      · exact gamma_ne_zero_of_admissible (hv a h)
      · exact gamma_ne_zero_of_admissible (hw a h)
    exact zpow_add₀ hG _ _

theorem gammaMonomialValue_gammaBasis (c : ℚ) : gammaMonomialValue (gammaBasis c) = Gamma c := by
  simp [gammaMonomialValue, gammaBasis]

theorem gammaMonomialValue_sqrtPiBasis :
    gammaMonomialValue sqrtPiBasis = (π : ℂ) ^ ((1 : ℂ) / 2) := by
  simp [gammaMonomialValue, sqrtPiBasis]

/-- The standard relations that are admissible and evaluate to a nonzero algebraic number. -/
def goodRelations : AddSubgroup GammaMonomial where
  carrier := {r | r ∈ standardRelations ∧ IsAdmissible r ∧ IsAlgebraic ℚ (gammaMonomialValue r) ∧
    gammaMonomialValue r ≠ 0}
  zero_mem' := ⟨standardRelations.zero_mem, isAdmissible_zero, by
    rw [gammaMonomialValue_zero]; exact isAlgebraic_one, by rw [gammaMonomialValue_zero]; simp⟩
  add_mem' := by
    rintro r s ⟨hr, hra, hral, hr0⟩ ⟨hs, hsa, hsal, hs0⟩
    refine ⟨standardRelations.add_mem hr hs, IsAdmissible.add hra hsa, ?_, ?_⟩
    · rw [gammaMonomialValue_add hra hsa]; exact hral.mul hsal
    · rw [gammaMonomialValue_add hra hsa]; exact mul_ne_zero hr0 hs0
  neg_mem' := by
    rintro r ⟨hr, hra, hral, hr0⟩
    refine ⟨standardRelations.neg_mem hr, IsAdmissible.neg hra, ?_, ?_⟩
    · rw [gammaMonomialValue_neg]; exact hral.inv
    · rw [gammaMonomialValue_neg]; exact inv_ne_zero hr0


theorem admissible_of_pos {a : ℚ} (ha : 0 < a) : Admissible a := by
  intro n h
  have : (0 : ℚ) ≤ n := Nat.cast_nonneg n
  linarith

theorem not_int_one_div {n : ℕ} (hn : 2 ≤ n) : ∀ z : ℤ, (1 / n : ℚ) ≠ z := by
  intro z h
  have hn0 : (n : ℚ) ≠ 0 := by positivity
  have h1 : (z : ℚ) * n = 1 := by rw [← h]; field_simp
  have h2 : z * (n : ℤ) = 1 := by exact_mod_cast h1
  have h3 := Int.eq_one_of_mul_eq_one_left (by positivity) h2
  omega

theorem translationRel_eq (a : ℚ) : translationRel a = gammaBasis (a + 1) - gammaBasis a := by
  ext x <;> simp [translationRel, gammaBasis, sub_eq_add_neg]

theorem reflectionRel_eq (a : ℚ) :
    reflectionRel a = gammaBasis a + gammaBasis (1 - a) - (2 : ℤ) • sqrtPiBasis := by
  ext x <;> simp [reflectionRel, gammaBasis, sqrtPiBasis]

theorem integerRel_eq (n : ℕ) : integerRel n = gammaBasis ((n : ℚ) + 1) := rfl

theorem multiplicationRel_two_one_sixth :
    multiplicationRel 2 (1 / 6) =
      gammaBasis (1 / 6) + gammaBasis (2 / 3) - gammaBasis (1 / 3) - sqrtPiBasis := by
  ext x
  · simp [multiplicationRel, gammaBasis, Finset.sum_range_succ]
    norm_num
    abel
  · simp [multiplicationRel, sqrtPiBasis, gammaBasis]


open Polynomial in
/-- If `p, u` are algebraically independent over `ℚ`, no Laurent monomial `p^A u^B` with
`(A, B) ≠ 0` is algebraic. -/
theorem eq_zero_of_isAlgebraic_zpow_mul_zpow {p u : ℂ} (h : AlgebraicIndependent ℚ ![p, u])
    {A B : ℤ} (halg : IsAlgebraic ℚ (p ^ A * u ^ B)) : A = 0 ∧ B = 0 := by
  have hp : p ≠ 0 := by
    intro h0; apply h.transcendental 0; simp [h0]; exact isAlgebraic_zero
  have hu : u ≠ 0 := by
    intro h0; apply h.transcendental 1; simp [h0]; exact isAlgebraic_zero
  by_contra hAB
  set α := p ^ A * u ^ B with hα
  have hα0 : α ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp) (zpow_ne_zero _ hu)
  have hint : IsIntegral ℚ α := halg.isIntegral
  set f := minpoly ℚ α
  set d := f.natDegree
  have hc0 : f.coeff 0 ≠ 0 := minpoly.coeff_zero_ne_zero hint hα0
  set N1 : ℤ := d * |A|
  set N2 : ℤ := d * |B|
  have hnn1 : ∀ i ∈ Finset.range (d + 1), 0 ≤ (i : ℤ) * A + N1 := by
    intro i hi
    have hi' : (i : ℤ) ≤ d := by exact_mod_cast Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    nlinarith [neg_abs_le A, abs_nonneg A, (Int.natCast_nonneg i)]
  have hnn2 : ∀ i ∈ Finset.range (d + 1), 0 ≤ (i : ℤ) * B + N2 := by
    intro i hi
    have hi' : (i : ℤ) ≤ d := by exact_mod_cast Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    nlinarith [neg_abs_le B, abs_nonneg B, (Int.natCast_nonneg i)]
  let s : ℕ → (Fin 2 →₀ ℕ) := fun i =>
    Finsupp.single 0 ((i : ℤ) * A + N1).toNat + Finsupp.single 1 ((i : ℤ) * B + N2).toNat
  let P : MvPolynomial (Fin 2) ℚ :=
    ∑ i ∈ Finset.range (d + 1), MvPolynomial.monomial (s i) (f.coeff i)
  have hP : MvPolynomial.aeval ![p, u] P = 0 := by
    have key : ∀ i ∈ Finset.range (d + 1),
        MvPolynomial.aeval ![p, u] (MvPolynomial.monomial (s i) (f.coeff i)) =
          (p ^ N1 * u ^ N2) * (algebraMap ℚ ℂ (f.coeff i) * α ^ i) := by
      intro i hi
      rw [MvPolynomial.aeval_monomial]
      simp only [s]
      rw [Finsupp.prod_add_index' (by simp) (by intros; simp [pow_add]),
        Finsupp.prod_single_index (by simp), Finsupp.prod_single_index (by simp)]
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
      rw [← zpow_natCast, ← zpow_natCast u, Int.toNat_of_nonneg (hnn1 i hi),
        Int.toNat_of_nonneg (hnn2 i hi), hα, mul_pow, ← zpow_natCast (p ^ A),
        ← zpow_natCast (u ^ B), ← zpow_mul, ← zpow_mul, zpow_add₀ hp, zpow_add₀ hu]
      ring_nf
    rw [map_sum, Finset.sum_congr rfl key, ← Finset.mul_sum]
    have hf : (Polynomial.aeval α f) = 0 := minpoly.aeval ℚ α
    rw [Polynomial.aeval_eq_sum_range] at hf
    simp only [Algebra.smul_def] at hf
    rw [hf, mul_zero]
  have hP0 : P = 0 := algebraicIndependent_iff.mp h P hP
  have hcoeff : MvPolynomial.coeff (s 0) P = f.coeff 0 := by
    simp only [P, MvPolynomial.coeff_sum, MvPolynomial.coeff_monomial]
    rw [Finset.sum_eq_single 0]
    · simp
    · intro i _ hi0
      rw [if_neg]
      intro hs
      apply hAB
      have h0 := congrArg (fun t => t 0) hs
      have h1 := congrArg (fun t => t 1) hs
      simp only [s, Finsupp.add_apply, Finsupp.single_apply] at h0 h1
      simp at h0 h1
      have hi : (i : ℤ) ≠ 0 := by exact_mod_cast hi0
      have e0 := Int.toNat_of_nonneg (hnn1 i (by simpa using ‹i ∈ Finset.range (d+1)›))
      have e1 := Int.toNat_of_nonneg (hnn2 i (by simpa using ‹i ∈ Finset.range (d+1)›))
      have nn1 : (0:ℤ) ≤ N1 := by positivity
      have nn2 : (0:ℤ) ≤ N2 := by positivity
      constructor
      · have : (i : ℤ) * A + N1 = N1 := by
          rw [← e0, h0, Int.toNat_of_nonneg nn1]
        rcases mul_eq_zero.mp (by linarith : (i : ℤ) * A = 0) with h | h
        · exact absurd h hi
        · exact h
      · have : (i : ℤ) * B + N2 = N2 := by
          rw [← e1, h1, Int.toNat_of_nonneg nn2]
        rcases mul_eq_zero.mp (by linarith : (i : ℤ) * B = 0) with h | h
        · exact absurd h hi
        · exact h
    · intro h0; simp at h0
  rw [hP0, MvPolynomial.coeff_zero] at hcoeff
  exact hc0 hcoeff.symm

/-! ### Admissible monomials and the good relations -/

/-- The admissible monomials form a subgroup. -/
def admissibleMonomials : AddSubgroup GammaMonomial where
  carrier := {v | IsAdmissible v}
  zero_mem' := isAdmissible_zero
  add_mem' := fun hv hw => IsAdmissible.add hv hw
  neg_mem' := fun hv => IsAdmissible.neg hv

theorem isAdmissible_gammaBasis {c : ℚ} (hc : Admissible c) : IsAdmissible (gammaBasis c) := by
  intro a ha
  have : a = c := by simpa [gammaBasis] using Finsupp.support_single_subset ha
  exact this ▸ hc

theorem isAdmissible_sqrtPiBasis : IsAdmissible sqrtPiBasis := by
  intro a ha; simp [sqrtPiBasis] at ha

theorem sqrtPi_eq : (π : ℂ) ^ ((1 : ℂ) / 2) = ((√π : ℝ) : ℂ) := by
  rw [Real.sqrt_eq_rpow, Complex.ofReal_cpow (le_of_lt Real.pi_pos)]; push_cast; ring_nf

theorem sqrtPi_ne_zero : ((√π : ℝ) : ℂ) ≠ 0 := by
  exact_mod_cast (Real.sqrt_pos.mpr Real.pi_pos).ne'

theorem translationRel_mem_goodRelations {a : ℚ} (ha : Admissible a) :
    translationRel a ∈ goodRelations := by
  have ha1 : Admissible (a + 1) := fun n h => ha (n + 1) (by push_cast; linarith)
  refine ⟨AddSubgroup.subset_closure (StandardGen.translation a ha), ?_, ?_, ?_⟩
  · rw [translationRel_eq]
    exact admissibleMonomials.sub_mem (isAdmissible_gammaBasis ha1) (isAdmissible_gammaBasis ha)
  · rw [gammaMonomialValue_translationRel ha]
    have : ((a : ℂ)) = algebraMap ℚ ℂ a := by simp
    rw [this]; exact isAlgebraic_algebraMap _
  · rw [gammaMonomialValue_translationRel ha]
    intro h; exact ha 0 (by simpa using h)

theorem reflectionRel_mem_goodRelations {a : ℚ} (ha : ∀ z : ℤ, a ≠ z) :
    reflectionRel a ∈ goodRelations := by
  have h0 := admissible_of_not_int a ha
  have h1 := admissible_of_not_int (1 - a) (fun z hz => ha (1 - z) (by push_cast; linarith))
  refine ⟨AddSubgroup.subset_closure (StandardGen.reflection a h0 h1), ?_, ?_, ?_⟩
  · rw [reflectionRel_eq]
    exact admissibleMonomials.sub_mem
      (admissibleMonomials.add_mem (isAdmissible_gammaBasis h0) (isAdmissible_gammaBasis h1))
      (admissibleMonomials.zsmul_mem isAdmissible_sqrtPiBasis 2)
  · rw [gammaMonomialValue_reflectionRel h0 h1]; exact (isAlgebraic_sin_pi_rat a).inv
  · rw [gammaMonomialValue_reflectionRel h0 h1]
    apply inv_ne_zero
    intro hs
    obtain ⟨k, hk⟩ := Complex.sin_eq_zero_iff.mp hs
    have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    have : (a : ℂ) = k := by
      apply mul_left_cancel₀ hpi; rw [hk]; ring
    exact ha k (by exact_mod_cast this)

theorem integerRel_mem_goodRelations (n : ℕ) : integerRel n ∈ goodRelations := by
  refine ⟨AddSubgroup.subset_closure (StandardGen.integer n), ?_, ?_, ?_⟩
  · exact isAdmissible_gammaBasis (admissible_natCast_add_one n)
  · rw [gammaMonomialValue_integerRel]
    have : ((n.factorial : ℂ)) = algebraMap ℚ ℂ n.factorial := by simp
    rw [this]; exact isAlgebraic_algebraMap _
  · rw [gammaMonomialValue_integerRel]; exact_mod_cast n.factorial_ne_zero

/-- Legendre duplication at `1/6`: `π^{−1/2} Γ(1/6) Γ(2/3) Γ(1/3)^{−1} = 2^{2/3}`. -/
theorem gammaMonomialValue_multiplicationRel_two_one_sixth :
    gammaMonomialValue (multiplicationRel 2 (1 / 6)) = (2 : ℂ) ^ ((2 : ℂ) / 3) := by
  have A1 := isAdmissible_gammaBasis (admissible_of_pos (show (0 : ℚ) < 1 / 6 by norm_num))
  have A2 := isAdmissible_gammaBasis (admissible_of_pos (show (0 : ℚ) < 2 / 3 by norm_num))
  have A3 := isAdmissible_gammaBasis (admissible_of_pos (show (0 : ℚ) < 1 / 3 by norm_num))
  have A12 := IsAdmissible.add A1 A2
  have A123 := IsAdmissible.add A12 (IsAdmissible.neg A3)
  rw [multiplicationRel_two_one_sixth, sub_eq_add_neg, sub_eq_add_neg,
    gammaMonomialValue_add A123 (IsAdmissible.neg isAdmissible_sqrtPiBasis),
    gammaMonomialValue_add A12 (IsAdmissible.neg A3), gammaMonomialValue_add A1 A2,
    gammaMonomialValue_neg, gammaMonomialValue_neg, gammaMonomialValue_gammaBasis,
    gammaMonomialValue_gammaBasis, gammaMonomialValue_gammaBasis,
    gammaMonomialValue_sqrtPiBasis, sqrtPi_eq]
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

theorem multiplicationRel_two_one_sixth_mem_goodRelations :
    multiplicationRel 2 (1 / 6) ∈ goodRelations := by
  refine ⟨AddSubgroup.subset_closure (StandardGen.multiplication 2 (by norm_num) (1 / 6)
    (admissible_of_pos (by norm_num)) (fun k _ => admissible_of_pos (by positivity))), ?_, ?_, ?_⟩
  · rw [multiplicationRel_two_one_sixth]
    exact admissibleMonomials.sub_mem (admissibleMonomials.sub_mem
      (admissibleMonomials.add_mem
        (isAdmissible_gammaBasis (admissible_of_pos (by norm_num)))
        (isAdmissible_gammaBasis (admissible_of_pos (by norm_num))))
      (isAdmissible_gammaBasis (admissible_of_pos (by norm_num)))) isAdmissible_sqrtPiBasis
  · rw [gammaMonomialValue_multiplicationRel_two_one_sixth]; exact isAlgebraic_two_cpow_two_thirds
  · rw [gammaMonomialValue_multiplicationRel_two_one_sixth]
    exact (cpow_ne_zero_iff_of_exponent_ne_zero (by norm_num)).mpr two_ne_zero

/-! ### Translation: every admissible `Γ(a)` reduces to `Γ(r)`, `r ∈ (0, 1]` -/

theorem shift_nat_mem_goodRelations {a : ℚ} (ha : Admissible a) (n : ℕ) :
    gammaBasis (a + n) - gammaBasis a ∈ goodRelations := by
  induction n with
  | zero => simp
  | succ n ih =>
    have han : Admissible (a + n) := fun m h => ha (m + n) (by push_cast; linarith)
    have h := goodRelations.add_mem (translationRel_mem_goodRelations han) ih
    rw [translationRel_eq] at h
    have e : a + ((n + 1 : ℕ) : ℚ) = a + n + 1 := by push_cast; ring
    rw [e]; convert h using 1; abel

theorem exists_unit_representative {a : ℚ} (ha : Admissible a) :
    ∃ r : ℚ, 0 < r ∧ r ≤ 1 ∧ (∃ m : ℤ, a = r + m) ∧
      gammaBasis a - gammaBasis r ∈ goodRelations := by
  set m : ℤ := ⌈a⌉ - 1 with hmdef
  have hlt := Int.ceil_lt_add_one a
  have hle := Int.le_ceil a
  have hr0 : 0 < a - m := by rw [hmdef]; push_cast; linarith
  refine ⟨a - m, hr0, by rw [hmdef]; push_cast; linarith, ⟨m, by ring⟩, ?_⟩
  rcases le_or_gt 0 m with hm | hm
  · have h := shift_nat_mem_goodRelations (admissible_of_pos hr0) m.toNat
    have e : a - m + ((m.toNat : ℕ) : ℚ) = a := by
      rw [show ((m.toNat : ℕ) : ℚ) = (m : ℚ) by exact_mod_cast Int.toNat_of_nonneg hm]; ring
    rwa [e] at h
  · have h := shift_nat_mem_goodRelations ha (-m).toNat
    have e : a + (((-m).toNat : ℕ) : ℚ) = a - m := by
      rw [show (((-m).toNat : ℕ) : ℚ) = ((-m : ℤ) : ℚ) by
        exact_mod_cast Int.toNat_of_nonneg (by omega)]; push_cast; ring
    rw [e] at h
    convert goodRelations.neg_mem h using 1; abel

/-! ### Reduction to one `Γ`-value and `π` -/

/-- Monomials `w` such that `2w ≡ x·Γ(g) + y·π^{1/2}` modulo the good relations. -/
def reducibleTo (g : ℚ) : AddSubgroup GammaMonomial where
  carrier := {w | ∃ x y : ℤ, (2 : ℤ) • w - (x • gammaBasis g + y • sqrtPiBasis) ∈ goodRelations}
  zero_mem' := ⟨0, 0, by simp⟩
  add_mem' := by
    rintro w w' ⟨x, y, h⟩ ⟨x', y', h'⟩
    refine ⟨x + x', y + y', ?_⟩
    convert goodRelations.add_mem h h' using 1
    simp only [smul_add, add_smul]; abel
  neg_mem' := by
    rintro w ⟨x, y, h⟩
    refine ⟨-x, -y, ?_⟩
    convert goodRelations.neg_mem h using 1
    simp only [smul_neg, neg_smul]; abel

theorem goodRelations_le_reducibleTo (g : ℚ) : goodRelations ≤ reducibleTo g := by
  intro r hr
  exact ⟨0, 0, by simpa using goodRelations.zsmul_mem hr 2⟩

theorem sqrtPiBasis_mem_reducibleTo (g : ℚ) : sqrtPiBasis ∈ reducibleTo g :=
  ⟨0, 2, by simp⟩

theorem gammaBasis_self_mem_reducibleTo (g : ℚ) : gammaBasis g ∈ reducibleTo g :=
  ⟨2, 0, by simp⟩

theorem gammaBasis_one_mem_reducibleTo (g : ℚ) : gammaBasis 1 ∈ reducibleTo g := by
  apply goodRelations_le_reducibleTo
  have h := integerRel_mem_goodRelations 0
  rw [integerRel_eq] at h; simpa using h

theorem gammaBasis_half_mem_reducibleTo (g : ℚ) : gammaBasis (1 / 2) ∈ reducibleTo g := by
  refine ⟨0, 2, ?_⟩
  have h := reflectionRel_mem_goodRelations (not_int_one_div (n := 2) le_rfl)
  rw [reflectionRel_eq] at h
  have e : (1 : ℚ) - 1 / 2 = 1 / 2 := by norm_num
  push_cast at h; rw [e] at h
  convert h using 1; simp only [zero_smul, zero_add]; abel

theorem eq_sum_basis (v : GammaMonomial) :
    v = (∑ a ∈ v.1.support, v.1 a • gammaBasis a) + v.2 • sqrtPiBasis := by
  ext x
  · simp [gammaBasis, sqrtPiBasis, Prod.fst_sum, Finsupp.finset_sum_apply, Finsupp.single_apply]
  · simp [gammaBasis, sqrtPiBasis, Prod.snd_sum]

theorem mem_reducibleTo_of_support {g : ℚ} {v : GammaMonomial}
    (h : ∀ a ∈ v.1.support, gammaBasis a ∈ reducibleTo g) : v ∈ reducibleTo g := by
  rw [eq_sum_basis v]
  refine (reducibleTo g).add_mem ((reducibleTo g).sum_mem fun a ha => ?_)
    ((reducibleTo g).zsmul_mem (sqrtPiBasis_mem_reducibleTo g) _)
  exact (reducibleTo g).zsmul_mem (h a ha) _

/-- **Reduction theorem.** If every `Γ(a)` in the support reduces to `Γ(g)` and `π`, and the only
algebraic monomial `Γ(g)^X π^{Y/2}` is trivial, then an algebraic admissible monomial lies in the
saturation of the standard relations (with multiplier `2`). -/
theorem mem_saturation_of_reducibleTo {g : ℚ} (hg : Admissible g)
    (hind : ∀ X Y : ℤ, IsAlgebraic ℚ (Gamma (g : ℂ) ^ X * (π : ℂ) ^ ((Y : ℂ) / 2)) →
      X = 0 ∧ Y = 0)
    {v : GammaMonomial} (hv : IsAdmissible v) (hred : v ∈ reducibleTo g)
    (halg : IsAlgebraic ℚ (gammaMonomialValue v)) : v ∈ saturation := by
  obtain ⟨x, y, hD⟩ := hred
  obtain ⟨hDstd, hDadm, hDalg, hD0⟩ := hD
  set T : GammaMonomial := x • gammaBasis g + y • sqrtPiBasis with hTdef
  have hT : T = (Finsupp.single g x, y) := by
    ext a <;> simp [hTdef, gammaBasis, sqrtPiBasis]
  have hTadm : IsAdmissible T := by
    rw [hT]; intro a ha
    have : a = g := by simpa using Finsupp.support_single_subset ha
    exact this ▸ hg
  have hTval : gammaMonomialValue T = Gamma (g : ℂ) ^ x * (π : ℂ) ^ ((y : ℂ) / 2) := by
    rw [hT]; simp [gammaMonomialValue, Finsupp.prod_single_index, mul_comm]
  have hsplit : (2 : ℤ) • v = ((2 : ℤ) • v - T) + T := by abel
  have hval : gammaMonomialValue v * gammaMonomialValue v =
      gammaMonomialValue ((2 : ℤ) • v - T) * gammaMonomialValue T := by
    rw [← gammaMonomialValue_add hDadm hTadm, ← hsplit, two_zsmul, gammaMonomialValue_add hv hv]
  have hTalg : IsAlgebraic ℚ (gammaMonomialValue T) := by
    have : gammaMonomialValue T =
        gammaMonomialValue v * gammaMonomialValue v * (gammaMonomialValue ((2 : ℤ) • v - T))⁻¹ := by
      rw [hval]; field_simp
    rw [this]; exact (halg.mul halg).mul hDalg.inv
  rw [hTval] at hTalg
  obtain ⟨rfl, rfl⟩ := hind x y hTalg
  refine ⟨2, by norm_num, ?_⟩
  have : T = 0 := by rw [hTdef]; simp
  rw [this, sub_zero, two_zsmul] at hDstd
  rwa [two_nsmul]

/-- Squaring: `Γ(g)^X π^{Y/2}` algebraic forces `X = Y = 0` once `π, Γ(g)` are algebraically
independent. -/
theorem eq_zero_of_isAlgebraic_gamma_pi {c : ℂ}
    (h : AlgebraicIndependent ℚ ![(π : ℂ), c]) (X Y : ℤ)
    (halg : IsAlgebraic ℚ (c ^ X * (π : ℂ) ^ ((Y : ℂ) / 2))) : X = 0 ∧ Y = 0 := by
  have h2 : IsAlgebraic ℚ ((π : ℂ) ^ Y * c ^ (2 * X)) := by
    have hsq := halg.mul halg
    convert hsq using 1
    have hp : ((π : ℂ) ^ ((Y : ℂ) / 2)) * ((π : ℂ) ^ ((Y : ℂ) / 2)) = (π : ℂ) ^ Y := by
      rw [← sq, ← cpow_nat_mul]
      have : ((2 : ℕ) : ℂ) * ((Y : ℂ) / 2) = (Y : ℂ) := by push_cast; ring
      rw [this, cpow_intCast]
    rw [two_mul, zpow_add₀ (by
      intro hc; apply h.transcendental 1; simp [hc]; exact isAlgebraic_zero), ← hp]
    ring
  obtain ⟨hY, hX⟩ := eq_zero_of_isAlgebraic_zpow_mul_zpow h h2
  exact ⟨by omega, hY⟩

/-! ### The tables for `g = 1/3` (denominators dividing 6) and `g = 1/4` (dividing 4) -/

theorem reflectionRel_third_mem :
    gammaBasis (1 / 3) + gammaBasis (2 / 3) - (2 : ℤ) • sqrtPiBasis ∈ goodRelations := by
  have h := reflectionRel_mem_goodRelations (not_int_one_div (n := 3) (by norm_num))
  rw [reflectionRel_eq] at h
  have e : (1 : ℚ) - 1 / 3 = 2 / 3 := by norm_num
  push_cast at h; rwa [e] at h

theorem reflectionRel_sixth_mem :
    gammaBasis (1 / 6) + gammaBasis (5 / 6) - (2 : ℤ) • sqrtPiBasis ∈ goodRelations := by
  have h := reflectionRel_mem_goodRelations (not_int_one_div (n := 6) (by norm_num))
  rw [reflectionRel_eq] at h
  have e : (1 : ℚ) - 1 / 6 = 5 / 6 := by norm_num
  push_cast at h; rwa [e] at h

theorem reflectionRel_quarter_mem :
    gammaBasis (1 / 4) + gammaBasis (3 / 4) - (2 : ℤ) • sqrtPiBasis ∈ goodRelations := by
  have h := reflectionRel_mem_goodRelations (not_int_one_div (n := 4) (by norm_num))
  rw [reflectionRel_eq] at h
  have e : (1 : ℚ) - 1 / 4 = 3 / 4 := by norm_num
  push_cast at h; rwa [e] at h

theorem multiplication_sixth_mem :
    gammaBasis (1 / 6) + gammaBasis (2 / 3) - gammaBasis (1 / 3) - sqrtPiBasis ∈ goodRelations := by
  rw [← multiplicationRel_two_one_sixth]; exact multiplicationRel_two_one_sixth_mem_goodRelations

/-- `2Γ(2/3) ≡ −2Γ(1/3) + 4·π^{1/2}` (reflection at `1/3`). -/
theorem gammaBasis_two_thirds_mem : gammaBasis (2 / 3) ∈ reducibleTo (1 / 3) := by
  refine ⟨-2, 4, ?_⟩
  convert goodRelations.zsmul_mem reflectionRel_third_mem 2 using 1
  simp only [smul_sub, smul_add, smul_smul]; abel

/-- `2Γ(1/6) ≡ 4Γ(1/3) − 2·π^{1/2}` (duplication at `1/6`, reflection at `1/3`). -/
theorem gammaBasis_one_sixth_mem : gammaBasis (1 / 6) ∈ reducibleTo (1 / 3) := by
  refine ⟨4, -2, ?_⟩
  convert goodRelations.sub_mem (goodRelations.zsmul_mem multiplication_sixth_mem 2)
    (goodRelations.zsmul_mem reflectionRel_third_mem 2) using 1
  simp only [smul_sub, smul_add, smul_smul]; abel

/-- `2Γ(5/6) ≡ −4Γ(1/3) + 6·π^{1/2}` (reflection at `1/6` and `1/3`, duplication at `1/6`). -/
theorem gammaBasis_five_sixths_mem : gammaBasis (5 / 6) ∈ reducibleTo (1 / 3) := by
  refine ⟨-4, 6, ?_⟩
  convert goodRelations.zsmul_mem (goodRelations.add_mem (goodRelations.sub_mem
    reflectionRel_sixth_mem multiplication_sixth_mem) reflectionRel_third_mem) 2 using 1
  simp only [smul_sub, smul_add, smul_smul]; abel

/-- `2Γ(3/4) ≡ −2Γ(1/4) + 4·π^{1/2}` (reflection at `1/4`). -/
theorem gammaBasis_three_quarters_mem : gammaBasis (3 / 4) ∈ reducibleTo (1 / 4) := by
  refine ⟨-2, 4, ?_⟩
  convert goodRelations.zsmul_mem reflectionRel_quarter_mem 2 using 1
  simp only [smul_sub, smul_add, smul_smul]; abel

/-- Reduce `a` to its representative `r ∈ (0, 1]`, keeping `r·N ∈ ℤ`. -/
theorem gammaBasis_mem_reducibleTo_of_unit {g : ℚ} {N : ℕ} (hN0 : 0 < N) {a : ℚ}
    (ha : Admissible a) (hN : ∃ z : ℤ, a * N = z)
    (hunit : ∀ k : ℤ, 0 < k → k ≤ N → gammaBasis (k / N) ∈ reducibleTo g) :
    gammaBasis a ∈ reducibleTo g := by
  obtain ⟨r, hr0, hr1, ⟨m, hm⟩, hgood⟩ := exists_unit_representative ha
  obtain ⟨z, hz⟩ := hN
  have hNq : (0 : ℚ) < N := by exact_mod_cast hN0
  set k : ℤ := z - m * N with hk
  have hrk : r = k / N := by
    rw [hk]; push_cast; rw [← hz, hm]; field_simp; ring
  have hk0 : 0 < k := by
    have : (0 : ℚ) < k := by rw [hrk] at hr0; exact (div_pos_iff_of_pos_right hNq).mp hr0
    exact_mod_cast this
  have hkN : k ≤ N := by
    have : (k : ℚ) ≤ N := by rw [hrk] at hr1; exact (div_le_one hNq).mp hr1
    exact_mod_cast this
  have hsum : gammaBasis a = (gammaBasis a - gammaBasis r) + gammaBasis r := by abel
  rw [hsum]
  exact (reducibleTo g).add_mem (goodRelations_le_reducibleTo g hgood) (hrk ▸ hunit k hk0 hkN)

/-- Every `Γ(k/6)`, `1 ≤ k ≤ 6`, reduces to `Γ(1/3)` and `π`. -/
theorem gammaBasis_sixths_mem (k : ℤ) (hk0 : 0 < k) (hk : k ≤ (6 : ℕ)) :
    gammaBasis (k / (6 : ℕ)) ∈ reducibleTo (1 / 3) := by
  push_cast at hk ⊢
  interval_cases k <;> norm_num
  · exact gammaBasis_one_sixth_mem
  · exact gammaBasis_self_mem_reducibleTo _
  · exact gammaBasis_half_mem_reducibleTo _
  · exact gammaBasis_two_thirds_mem
  · exact gammaBasis_five_sixths_mem
  · exact gammaBasis_one_mem_reducibleTo _

/-- Every `Γ(k/4)`, `1 ≤ k ≤ 4`, reduces to `Γ(1/4)` and `π`. -/
theorem gammaBasis_quarters_mem (k : ℤ) (hk0 : 0 < k) (hk : k ≤ (4 : ℕ)) :
    gammaBasis (k / (4 : ℕ)) ∈ reducibleTo (1 / 4) := by
  push_cast at hk ⊢
  interval_cases k <;> norm_num
  · exact gammaBasis_self_mem_reducibleTo _
  · exact gammaBasis_half_mem_reducibleTo _
  · exact gammaBasis_three_quarters_mem
  · exact gammaBasis_one_mem_reducibleTo _

/-! ### Rohrlich–Lang with bounded denominators -/

/-- **Rohrlich–Lang for denominator `N`**: an admissible monomial in `π` and the `Γ(a)` with
`a ∈ (1/N)ℤ` whose value is algebraic lies in the saturation of the standard relations. -/
def RohrlichLangDenominator (N : ℕ) : Prop :=
  ∀ v : GammaMonomial, IsAdmissible v → (∀ a ∈ v.1.support, ∃ z : ℤ, a * N = z) →
    IsAlgebraic ℚ (gammaMonomialValue v) → v ∈ saturation

/-- The full conjecture implies every denominator instance. -/
theorem rohrlichLangDenominator_of_conjecture (h : RohrlichLangConjecture) (N : ℕ) :
    RohrlichLangDenominator N :=
  fun v hv _ halg => h v hv halg

/-- Denominator `N` follows from any multiple `M` of `N`. -/
theorem RohrlichLangDenominator.of_dvd {N M : ℕ} (hNM : N ∣ M) (h : RohrlichLangDenominator M) :
    RohrlichLangDenominator N := by
  obtain ⟨c, rfl⟩ := hNM
  intro v hv hS halg
  refine h v hv (fun a ha => ?_) halg
  obtain ⟨z, hz⟩ := hS a ha
  exact ⟨z * c, by push_cast; rw [← hz]; ring⟩

/-- The reduction step: `RohrlichLangDenominator N` from a single `Γ(g)` independent of `π` to
which all `Γ(k/N)`, `1 ≤ k ≤ N`, reduce. -/
theorem rohrlichLangDenominator_of_reduction {g : ℚ} (hg : 0 < g) {N : ℕ} (hN : 0 < N)
    (hind : AlgebraicIndependent ℚ ![(π : ℂ), Gamma (g : ℂ)])
    (hunit : ∀ k : ℤ, 0 < k → k ≤ N → gammaBasis (k / N) ∈ reducibleTo g) :
    RohrlichLangDenominator N := by
  intro v hv hS halg
  refine mem_saturation_of_reducibleTo (admissible_of_pos hg)
    (fun X Y hXY => eq_zero_of_isAlgebraic_gamma_pi hind X Y hXY) hv ?_ halg
  exact mem_reducibleTo_of_support fun a ha =>
    gammaBasis_mem_reducibleTo_of_unit hN (hv a ha) (hS a ha) hunit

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

/-- Drop the middle entry of an algebraically independent triple. -/
theorem algebraicIndependent_pair_of_triple {x y z : ℂ} (h : AlgebraicIndependent ℚ ![x, y, z]) :
    AlgebraicIndependent ℚ ![x, z] := by
  have hinj : Function.Injective (![0, 2] : Fin 2 → Fin 3) := by
    intro i j hij; fin_cases i <;> fin_cases j <;> simp_all
  have := h.comp _ hinj
  convert this using 1
  funext i; fin_cases i <;> rfl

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
    h.algebraicIndependent gammaBasis_sixths_mem

/-- **Rohrlich–Lang for denominators dividing 4**, from Chudnovsky's `π, Γ(1/4)`. -/
theorem rohrlichLangDenominator_four [h : ChudnovskyOneFourth] : RohrlichLangDenominator 4 :=
  rohrlichLangDenominator_of_reduction (g := 1 / 4) (by norm_num) (by norm_num)
    h.algebraicIndependent gammaBasis_quarters_mem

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
  rw [betaMonomial, sub_eq_add_neg, gammaMonomialValue_add (IsAdmissible.add Aa Ab)
    (IsAdmissible.neg Aab), gammaMonomialValue_add Aa Ab, gammaMonomialValue_neg,
    gammaMonomialValue_gammaBasis, gammaMonomialValue_gammaBasis,
    gammaMonomialValue_gammaBasis, ← div_eq_mul_inv] at halg
  exact h.transcendental a b ha hb hab halg

end

end QOU.Transcendental.Zeta.GammaStandard
