import MathlibExt.StandardForm
import Mathlib.Data.Matrix.Block
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.LinearAlgebra.Matrix.Reindex

/-!
# Values of the standard form on anticommuting elements

* `StandardForm.IsSpinFamily`: a family of anticommuting self-adjoint elements with square `1`.
* `StandardForm.exists_isSpinFamily`: symmetric matrices of size `2 ^ n` that form such a family with
  `n` members, over any commutative ring.
* `StandardForm.IsSpinFamily.standardForm_cons`: with `2 m` members, the standard form of degree
  `2 m + 1` takes the value `(-1)^m (2m+1)! ω` on self-adjoint elements, if `star ω = (-1)^m ω`.
-/

open Equiv

namespace StandardForm

/-- A family of anticommuting self-adjoint elements with square `1`. -/
structure IsSpinFamily {ι A : Type*} [Ring A] [StarRing A] (v : ι → A) : Prop where
  star_eq (i : ι) : star (v i) = v i
  mul_self (i : ι) : v i * v i = 1
  anticommute (i j : ι) : i ≠ j → v i * v j = -(v j * v i)

namespace IsSpinFamily

variable {A : Type*} [Ring A] [StarRing A] {n : ℕ}

theorem comp {ι κ : Type*} {v : ι → A} (h : IsSpinFamily v) {f : κ → ι}
    (hf : Function.Injective f) : IsSpinFamily (v ∘ f) :=
  ⟨fun _ => h.1 _, fun _ => h.2 _, fun _ _ hij => h.3 _ _ (hf.ne hij)⟩

omit [StarRing A] in
theorem prod_mul (v : Fin n → A) (x : A) (h : ∀ i, v i * x = -(x * v i)) :
    (List.ofFn v).prod * x = (-1 : ℤˣ) ^ n • (x * (List.ofFn v).prod) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.ofFn_succ, List.prod_cons, mul_assoc, ih _ fun i => h _, mul_smul_comm, ← mul_assoc,
      h, pow_succ, mul_smul]
    simp [mul_assoc]

/-- The product of the family is self-adjoint up to a sign. -/
theorem star_prod : ∀ {n : ℕ} {v : Fin n → A} (_ : IsSpinFamily v),
    star (List.ofFn v).prod = Perm.sign (Fin.revPerm : Perm (Fin n)) • (List.ofFn v).prod
  | 0, _, _ => by simp [Subsingleton.elim (Fin.revPerm : Perm (Fin 0)) 1]
  | n + 1, v, h => by
    rw [List.ofFn_succ, List.prod_cons, star_mul,
      (show star (List.ofFn fun i => v (Fin.succ i)).prod = _ from
        star_prod (h.comp (Fin.succ_injective n))), h.1,
      smul_mul_assoc, prod_mul _ _ fun i => h.3 _ _ (Fin.succ_ne_zero i), smul_smul,
      sign_revPerm_succ, mul_comm]

/-- The square of the product of the family. -/
theorem prod_mul_prod : ∀ {n : ℕ} {v : Fin n → A} (_ : IsSpinFamily v),
    (List.ofFn v).prod * (List.ofFn v).prod =
      Perm.sign (Fin.revPerm : Perm (Fin n)) • (1 : A)
  | 0, _, _ => by simp [Subsingleton.elim (Fin.revPerm : Perm (Fin 0)) 1]
  | n + 1, v, h => by
    have h₁ := prod_mul_prod (h.comp (Fin.succ_injective n))
    rw [List.ofFn_succ, List.prod_cons, mul_assoc, ← mul_assoc _ (v 0),
      prod_mul _ _ fun i => h.3 _ _ (Fin.succ_ne_zero i), smul_mul_assoc, mul_smul_comm, mul_assoc,
      ← mul_assoc (v 0), h.2, one_mul, sign_revPerm_succ, mul_smul]
    exact congrArg _ h₁

