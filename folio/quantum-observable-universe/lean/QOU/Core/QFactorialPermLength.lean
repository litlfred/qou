import QOU.Core.InvarianceCoefficients
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Perm
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Order.Interval.Finset.Fin
import Mathlib.Tactic.Ring

/-!
# QOU.Core.QFactorialPermLength — `∑_σ q^{inv σ} = [n]_q!`

The Mahonian identity over any commutative ring: the generating function of the inversion number
on `Equiv.Perm (Fin n)` is the `q`-factorial `qFactPoly q n`.

Proof: `insertPerm p τ` inserts a new first value `p` into the permutation `τ` of `Fin n`
(`σ 0 = p`, `σ (succ x) = p.succAbove (τ x)`, order-preserving on the tail). It is a bijection
`Fin (n+1) × Perm (Fin n) → Perm (Fin (n+1))` (injective, equal cardinality), and
`inv (insertPerm p τ) = p + inv τ`. Summing, `[n+1]_q · [n]_q!`.

(`Equiv.Perm.decomposeFin` is not used: it composes with `swap 0 p`, which does not preserve the
relative order of the tail, so it does not shift the inversion count by `p`.)

No empirical value enters this file.
-/

namespace QOU.Core.QFactorialPermLength

open QOU.Mass.QHookDimensionBalanced (qIntPoly qFactPoly)

open Finset QOU.Core.InvarianceCoefficients

/-- The inversion number: pairs `i < j` with `σ j < σ i`. -/
def inv {n : ℕ} (σ : Equiv.Perm (Fin n)) : ℕ :=
  #{ij : Fin n × Fin n | ij.1 < ij.2 ∧ σ ij.2 < σ ij.1}

