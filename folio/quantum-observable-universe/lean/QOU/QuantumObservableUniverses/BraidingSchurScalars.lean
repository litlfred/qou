import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum

/-!
# The braiding on `V ⊗ V` acts by two scalars and satisfies the Hecke relation

Setting of `conj:braiding-eigenvalue-extraction-conjecture`, ring-first. Let `A` be an
algebra over a commutative ring `K` (think `A = End(V ⊗ V)`) with two complementary
orthogonal idempotents `e₊, e₋` (the projections onto `S²V` and `Λ²V`) that span `A`:
every element is `a e₊ + b e₋`. This is the semisimple setting of the conjecture:
`V ⊗ V = S²V ⊕ Λ²V` with two non-isomorphic simple summands, each with endomorphisms `K`,
so `End(V ⊗ V)` is two-dimensional (Schur's lemma).

* `acts_by_scalars` — any `β ∈ A` is `λ₊ e₊ + λ₋ e₋` and acts on the two summands by
  `λ₊`, `λ₋`: `β e₊ = λ₊ e₊`, `β e₋ = λ₋ e₋`.
* `hecke_relation` — in the Hecke normalisation `λ₊ λ₋ = −1`, with `q = λ₊` (a unit, with
  inverse `−λ₋`): `(β − q)(β + q⁻¹) = 0`.
* `sq_eq_one_of_symmetric` — if moreover `β² = 1` and `e₊ ≠ 0` over a ring without
  `K`-torsion on `e₊` (`a • e₊ = 0 → a = 0`), then `q² = 1`; over a domain `q = 1` or
  `q = −1`. The value `q = −1` does occur (`β = −e₊ + e₋`, minus the flip), so a symmetric
  braiding forces `q² = 1`, not `q = 1`.

No division: `q⁻¹` is the element `−λ₋`.
-/

set_option autoImplicit false

namespace QOU.BraidingSchur

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- Two complementary orthogonal idempotents spanning `A`. -/
structure TwoBlock (K A : Type*) [CommRing K] [Ring A] [Algebra K A] where
  ep : A
  em : A
  ep_idem : ep * ep = ep
  em_idem : em * em = em
  ep_em : ep * em = 0
  em_ep : em * ep = 0
  sum_one : ep + em = 1
  span : ∀ x : A, ∃ a b : K, x = a • ep + b • em

variable (P : TwoBlock K A)

/-- **The braiding acts on each summand by a scalar.** -/
theorem acts_by_scalars (β : A) :
    ∃ lp lm : K, β = lp • P.ep + lm • P.em ∧ β * P.ep = lp • P.ep ∧ β * P.em = lm • P.em := by
  obtain ⟨lp, lm, hb⟩ := P.span β
  refine ⟨lp, lm, hb, ?_, ?_⟩
  · rw [hb, add_mul, smul_mul_assoc, smul_mul_assoc, P.ep_idem, P.em_ep, smul_zero, add_zero]
  · rw [hb, add_mul, smul_mul_assoc, smul_mul_assoc, P.em_idem, P.ep_em, smul_zero, zero_add]

/-- **The Hecke relation.** If `β = λ₊ e₊ + λ₋ e₋` with `λ₊ λ₋ = −1`, then with `q = λ₊` and
`q⁻¹ = −λ₋` (so `q q⁻¹ = 1`): `(β − q)(β + q⁻¹) = 0`. -/
theorem hecke_relation (lp lm : K) (hnorm : lp * lm = -1) :
    lp * (-lm) = 1 ∧
      ((lp • P.ep + lm • P.em) - algebraMap K A lp) *
        ((lp • P.ep + lm • P.em) + algebraMap K A (-lm)) = 0 := by
  refine ⟨by linear_combination -hnorm, ?_⟩
  have h1 : algebraMap K A lp = lp • P.ep + lp • P.em := by
    rw [← smul_add, P.sum_one, Algebra.algebraMap_eq_smul_one]
  have h2 : algebraMap K A (-lm) = (-lm) • P.ep + (-lm) • P.em := by
    rw [← smul_add, P.sum_one, Algebra.algebraMap_eq_smul_one]
  rw [h1, h2]
  have e1 : lp • P.ep + lm • P.em - (lp • P.ep + lp • P.em) = (lm - lp) • P.em := by
    rw [sub_smul]; abel
  have e2 : lp • P.ep + lm • P.em + ((-lm) • P.ep + (-lm) • P.em) = (lp - lm) • P.ep := by
    rw [sub_smul, neg_smul, neg_smul]; abel
  rw [e1, e2, smul_mul_smul_comm, P.em_ep, smul_zero]

/-- **A symmetric braiding has `q² = 1`.** If `β = λ₊ e₊ + λ₋ e₋`, `β² = 1`, and scalars act
faithfully on `e₊`, then `λ₊² = 1`. -/
theorem sq_eq_one_of_symmetric (lp lm : K) (hsym : (lp • P.ep + lm • P.em) ^ 2 = 1)
    (hfaith : ∀ a : K, a • P.ep = 0 → a = 0) : lp ^ 2 = 1 := by
  have hsq : (lp • P.ep + lm • P.em) ^ 2 = (lp ^ 2) • P.ep + (lm ^ 2) • P.em := by
    rw [sq, add_mul, mul_add, mul_add, smul_mul_smul_comm, smul_mul_smul_comm,
      smul_mul_smul_comm, smul_mul_smul_comm, P.ep_idem, P.em_idem, P.ep_em, P.em_ep,
      smul_zero, smul_zero, add_zero, zero_add, sq, sq]
  rw [hsq, ← P.sum_one] at hsym
  have := congrArg (· * P.ep) hsym
  simp only [add_mul, smul_mul_assoc, P.ep_idem, P.em_ep, smul_zero, add_zero] at this
  have h0 : (lp ^ 2 - 1) • P.ep = 0 := by rw [sub_smul, one_smul, this, sub_self]
  exact sub_eq_zero.mp (hfaith _ h0)

/-- Over a domain, a symmetric braiding has `q = 1` or `q = −1`. -/
theorem eq_one_or_neg_one_of_symmetric {K : Type*} [CommRing K] [IsDomain K] [Algebra K A]
    (P : TwoBlock K A) (lp lm : K) (hsym : (lp • P.ep + lm • P.em) ^ 2 = 1)
    (hfaith : ∀ a : K, a • P.ep = 0 → a = 0) : lp = 1 ∨ lp = -1 := by
  have h := sq_eq_one_of_symmetric P lp lm hsym hfaith
  have h' : (lp - 1) * (lp + 1) = 0 := by linear_combination h
  rcases mul_eq_zero.mp h' with h1 | h1
  · left; linear_combination h1
  · right; linear_combination h1

/-- `q = −1` occurs: minus the flip `−e₊ + e₋` squares to `1` and is in the Hecke
normalisation. -/
theorem neg_one_occurs :
    ((-1 : K) • P.ep + (1 : K) • P.em) ^ 2 = 1 ∧ (-1 : K) * 1 = -1 := by
  refine ⟨?_, by ring⟩
  rw [sq, add_mul, mul_add, mul_add, smul_mul_smul_comm, smul_mul_smul_comm,
    smul_mul_smul_comm, smul_mul_smul_comm, P.ep_idem, P.em_idem, P.ep_em, P.em_ep,
    smul_zero, smul_zero, add_zero, zero_add, ← P.sum_one]
  norm_num

end QOU.BraidingSchur