/-- The product of an even number of elements of the family anticommutes with each of them. -/
theorem prod_mul_self {v : Fin n → A} (h : IsSpinFamily v) (hn : Even n) (i : Fin n) :
    (List.ofFn v).prod * v i = -(v i * (List.ofFn v).prod) := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Fin.pos i).ne'
  have h₁ := mul_prod_succAbove v h.3 i
  have h₂ := prod_mul (v ∘ i.succAbove) (v i) fun j => h.3 _ _ (Fin.succAbove_ne i j)
  have hn' : (-1 : ℤˣ) ^ n = -1 := Odd.neg_one_pow (by
    rcases Nat.even_or_odd n with h | h
    · exact absurd hn (Nat.not_even_iff_odd.2 h.add_one)
    · exact h)
  rw [hn', h₁] at h₂
  have h₃ : (List.ofFn v).prod = (-1 : ℤˣ) ^ (i : ℕ) • (v i * (List.ofFn (v ∘ i.succAbove)).prod) := by
    rw [h₁, smul_smul, Int.units_mul_self, one_smul]
  calc (List.ofFn v).prod * v i
      = (-1 : ℤˣ) ^ (i : ℕ) • (v i * ((List.ofFn (v ∘ i.succAbove)).prod * v i)) := by
        rw [h₃, smul_mul_assoc, mul_assoc]
    _ = -(v i * (List.ofFn v).prod) := by
        rw [h₂, mul_smul_comm, mul_smul_comm, smul_comm ((-1 : ℤˣ) ^ (i : ℕ)) (-1 : ℤˣ), smul_smul ((-1 : ℤˣ) ^ (i : ℕ)),
          Int.units_mul_self, one_smul]
        simp

variable (k : Type*) [CommRing k] [StarRing k] [Algebra k A] [StarModule k A]

/-- **The standard form on an odd number of self-adjoint elements** takes the value
`(-1)^m (2m+1)! ω` for each `ω` with `star ω = (-1)^m ω`. -/
theorem standardForm_cons {m : ℕ} {v : Fin (2 * m) → A} (h : IsSpinFamily v) {ω : k}
    (hω : star ω = (-1 : ℤˣ) ^ m • ω) :
    ∃ w : Fin (2 * m + 1) → A, (∀ i, star (w i) = w i) ∧
      standardForm k A (2 * m + 1) w = ((2 * m + 1).factorial : ℕ) • (-1 : ℤˣ) ^ m • ω • (1 : A) := by
  let P := (List.ofFn v).prod
  have h₁ (i : Fin (2 * m)) : P * v i = -(v i * P) := h.prod_mul_self (even_two_mul m) i
  have h₂ : star P = (-1 : ℤˣ) ^ m • P := h.star_prod.trans (by rw [sign_revPerm_even])
  have h₃ : P * P = (-1 : ℤˣ) ^ m • (1 : A) := h.prod_mul_prod.trans (by rw [sign_revPerm_even])
  let w : Fin (2 * m + 1) → A := Fin.cons (ω • P) v
  have hw : ∀ i, star (w i) = w i := by
    refine Fin.cases ?_ h.1
    change star (ω • P) = ω • P
    rw [star_smul, hω, h₂, smul_comm, smul_assoc, smul_smul, Int.units_mul_self, one_smul]
  refine ⟨w, hw, ?_⟩
  rw [standardForm_of_anticommute]
  · congr 1
    rw [List.ofFn_succ, List.prod_cons]
    change (ω • P) * P = _
    rw [smul_mul_assoc, h₃, smul_comm]
  · refine Fin.cases (Fin.cases (fun h => (h rfl).elim) fun j _ => ?_)
      fun i => Fin.cases (fun _ => ?_) fun j hij => h.3 i j fun e => hij (congrArg _ e)
    · change (ω • P) * v j = -(v j * (ω • P))
      rw [smul_mul_assoc, h₁, mul_smul_comm, smul_neg]
    · change v i * (ω • P) = -((ω • P) * v i)
      rw [smul_mul_assoc, h₁, mul_smul_comm, smul_neg, neg_neg]

end IsSpinFamily

open Matrix

/-- Anticommuting symmetric matrices exist in every number. -/
theorem exists_isSpinFamily (k : Type*) [CommRing k] [StarRing k] (n : ℕ) :
    ∃ v : Fin n → Matrix (Fin (2 ^ n)) (Fin (2 ^ n)) k, IsSpinFamily v := by
  induction n with
  | zero => exact ⟨Fin.elim0, fun i => i.elim0, fun i => i.elim0, fun i => i.elim0⟩
  | succ n ih =>
    obtain ⟨v, h⟩ := ih
    let e : Fin (2 ^ n) ⊕ Fin (2 ^ n) ≃ Fin (2 ^ (n + 1)) :=
      finSumFinEquiv.trans (finCongr (by rw [pow_succ, mul_two]))
    let w : Fin (n + 1) → Matrix (Fin (2 ^ n) ⊕ Fin (2 ^ n)) (Fin (2 ^ n) ⊕ Fin (2 ^ n)) k :=
      Fin.cons (fromBlocks 1 0 0 (-1)) fun i => fromBlocks 0 (v i) (v i) 0
    have hw : IsSpinFamily w := by
      refine ⟨Fin.cases ?_ fun i => ?_, Fin.cases ?_ fun i => ?_, Fin.cases (Fin.cases ?_ fun j => ?_)
        fun i => Fin.cases ?_ fun j => ?_⟩
      · simp [w, star_eq_conjTranspose, fromBlocks_conjTranspose]
      · have := h.1 i
        rw [star_eq_conjTranspose] at this
        simp [w, star_eq_conjTranspose, fromBlocks_conjTranspose, this]
      · simp [w, fromBlocks_multiply]
      · simp [w, fromBlocks_multiply, h.2]
      · exact fun h => (h rfl).elim
      · simp [w, fromBlocks_multiply, fromBlocks_neg]
      · simp [w, fromBlocks_multiply, fromBlocks_neg]
      · intro hij
        simp [w, fromBlocks_multiply, fromBlocks_neg, h.3 i j fun e => hij (congrArg _ e)]
    let φ := reindexAlgEquiv ℤ k e
    refine ⟨fun i => φ (w i), fun i => ?_, fun i => ?_, fun i j hij => ?_⟩
    · exact (conjTranspose_submatrix (w i) e.symm e.symm).trans
        (congrArg (submatrix · e.symm e.symm) (hw.1 i))
    · rw [← map_mul, hw.2, map_one]
    · rw [← map_mul, ← map_mul, ← map_neg, hw.3 i j hij]

end StandardForm
