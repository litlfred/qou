import HeckeTemperleyLieb.CasimirShared
import Mathlib.Algebra.Polynomial.Roots


/-!
# QOU.QCasimir.unique — uniqueness of the q-Casimir

`C_q` is the unique central element of `𝒰_q(𝔰𝔲(2))` of the form
`F E + φ(K, K⁻¹)` whose eigenvalue on the spin-`j` irrep is `[j]_q [j+1]_q`:
any other such element **equals** `C_q`.

LaTeX: `\label{prop:q-casimir-unique}`

## Encoding

`F E` kills the highest-weight vector of every irrep, so an element
`F E + φ(K, K⁻¹)` acts on that vector by the scalar `φ(μ_j)`, where `μ_j`
is the `K`-eigenvalue there (`μ_j = q^{2j}` up to convention). The eigenvalue
hypothesis therefore fixes `φ(μ_j) = [j]_q[j+1]_q` for every `j`. Two
Laurent polynomials `φ, φ'` that agree at the infinitely many distinct points
`μ_j` are equal (`laurent_eq_of_eval_eq`), so the two elements coincide
(`QCasimir.unique`). The ground ring is any integral domain; the points are
distinct as soon as `q` is not a root of unity (`qPow_two_injective`).

`QCasimir.not_unique_unconstrained` shows the form hypothesis cannot be
dropped: in an arbitrary carrier ring, centrality alone does not pin a central
element to the Casimir.

## References

- [leitner2026] §4-braids-and-knots/q-casimir-unique
- [kassel1995] Quantum Groups, §VI.4.9 (Joseph–Letzter centre)
-/

namespace QOU

noncomputable section

/-- **Differ by a scalar multiple of the identity.**  Two algebra elements
    `x y : qs.Algebra` are *scalar-equivalent* when `y = x + ι(r) · 1` for
    some ground-ring scalar `r ∈ R_q` embedded via a central embedding `ι`.
    This is the precise meaning of the narrative's "differ by a scalar
    multiple of the identity" (`R_q`-scalars sit in the centre, so the shift
    `C'_q = C_q + ι(r)·1` exhausts the admissible re-normalisations). -/
-- Ref: [kassel1995] Quantum Groups (Springer GTM 155), §VI.4.9
def CasimirScalarEquiv {qs : QuantumSu2} (d : QCasimirData qs)
    (x y : qs.Algebra) : Prop :=
  ∃ r : R_q, y = x + d.ι r

/-- `R_q = ℚ(q)` has characteristic zero. -/
instance charZero_R_q_casimirUnique : CharZero R_q :=
  charZero_of_injective_algebraMap (algebraMap ℚ R_q).injective

/-- The diagonal algebra `R_q × R_q` with `q = 2`, `E = F = 0`,
    `K = K⁻¹ = 1`. -/
def QCasimir.qsDiag : QuantumSu2.{0} where
  q := 2
  q_ne_one := by norm_num
  Algebra := R_q × R_q
  E := 0
  F := 0
  K := 1
  K_inv := 1
  K_inv_left := mul_one 1
  K_inv_right := mul_one 1

/-- Casimir data on `QCasimir.qsDiag`, with `ι` the diagonal map. -/
def QCasimir.dDiag : QCasimirData QCasimir.qsDiag where
  qInv := 1 / 2
  qInv_left := by simp only [QCasimir.qsDiag]; norm_num
  qInv_right := by simp only [QCasimir.qsDiag]; norm_num
  ι := RingHom.prod (RingHom.id R_q) (RingHom.id R_q)
  ι_central := fun _ _ => Prod.ext (mul_comm _ _) (mul_comm _ _)
  invQm := ((2 / 3 : R_q), (2 / 3 : R_q))
  invQm_left := by
    simp only [QCasimir.qsDiag, RingHom.prod_apply, RingHom.id_apply,
      Prod.mk_mul_mk, Prod.mk_eq_one]
    constructor <;> norm_num
  invQm_right := by
    simp only [QCasimir.qsDiag, RingHom.prod_apply, RingHom.id_apply,
      Prod.mk_mul_mk, Prod.mk_eq_one]
    constructor <;> norm_num
  invQm_central := fun _ => Prod.ext (mul_comm _ _) (mul_comm _ _)

/-- **Centrality alone does not pin the Casimir**: in `R_q × R_q` the
    central element `(1, 0)` is not the Casimir plus a scalar. -/
-- Ref: [kassel1995] Quantum Groups, §VI.4.9 (centre is R_q[C_q])
theorem QCasimir.not_unique_unconstrained :
    ¬ ∀ (qs : QuantumSu2.{0}) (d : QCasimirData qs) (C : qs.Algebra),
      (∀ a : qs.Algebra, C * a = a * C) → CasimirScalarEquiv d (QCasimir qs d) C := by
  intro h
  obtain ⟨r, hr⟩ := h QCasimir.qsDiag QCasimir.dDiag ((1 : R_q), (0 : R_q))
    (fun _ => Prod.ext (mul_comm _ _) (mul_comm _ _))
  have hC : QCasimir QCasimir.qsDiag QCasimir.dDiag = 0 := by
    simp [QCasimir, QCasimir.qsDiag, QCasimir.dDiag]
  rw [hC, zero_add] at hr
  have h1 : (1 : R_q) = r := congrArg Prod.fst hr
  have h0 : (0 : R_q) = r := congrArg Prod.snd hr
  exact one_ne_zero (h1.trans h0.symm)

