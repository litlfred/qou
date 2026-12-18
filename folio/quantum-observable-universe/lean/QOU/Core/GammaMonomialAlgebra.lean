import MathlibExt.GammaRationalRelations
import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.Algebra.Rat

/-!
# The exponent lattice of Γ-monomials: basis vectors, admissibility, algebraic independence

The algebraic part of `QOU.Transcendental.Zeta.GammaKnownCases`, moved here unchanged
(same names, same namespace): basis vectors `Γ(c)` and `π^{1/2}` of the group `GammaMonomial`
of `MathlibExt.GammaRationalRelations`, closure of admissibility under `+`/`-`, the
standard relations written in that basis, and the fact that algebraically independent
`p, u` admit no algebraic Laurent monomial `p^A u^B` with `(A, B) ≠ 0`. No value of `Γ`, `π`
or any archimedean function is involved.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.GammaStandard

open GammaRational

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

theorem admissible_of_pos {a : ℚ} (ha : 0 < a) : Admissible a := by
  intro n h
  have : (0 : ℚ) ≤ n := Nat.cast_nonneg n
  linarith

theorem not_int_one_div {n : ℕ} (hn : 2 ≤ n) : ∀ z : ℤ, (1 / n : ℚ) ≠ z := by
  intro z h
  have hn0 : (n : ℚ) ≠ 0 := by positivity
  have h1 : (z : ℚ) * n = 1 := by rw [← h]; exact one_div_mul_cancel hn0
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

/-- Drop the middle entry of an algebraically independent triple. -/
theorem algebraicIndependent_pair_of_triple {x y z : ℂ} (h : AlgebraicIndependent ℚ ![x, y, z]) :
    AlgebraicIndependent ℚ ![x, z] := by
  have hinj : Function.Injective (![0, 2] : Fin 2 → Fin 3) := by
    intro i j hij; fin_cases i <;> fin_cases j <;> simp_all
  have := h.comp _ hinj
  convert this using 1
  funext i; fin_cases i <;> rfl

end

end QOU.Transcendental.Zeta.GammaStandard