/-- Insert the value `p` in front of `τ`: `0 ↦ p`, `succ x ↦ p.succAbove (τ x)`. -/
def insertPerm {n : ℕ} (p : Fin (n + 1)) (τ : Equiv.Perm (Fin n)) : Equiv.Perm (Fin (n + 1)) :=
  ((finSuccEquiv' 0).trans (Equiv.optionCongr τ)).trans (finSuccEquiv' p).symm

theorem insertPerm_zero {n : ℕ} (p : Fin (n + 1)) (τ : Equiv.Perm (Fin n)) :
    insertPerm p τ 0 = p := by
  simp [insertPerm]

theorem insertPerm_succ {n : ℕ} (p : Fin (n + 1)) (τ : Equiv.Perm (Fin n)) (x : Fin n) :
    insertPerm p τ x.succ = p.succAbove (τ x) := by
  simp [insertPerm, finSuccEquiv'_zero, finSuccEquiv'_symm_some]

theorem insertPerm_injective {n : ℕ} :
    Function.Injective (fun pt : Fin (n + 1) × Equiv.Perm (Fin n) => insertPerm pt.1 pt.2) := by
  rintro ⟨p, τ⟩ ⟨p', τ'⟩ h
  have h0 : p = p' := by
    have := congrArg (fun σ : Equiv.Perm (Fin (n + 1)) => σ 0) h
    simpa [insertPerm_zero] using this
  subst h0
  have : τ = τ' := by
    ext x
    have := congrArg (fun σ : Equiv.Perm (Fin (n + 1)) => σ x.succ) h
    simp only [insertPerm_succ] at this
    exact congrArg Fin.val (Fin.succAbove_right_injective this)
  rw [this]

theorem insertPerm_bijective {n : ℕ} :
    Function.Bijective (fun pt : Fin (n + 1) × Equiv.Perm (Fin n) => insertPerm pt.1 pt.2) := by
  rw [Fintype.bijective_iff_injective_and_card]
  refine ⟨insertPerm_injective, ?_⟩
  simp [Fintype.card_perm, Nat.factorial_succ]

/-- Inserting `p` in front adds exactly `p` inversions. -/
theorem inv_insertPerm {n : ℕ} (p : Fin (n + 1)) (τ : Equiv.Perm (Fin n)) :
    inv (insertPerm p τ) = (p : ℕ) + inv τ := by
  have hfirst : ∑ y : Fin n, (if p.succAbove (τ y) < p then 1 else 0) = (p : ℕ) := by
    have h1 : ∀ y : Fin n, (p.succAbove (τ y) < p) ↔ ((τ y).castSucc < p) := fun y =>
      Fin.succAbove_lt_iff_castSucc_lt p (τ y)
    simp_rw [h1]
    rw [Equiv.sum_comp τ (fun z : Fin n => if z.castSucc < p then 1 else 0)]
    rw [← Finset.card_filter]
    have : (univ.filter fun z : Fin n => z.castSucc < p) = (Finset.Iio p).preimage Fin.castSucc
        (Fin.castSucc_injective n).injOn := by
      ext z; simp
    have hc : #(univ.filter fun z : Fin n => z.castSucc < p) = (p : ℕ) := by
      rw [← Fin.card_Iio p]
      refine Finset.card_bij (fun z _ => z.castSucc) ?_ ?_ ?_
      · intro z hz; simpa using hz
      · intro a _ b _ hab; exact Fin.castSucc_injective n hab
      · intro b hb
        have hb' : b < p := by simpa using hb
        have hbn : (b : ℕ) < n := lt_of_lt_of_le hb' (Nat.lt_succ_iff.mp p.2)
        exact ⟨⟨b, hbn⟩, by simpa using hb', by ext; simp⟩
    exact hc
  unfold inv
  simp only [Finset.card_filter, Fintype.sum_prod_type, Fin.sum_univ_succ, insertPerm_zero,
    insertPerm_succ]
  simp only [Fin.not_lt_zero, false_and, if_false, zero_add,
    Fin.succ_pos, true_and, Fin.succ_lt_succ_iff, Fin.strictMono_succAbove _ |>.lt_iff_lt]
  rw [hfirst]

/-- Mahonian identity: `∑_σ q^{inv σ} = [n]_q!`. -/
theorem sum_perm_q_pow_inv_eq_qfact {R : Type*} [CommRing R] (q : R) (n : ℕ) :
    ∑ σ : Equiv.Perm (Fin n), q ^ inv σ = qFactPoly q n := by
  induction n with
  | zero => simp [inv, qFactPoly]
  | succ n ih =>
    rw [← Fintype.sum_bijective _ insertPerm_bijective
      (fun pt : Fin (n + 1) × Equiv.Perm (Fin n) => q ^ ((pt.1 : ℕ) + inv pt.2))
      (fun σ => q ^ inv σ) (fun pt => by simp [inv_insertPerm])]
    rw [Fintype.sum_prod_type]
    simp only [pow_add]
    simp_rw [← Finset.mul_sum, ← Finset.sum_mul]
    rw [ih, qfact_succ, mul_comm]
    congr 1
    rw [qIntPoly, Fin.sum_univ_eq_sum_range (fun i => q ^ i) (n + 1)]

/-- `n = 2`: `1 + q`. -/
theorem sum_perm_q_pow_inv_two {R : Type*} [CommRing R] (q : R) :
    ∑ σ : Equiv.Perm (Fin 2), q ^ inv σ = 1 + q := by
  rw [sum_perm_q_pow_inv_eq_qfact]
  simp [qFactPoly, qIntPoly, Finset.sum_range_succ, Finset.prod_range_succ]

/-- `n = 3`: `(1 + q)(1 + q + q²)`. -/
theorem sum_perm_q_pow_inv_three {R : Type*} [CommRing R] (q : R) :
    ∑ σ : Equiv.Perm (Fin 3), q ^ inv σ = (1 + q) * (1 + q + q ^ 2) := by
  rw [sum_perm_q_pow_inv_eq_qfact]
  simp [qFactPoly, qIntPoly, Finset.sum_range_succ, Finset.prod_range_succ]

/-- `n = 4`: `(1 + q)(1 + q + q²)(1 + q + q² + q³)`. -/
theorem sum_perm_q_pow_inv_four {R : Type*} [CommRing R] (q : R) :
    ∑ σ : Equiv.Perm (Fin 4), q ^ inv σ = (1 + q) * (1 + q + q ^ 2) * (1 + q + q ^ 2 + q ^ 3) := by
  rw [sum_perm_q_pow_inv_eq_qfact]
  simp [qFactPoly, qIntPoly, Finset.sum_range_succ, Finset.prod_range_succ]

end QOU.Core.QFactorialPermLength
