import QOU.MathlibExt.Plucker.Local
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Algebra.BigOperators.Fin

/-!
# Wronskians

`wronskian E f = det (E^[i] (f j))` for a map `E : K → K` and a family `f : Fin n → K`.

* `wronskian_of_expand`: if `E^[i] (φ y) = Σ_{l ≤ i} T i l · D^[l] y`, then the Wronskian of
  `φ ∘ f` for `E` is `Π T i i` times the Wronskian of `f` for `D` (a triangular change of rows).
* `iterate_smul_mul`, `coef_diag`: for a derivation `D`, `(c • D)^[i] (h y)` is such an
  expansion, with diagonal `c ^ i h`.
* `wronskian_smul_mul`: `W_{c D}(h f) = c ^ (n choose 2) h ^ n W_D(f)`.
* `wronskian_linearCombination`: a change of basis multiplies the Wronskian by its determinant.
* `wronskian_cons_one`: `W(1, y) = W(E y)` when `E 1 = 0`.
* `ord_wronskian`: if `E` lowers the order of every element of nonzero order by exactly one,
  the Wronskian of nonzero elements of pairwise different orders is nonzero, of order
  `Σ ν (f j) - (n choose 2)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset

namespace RiemannRoch

variable {K : Type*} [Field K]

/-- The Wronskian `det (E^[i] (f j))`. -/
def wronskian (E : K → K) {n : ℕ} (f : Fin n → K) : K :=
  (Matrix.of fun i j : Fin n => E^[i] (f j)).det

/-- **A triangular change of rows.** -/
theorem wronskian_of_expand (E D φ : K → K) (T : ℕ → ℕ → K)
    (hT : ∀ i y, E^[i] (φ y) = ∑ l ∈ range (i + 1), T i l * D^[l] y) {n : ℕ} (f : Fin n → K) :
    wronskian E (fun j => φ (f j)) = (∏ i : Fin n, T i i) * wronskian D f := by
  set A : Matrix (Fin n) (Fin n) K := Matrix.of fun i l => if (l : ℕ) ≤ i then T i l else 0
  have hA : A.BlockTriangular OrderDual.toDual := by
    intro i l hil
    simp only [A, Matrix.of_apply]
    rw [if_neg]
    change ¬ (l : ℕ) ≤ i
    have : i < l := hil
    exact not_le.2 this
  have hM : (Matrix.of fun i j : Fin n => E^[i] (φ (f j))) =
      A * Matrix.of fun l j : Fin n => D^[l] (f j) := by
    ext i j
    simp only [Matrix.of_apply, Matrix.mul_apply, A, hT]
    rw [Fin.sum_univ_eq_sum_range (fun l => (if l ≤ (i : ℕ) then T i l else 0) * D^[l] (f j)) n]
    have hsub : range ((i : ℕ) + 1) ⊆ range n := fun x hx => by
      rw [mem_range] at hx ⊢; omega
    rw [← sum_subset hsub fun l _ hl => by
      rw [mem_range, not_lt] at hl; rw [if_neg (by omega), zero_mul]]
    refine sum_congr rfl fun l hl => ?_
    rw [if_pos (Nat.lt_succ_iff.1 (mem_range.1 hl))]
  rw [wronskian, hM, Matrix.det_mul, Matrix.det_of_lowerTriangular A hA, wronskian]
  congr 1
  refine prod_congr rfl fun i _ => ?_
  simp [A]

section derivation

variable {k : Type*} [Field k] [Algebra k K] (D : Derivation k K K) (c h : K)

/-- The coefficients of `(c • D)^[i] (h y)` in the `D^[l] y`. -/
def coef : ℕ → ℕ → K
  | 0, l => if l = 0 then h else 0
  | i + 1, l => c * (D (coef i l) + if l = 0 then 0 else coef i (l - 1))

theorem coef_eq_zero_of_lt : ∀ i l, i < l → coef D c h i l = 0
  | 0, l, hl => by simp [coef, Nat.pos_iff_ne_zero.1 hl]
  | i + 1, l, hl => by
    rw [coef, coef_eq_zero_of_lt i l (by omega), map_zero, zero_add, if_neg (by omega),
      coef_eq_zero_of_lt i (l - 1) (by omega), mul_zero]

theorem coef_diag : ∀ i, coef D c h i i = c ^ i * h
  | 0 => by simp [coef]
  | i + 1 => by
    rw [coef, coef_eq_zero_of_lt D c h i (i + 1) (by omega), map_zero, zero_add, if_neg (by omega),
      Nat.add_sub_cancel, coef_diag i, pow_succ]
    ring

theorem iterate_smul_mul : ∀ (i : ℕ) (y : K),
    (⇑(c • D))^[i] (h * y) = ∑ l ∈ range (i + 1), coef D c h i l * (⇑D)^[l] y
  | 0, y => by simp [coef]
  | i + 1, y => by
    rw [Function.iterate_succ_apply', iterate_smul_mul i y, Derivation.smul_apply, map_sum,
      smul_eq_mul, mul_sum]
    have e1 : ∀ l ∈ range (i + 1), c * D (coef D c h i l * (⇑D)^[l] y) =
        c * D (coef D c h i l) * (⇑D)^[l] y + c * coef D c h i l * (⇑D)^[l + 1] y := by
      intro l _
      rw [D.leibniz, smul_eq_mul, smul_eq_mul, Function.iterate_succ_apply']
      ring
    rw [sum_congr rfl e1, sum_add_distrib]
    have e2 : ∀ l, coef D c h (i + 1) l * (⇑D)^[l] y =
        c * D (coef D c h i l) * (⇑D)^[l] y +
          (if l = 0 then 0 else c * coef D c h i (l - 1) * (⇑D)^[l] y) := by
      intro l
      rw [coef]
      split_ifs <;> ring
    rw [sum_congr rfl fun l _ => e2 l, sum_add_distrib, sum_range_succ _ (i + 1),
      coef_eq_zero_of_lt D c h i (i + 1) (by omega), map_zero, mul_zero, zero_mul, add_zero,
      sum_range_succ' _ (i + 1)]
    simp

/-- **`W_{c D}(h f) = c ^ (n choose 2) h ^ n W_D(f)`.** -/
theorem wronskian_smul_mul {n : ℕ} (f : Fin n → K) :
    wronskian (⇑(c • D)) (fun j => h * f j) = c ^ n.choose 2 * h ^ n * wronskian D f := by
  rw [wronskian_of_expand (⇑(c • D)) D (h * ·) (coef D c h) (iterate_smul_mul D c h)]
  congr 1
  simp only [coef_diag]
  rw [prod_mul_distrib, prod_const, card_univ, Fintype.card_fin, Finset.prod_pow_eq_pow_sum,
    Fin.sum_univ_eq_sum_range (fun i => i) n, Nat.choose_two_right, ← sum_range_id_mul_two,
    Nat.mul_div_cancel _ (by norm_num)]

theorem wronskian_mul {n : ℕ} (f : Fin n → K) :
    wronskian D (fun j => h * f j) = h ^ n * wronskian D f := by
  have := wronskian_smul_mul D 1 h f
  rwa [one_smul, one_pow, one_mul] at this

theorem wronskian_smul {n : ℕ} (f : Fin n → K) :
    wronskian (⇑(c • D)) f = c ^ n.choose 2 * wronskian D f := by
  have := wronskian_smul_mul D c 1 f
  simp only [one_mul, one_pow, mul_one] at this
  exact this

/-- **A change of basis multiplies the Wronskian by its determinant.** -/
theorem wronskian_linearCombination {n : ℕ} (M : Matrix (Fin n) (Fin n) k) (f : Fin n → K) :
    wronskian D (fun j => ∑ l, M l j • f l) =
      wronskian D f * (M.map (algebraMap k K)).det := by
  have hM : (Matrix.of fun i j : Fin n => (⇑D)^[i] (∑ l, M l j • f l)) =
      (Matrix.of fun i l : Fin n => (⇑D)^[i] (f l)) * M.map (algebraMap k K) := by
    ext i j
    simp only [Matrix.of_apply, Matrix.mul_apply, Matrix.map_apply]
    have hlin : ∀ (m : ℕ) (y : K), (⇑D)^[m] y = ((D : K →ₗ[k] K) ^ m) y := by
      intro m y; rw [Module.End.pow_apply]; rfl
    rw [hlin, map_sum]
    refine sum_congr rfl fun l _ => ?_
    rw [map_smul, hlin, Algebra.smul_def, mul_comm]
  rw [wronskian, hM, Matrix.det_mul, wronskian]

/-- **`W(1, y) = W(D y)`.** -/
theorem wronskian_cons_one {n : ℕ} (y : Fin n → K) :
    wronskian D (Fin.cons 1 y : Fin (n + 1) → K) = wronskian D (fun j => D (y j)) := by
  have h1 : ∀ i : ℕ, (⇑D)^[i + 1] 1 = 0 := by
    intro i
    rw [Function.iterate_succ_apply, Derivation.map_one_eq_zero]
    induction i with
    | zero => rfl
    | succ i ih => rw [Function.iterate_succ_apply', ih, map_zero]
  rw [wronskian, Matrix.det_succ_column_zero, Fin.sum_univ_succ]
  rw [sum_eq_zero fun i _ => by
    simp only [Matrix.of_apply, Fin.cons_zero, Fin.val_succ, h1, mul_zero, zero_mul], add_zero]
  simp only [Matrix.of_apply, Fin.cons_zero, Fin.val_zero, Function.iterate_zero, id_eq, pow_zero,
    one_mul, Fin.succAbove_zero]
  rw [wronskian]
  congr 1

end derivation

section order

variable {k : Type*} [Field k] [Algebra k K] {ν : K → ℤ} (hν : IsNormVal ν)
  (E : Derivation k K K)

include hν in
/-- **The order of a Wronskian.** If `E` lowers by exactly one the order of every element of
nonzero order, the Wronskian of nonzero elements of pairwise different orders is nonzero, of order
`Σ ν (f j) - (n choose 2)`. -/
theorem ord_wronskian (hE : ∀ t : K, t ≠ 0 → ν t ≠ 0 → E t ≠ 0 ∧ ν (E t) = ν t - 1) :
    ∀ (n : ℕ) (f : Fin n → K), (∀ j, f j ≠ 0) → (∀ i j, i ≠ j → ν (f i) ≠ ν (f j)) →
      wronskian E f ≠ 0 ∧ ν (wronskian E f) = ∑ j, ν (f j) - n.choose 2
  | 0, f, _, _ => by
    simp only [wronskian, Matrix.det_isEmpty, ne_eq, one_ne_zero, not_false_eq_true,
      univ_eq_empty, sum_empty, Nat.choose_zero_succ, Nat.cast_zero, sub_zero, true_and]
    exact hν.one
  | n + 1, f, hf, hd => by
    set y : Fin n → K := fun j => E (f j.succ / (f 0))
    have hf0 : (f 0) ≠ 0 := hf 0
    have hy : ∀ j, y j ≠ 0 ∧ ν (y j) = ν (f j.succ) - ν (f 0) - 1 := by
      intro j
      have hq : f j.succ / (f 0) ≠ 0 := div_ne_zero (hf _) hf0
      have hνq : ν (f j.succ / (f 0)) = ν (f j.succ) - ν (f 0) := by
        rw [div_eq_mul_inv, hν.mul _ _ (hf _) (inv_ne_zero hf0), hν.inv hf0]; ring
      have hne : ν (f j.succ / (f 0)) ≠ 0 := by
        rw [hνq]; have := hd j.succ 0 (Fin.succ_ne_zero j); omega
      obtain ⟨h1, h2⟩ := hE _ hq hne
      exact ⟨h1, by rw [h2, hνq]⟩
    have hyd : ∀ i j, i ≠ j → ν (y i) ≠ ν (y j) := by
      intro i j hij
      rw [(hy i).2, (hy j).2]
      have := hd i.succ j.succ (fun h => hij (Fin.succ_injective _ h))
      omega
    obtain ⟨hW0, hW⟩ := ord_wronskian hE n y (fun j => (hy j).1) hyd
    have hf' : f = fun j => (f 0) * (Fin.cons 1 (fun j => f j.succ / (f 0)) : Fin (n + 1) → K) j := by
      ext j
      refine Fin.cases ?_ (fun j => ?_) j
      · simp
      · simp only [Fin.cons_succ]; field_simp
    have key : wronskian E f = (f 0) ^ (n + 1) * wronskian E y := by
      conv_lhs => rw [hf']
      rw [wronskian_mul, wronskian_cons_one]
    refine ⟨by rw [key]; exact mul_ne_zero (pow_ne_zero _ hf0) hW0, ?_⟩
    rw [key, hν.mul _ _ (pow_ne_zero _ hf0) hW0, hν.pow hf0, hW, Fin.sum_univ_succ]
    simp only [(hy _).2, sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
    rw [Nat.choose_succ_succ, Nat.choose_one_right]
    push_cast
    ring

end order

end RiemannRoch