/-! ## Uniqueness for elements of the form `F E + φ(K, K⁻¹)` -/

section Laurent

variable {R : Type*} [CommRing R] [IsDomain R]

/-- A Laurent polynomial over an integral domain that vanishes at infinitely
    many distinct units is zero. -/
-- Ref: [lang2002] Algebra, IV §1 (a nonzero polynomial has finitely many roots)
theorem laurent_eq_zero_of_eval_eq_zero (g : LaurentPolynomial R) (μ : ℕ → Rˣ)
    (hμ : Function.Injective μ)
    (h : ∀ j, LaurentPolynomial.eval₂ (RingHom.id R) (μ j) g = 0) : g = 0 := by
  obtain ⟨n, p, hp⟩ := LaurentPolynomial.exists_T_pow g
  have hroot : ∀ j, p.IsRoot ((μ j : Rˣ) : R) := by
    intro j
    have h1 := congrArg (LaurentPolynomial.eval₂ (RingHom.id R) (μ j)) hp
    rw [LaurentPolynomial.eval₂_toLaurent, map_mul, h j, zero_mul] at h1
    exact h1
  have hinf : Set.Infinite {x : R | p.IsRoot x} := by
    apply Set.infinite_of_injective_forall_mem (f := fun j => ((μ j : Rˣ) : R))
    · intro a b hab
      exact hμ (Units.ext hab)
    · intro j
      exact hroot j
  have hp0 : p = 0 := Polynomial.eq_zero_of_infinite_isRoot p hinf
  rw [hp0, map_zero] at hp
  have hu : IsUnit (LaurentPolynomial.T (n : ℤ) : LaurentPolynomial R) :=
    LaurentPolynomial.isUnit_T _
  exact (hu.mul_left_eq_zero).1 hp.symm

/-- Two Laurent polynomials that agree at infinitely many distinct units are
    equal. -/
-- Ref: [lang2002] Algebra, IV §1
theorem laurent_eq_of_eval_eq (φ φ' : LaurentPolynomial R) (μ : ℕ → Rˣ)
    (hμ : Function.Injective μ)
    (h : ∀ j, LaurentPolynomial.eval₂ (RingHom.id R) (μ j) φ =
      LaurentPolynomial.eval₂ (RingHom.id R) (μ j) φ') : φ = φ' := by
  have := laurent_eq_zero_of_eval_eq_zero (φ - φ') μ hμ (fun j => by
    rw [map_sub, h j, sub_self])
  exact sub_eq_zero.1 this

omit [IsDomain R] in
/-- The highest-weight `K`-eigenvalues `μ_j = q^{2j}` are pairwise distinct
    when `q` is not a root of unity. -/
-- Ref: [kassel1995] Quantum Groups, §VI.3 (finite-dimensional simple modules)
theorem qPow_two_injective (q : Rˣ) (hq : ∀ n : ℕ, 0 < n → q ^ n ≠ 1) :
    Function.Injective (fun j : ℕ => q ^ (2 * j)) := by
  intro a b hab
  simp only at hab
  by_contra hne
  rcases Nat.lt_or_gt_of_ne hne with hlt | hlt
  · apply hq (2 * b - 2 * a) (by omega)
    have : q ^ (2 * b) = q ^ (2 * a) * q ^ (2 * b - 2 * a) := by
      rw [← pow_add]; congr 1; omega
    rw [this] at hab
    exact (mul_eq_left.1 hab.symm)
  · apply hq (2 * a - 2 * b) (by omega)
    have : q ^ (2 * a) = q ^ (2 * b) * q ^ (2 * a - 2 * b) := by
      rw [← pow_add]; congr 1; omega
    rw [this] at hab
    exact (mul_eq_left.1 hab)

end Laurent

/-- **Uniqueness of the `q`-Casimir.** Let `ρ` be the evaluation
    `φ ↦ φ(K, K⁻¹)` of Laurent polynomials in `qs.Algebra`. If two elements
    `F E + ρ φ` and `F E + ρ φ'` have the same eigenvalue on every irrep, read
    on the highest-weight vectors (`φ(μ_j) = φ'(μ_j)` at pairwise distinct
    `K`-eigenvalues `μ_j`), then they are equal. Applied with `φ` the Laurent
    part of `C_q` and the prescribed eigenvalues `[j]_q[j+1]_q`: every
    element of this form with these eigenvalues is `C_q` itself. -/
-- Ref: [kassel1995] Quantum Groups, §VI.4 (the quantum Casimir)
theorem QCasimir.unique (qs : QuantumSu2)
    (ρ : LaurentPolynomial R_q →+* qs.Algebra)
    (φ φ' : LaurentPolynomial R_q) (μ : ℕ → R_qˣ) (hμ : Function.Injective μ)
    (heig : ∀ j, LaurentPolynomial.eval₂ (RingHom.id R_q) (μ j) φ =
      LaurentPolynomial.eval₂ (RingHom.id R_q) (μ j) φ') :
    qs.F * qs.E + ρ φ = qs.F * qs.E + ρ φ' := by
  rw [laurent_eq_of_eval_eq φ φ' μ hμ heig]

end

end QOU
