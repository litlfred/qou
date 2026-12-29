/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.Group.Hom.End
import Mathlib.Algebra.Module.Hom
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# Words in `σ₀` and `σ₁⁻¹`: the action counts the crossings

The two-dimensional representation of the three-strand Hecke algebra on pairs of integer
polynomials, with every letter multiplied by `q` so that no inverse of `q` appears.

* `hecke_A`, `hecke_C`, `inv_C`, `braid`: the relations.
* `chi_degree`: `q ^ ℓ χ(w)` has degree `2ℓ` for every nonempty word.
* `trace_degree`: with at least two letters `σ₁⁻¹` the Markov trace has degree `ℓ - 2`.
* `trace_on_basis`: the trace used here is the one of `QOU.LeastAction.PositiveWordDegree`.

LaTeX label: `prop:alternating-word-degree`.
-/

set_option autoImplicit false

namespace QOU.LeastAction.AlternatingWordDegree

open Polynomial

/-- Pairs of integer polynomials. -/
abbrev V : Type := ℤ[X] × ℤ[X]

/-- The operator `(x, y) ↦ (a x + b y, c x + d y)`. -/
noncomputable def op (a b c d : ℤ[X]) : AddMonoid.End V :=
  { toFun := fun v => (a * v.1 + b * v.2, c * v.1 + d * v.2)
    map_zero' := by simp
    map_add' := fun v w => by ext1 <;> simp only [Prod.fst_add, Prod.snd_add] <;> ring }

@[simp] theorem op_apply (a b c d : ℤ[X]) (v : V) :
    op a b c d v = (a * v.1 + b * v.2, c * v.1 + d * v.2) := rfl

@[simp] theorem mul_app (M N : AddMonoid.End V) (v : V) : (M * N) v = M (N v) := rfl
@[simp] theorem one_app (v : V) : (1 : AddMonoid.End V) v = v := rfl
@[simp] theorem add_app (M N : AddMonoid.End V) (v : V) : (M + N) v = M v + N v := rfl
@[simp] theorem smul_app (p : ℤ[X]) (M : AddMonoid.End V) (v : V) : (p • M) v = p • M v := rfl

/-- `q σ₀`. -/
noncomputable def sA : AddMonoid.End V := op (-1) 0 (-X) (X ^ 2)
/-- `q σ₁⁻¹`. -/
noncomputable def sB : AddMonoid.End V := op 1 (-X) 0 (-X ^ 2)
/-- `q σ₁ = q σ₁⁻¹ + (q² - 1)`. -/
noncomputable def sC : AddMonoid.End V := op (X ^ 2) (-X) 0 (-1)

/-- The Hecke relation for `σ₀`, scaled. -/
theorem hecke_A : sA * sA = (X ^ 2 - 1 : ℤ[X]) • sA + (X ^ 2 : ℤ[X]) • 1 := by
  refine DFunLike.ext _ _ fun v => Prod.ext ?_ ?_ <;> simp [sA] <;> ring

/-- The Hecke relation for `σ₁`, scaled. -/
theorem hecke_C : sC * sC = (X ^ 2 - 1 : ℤ[X]) • sC + (X ^ 2 : ℤ[X]) • 1 := by
  refine DFunLike.ext _ _ fun v => Prod.ext ?_ ?_ <;> simp [sC] <;> ring

/-- `sB` is the scaled inverse of `σ₁`. -/
theorem inv_C : sC * sB = (X ^ 2 : ℤ[X]) • 1 := by
  refine DFunLike.ext _ _ fun v => Prod.ext ?_ ?_ <;> simp [sC, sB]; ring

/-- The braid relation. -/
theorem braid : sA * sC * sA = sC * sA * sC := by
  refine DFunLike.ext _ _ fun v => Prod.ext ?_ ?_ <;> simp [sA, sC] <;> ring

/-- A word: `true` is `σ₀`, `false` is `σ₁⁻¹`. -/
noncomputable def word : List Bool → AddMonoid.End V
  | [] => 1
  | b :: w => (cond b sA sB) * word w

/-- The four coefficients of an operator on pairs. -/
noncomputable def ent (M : AddMonoid.End V) (i j : Bool) : ℤ[X] :=
  let v := M (cond j (0, 1) (1, 0)); cond i v.2 v.1

/-- The trace of an operator on pairs: the sum of its two diagonal coefficients. -/
noncomputable def tr (M : AddMonoid.End V) : ℤ[X] := ent M false false + ent M true true

/-- Number of letters `σ₁⁻¹`. -/
def inverses (w : List Bool) : ℕ := w.count false

/-- What each letter preserves: the corner entry has degree at most `2ℓ` with coefficient `s` there,
the other entries have no term of degree `2ℓ` or more (except the empty word's `1`). -/
structure Inv (n : ℕ) (s : ℤ) (M : AddMonoid.End V) : Prop where
  d00 : ∀ k, 2 * n < k + 1 → 0 < k → (ent M false false).coeff k = 0
  d01 : ∀ k, 2 * n < k + 1 → (ent M true false).coeff k = 0
  d10 : ∀ k, 2 * n < k + 1 → (ent M false true).coeff k = 0
  d11 : ∀ k, 2 * n < k → (ent M true true).coeff k = 0
  c11 : (ent M true true).coeff (2 * n) = s

theorem inv_nil : Inv 0 1 (word []) := by
  constructor
  · intro k _ h; simp [word, ent, coeff_one, h.ne']
  · intro k _; simp [word, ent]
  · intro k _; simp [word, ent]
  · intro k h; simp [word, ent, coeff_one]; omega
  · simp [word, ent]

theorem inv_A {n : ℕ} {s : ℤ} {M : AddMonoid.End V} (h : Inv n s M) :
    Inv (n + 1) s (sA * M) := by
  have e0 : ∀ i, ent (sA * M) false i = - ent M false i := fun i => by
    cases i <;> simp [sA, ent]
  have e1 : ∀ i, ent (sA * M) true i = -(ent M false i * X) + ent M true i * X ^ 2 := fun i => by
    cases i <;> simp [sA, ent] <;> ring
  constructor
  · intro k hk _; rw [e0, coeff_neg, h.d00 k (by omega) (by omega), neg_zero]
  · intro k hk
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩ 
    rw [e1, coeff_add, coeff_neg, coeff_mul_X, coeff_mul_X_pow, h.d00 _ (by omega) (by omega),
      h.d01 _ (by omega)]; simp
  · intro k hk; rw [e0, coeff_neg, h.d10 k (by omega), neg_zero]
  · intro k hk
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
    rw [e1, coeff_add, coeff_neg, coeff_mul_X, coeff_mul_X_pow, h.d10 _ (by omega),
      h.d11 _ (by omega)]; simp
  · rw [e1, show 2 * (n + 1) = 2 * n + 2 by ring, coeff_add, coeff_neg, coeff_mul_X,
      coeff_mul_X_pow, h.d10 _ (by omega), h.c11]; simp

theorem inv_B {n : ℕ} {s : ℤ} {M : AddMonoid.End V} (h : Inv n s M) :
    Inv (n + 1) (-s) (sB * M) := by
  have e0 : ∀ i, ent (sB * M) false i = ent M false i - ent M true i * X := fun i => by
    cases i <;> simp [sB, ent] <;> ring
  have e1 : ∀ i, ent (sB * M) true i = -(ent M true i * X ^ 2) := fun i => by
    cases i <;> simp [sB, ent] <;> ring
  constructor
  · intro k hk _
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    rw [e0, coeff_sub, coeff_mul_X, h.d00 _ (by omega) (by omega), h.d01 _ (by omega), sub_zero]
  · intro k hk
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
    rw [e1, coeff_neg, coeff_mul_X_pow, h.d01 _ (by omega), neg_zero]
  · intro k hk
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    rw [e0, coeff_sub, coeff_mul_X, h.d10 _ (by omega), h.d11 _ (by omega), sub_zero]
  · intro k hk
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
    rw [e1, coeff_neg, coeff_mul_X_pow, h.d11 _ (by omega), neg_zero]
  · rw [e1, show 2 * (n + 1) = 2 * n + 2 by ring, coeff_neg, coeff_mul_X_pow, h.c11]

theorem inv_word (w : List Bool) : Inv w.length ((-1) ^ inverses w) (word w) := by
  induction w with
  | nil => simpa [inverses] using inv_nil
  | cons b w ih =>
    cases b
    · have := inv_B ih
      simpa [inverses, word, pow_succ] using this
    · have := inv_A ih
      simpa [inverses, word] using this

/-- `q ^ ℓ` times the two-dimensional character. -/
noncomputable def chi (w : List Bool) : ℤ[X] := tr (word w)

theorem chi_coeff_top (w : List Bool) (hw : w ≠ []) :
    (chi w).coeff (2 * w.length) = (-1) ^ inverses w := by
  have h := inv_word w
  have := List.length_pos_iff.mpr hw
  rw [chi, tr, coeff_add, h.d00 _ (by omega) (by omega), h.c11, zero_add]

theorem chi_coeff_above (w : List Bool) (_hw : w ≠ []) {k : ℕ} (hk : 2 * w.length < k) :
    (chi w).coeff k = 0 := by
  have h := inv_word w
  rw [chi, tr, coeff_add, h.d00 _ (by omega) (by omega), h.d11 _ hk, zero_add]

/-- **The character counts the crossings.** `q ^ ℓ χ(w)` has degree `2ℓ`, so `χ(w)` has degree
`ℓ`, for every nonempty word in `σ₀` and `σ₁⁻¹`. -/
theorem chi_degree (w : List Bool) (hw : w ≠ []) : (chi w).natDegree = 2 * w.length := by
  refine natDegree_eq_of_le_of_coeff_ne_zero ?_ ?_
  · exact natDegree_le_iff_coeff_eq_zero.mpr fun k hk => chi_coeff_above w hw hk
  · rw [chi_coeff_top w hw]; exact pow_ne_zero _ (by norm_num)

/-- `q ^ ℓ (q² + 1)²` times the Markov trace at `z = q³ / (q² + 1)`: the weights of the two
characters are `q⁴ + 1` on `σᵢ ↦ q` and `q²` on the two-dimensional one (`trace_on_basis`). -/
noncomputable def trace (w : List Bool) : ℤ[X] :=
  (X ^ 4 + 1) * X ^ (2 * w.count true) + X ^ 2 * chi w

theorem length_split (w : List Bool) : w.length = w.count true + inverses w := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simp [inverses] at * <;> omega

/-- **The action with inverse letters.** For a word in `σ₀`, `σ₁⁻¹` with at least two inverse
letters the scaled trace has degree `2ℓ + 2`; taking off `ℓ + 4` for the scaling, the action
is `ℓ - 2`. -/
theorem trace_degree (w : List Bool) (h2 : 2 ≤ inverses w) :
    (trace w).natDegree = 2 * w.length + 2 := by
  have hw : w ≠ [] := by rintro rfl; simp [inverses] at h2
  have hl := length_split w
  have e : ∀ k, 2 * w.length + 2 ≤ k →
      (trace w).coeff k = (chi w).coeff (k - 2) := by
    intro k hk
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
    have p : (X ^ 4 + 1 : ℤ[X]) * X ^ (2 * w.count true) =
        X ^ (2 * w.count true + 4) + X ^ (2 * w.count true) := by ring
    rw [trace, p, coeff_add, coeff_add, coeff_X_pow, coeff_X_pow, mul_comm (X ^ 2) (chi w), coeff_mul_X_pow,
      if_neg (by omega), if_neg (by omega)]; simp
  refine natDegree_eq_of_le_of_coeff_ne_zero ?_ ?_
  · refine natDegree_le_iff_coeff_eq_zero.mpr fun k hk => ?_
    rw [e k (by omega), chi_coeff_above w hw (by omega)]
  · rw [e _ le_rfl, Nat.add_sub_cancel, chi_coeff_top w hw]; exact pow_ne_zero _ (by norm_num)

/-- With exactly one inverse letter the two top terms cancel, so the action is below `ℓ - 2`. -/
theorem trace_cancels (w : List Bool) (h1 : inverses w = 1) :
    (trace w).coeff (2 * w.length + 2) = 0 := by
  have hw : w ≠ [] := by rintro rfl; simp [inverses] at h1
  have hl := length_split w
  have p : (X ^ 4 + 1 : ℤ[X]) * X ^ (2 * w.count true) =
      X ^ (2 * w.count true + 4) + X ^ (2 * w.count true) := by ring
  rw [trace, p, coeff_add, coeff_add, coeff_X_pow, coeff_X_pow, mul_comm (X ^ 2) (chi w), coeff_mul_X_pow,
    chi_coeff_top w hw, h1, if_pos (by omega), if_neg (by omega)]; norm_num

/-- **Least action is fewest crossings** among these words. -/
theorem action_lt_iff (w w' : List Bool) (h : 2 ≤ inverses w) (h' : 2 ≤ inverses w') :
    ((trace w).natDegree : ℤ) - w.length - 4 < (trace w').natDegree - w'.length - 4 ↔
      w.length < w'.length := by
  rw [trace_degree w h, trace_degree w' h']; push_cast; omega

/-- The Borromean core `(σ₀σ₁⁻¹)³`: six crossings, action `4`. -/
theorem core_action : ((trace [false, true, false, true, false, true]).natDegree : ℤ) - 6 - 4 = 4 := by
  rw [trace_degree _ (by decide)]; norm_num

/-- **Assembled**: the degree of the character, and the degree of the trace. -/
theorem alternating_word_degree (w : List Bool) :
    (w ≠ [] → (chi w).natDegree = 2 * w.length) ∧
    (2 ≤ inverses w → (trace w).natDegree = 2 * w.length + 2) ∧
    (inverses w = 1 → (trace w).coeff (2 * w.length + 2) = 0) :=
  ⟨chi_degree w, trace_degree w, trace_cancels w⟩

/-! ### The trace on the six basis elements

`tau u = q (q² + 1)² tr(T_u)` is the table of `QOU.LeastAction.PositiveWordDegree`. -/

/-- Each basis element `T_u`: its length `n`, its scaled operator `S`, its entry `t` of that table. -/
def OnBasis (n : ℕ) (S : AddMonoid.End V) (t : ℤ[X]) : Prop :=
  X ^ n * t = X * ((X ^ 4 + 1) * X ^ (2 * n) + X ^ 2 * tr S)

theorem trace_on_basis :
    OnBasis 0 1 (X ^ 5 + 2 * X ^ 3 + X) ∧ OnBasis 1 sA (X ^ 6 + X ^ 4) ∧
    OnBasis 1 sC (X ^ 6 + X ^ 4) ∧ OnBasis 2 (sC * sA) (X ^ 7) ∧ OnBasis 2 (sA * sC) (X ^ 7) ∧
    OnBasis 3 (sA * sC * sA) (X ^ 8 + X ^ 4) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [OnBasis, tr, ent, sA, sC] <;> ring

end QOU.LeastAction.AlternatingWordDegree
