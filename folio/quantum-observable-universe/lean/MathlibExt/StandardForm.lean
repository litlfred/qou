import Mathlib.LinearAlgebra.Alternating.Basic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.Star.BigOperators

/-!
# The standard form of an algebra

For an algebra `A` over a commutative ring `k`, the standard form of `n` elements is
`∑ sgn(σ) v_{σ 0} ⋯ v_{σ (n-1)}`, an alternating map `Aⁿ → A` (`StandardForm.standardForm`). A linear map
`τ : A → M` gives the trace form `τ ∘ standardForm` (`StandardForm.traceForm`).

* `StandardForm.standardForm_succ`: the expansion along the first factor.
* `StandardForm.standardForm_of_anticommute`: the value `n! v₀ ⋯ v_{n-1}` on anticommuting elements.
* `StandardForm.star_standardForm`: the standard form of self-adjoint elements is self-adjoint up to a sign.
* `StandardForm.traceForm_even`: if `τ (a b) = τ (b a)`, the trace form of even positive degree is zero.
* `StandardForm.traceForm_one_cons`: that of odd degree `≥ 3` is zero if an argument is `1`.

The last two assume that `M` has no elements of order two.
-/

open Equiv Finset

/-- Permuting the arguments of a multilinear map multiplies its alternatization by the sign. -/
theorem MultilinearMap.alternatization_domDomCongr {R M N ι : Type*} [Semiring R]
    [AddCommMonoid M] [Module R M] [AddCommGroup N] [Module R N] [Fintype ι] [DecidableEq ι]
    (m : MultilinearMap R (fun _ : ι => M) N) (e : Perm ι) :
    MultilinearMap.alternatization (m.domDomCongr e) =
      Perm.sign e • MultilinearMap.alternatization m := by
  refine AlternatingMap.ext fun v => ?_
  rw [AlternatingMap.smul_apply, MultilinearMap.alternatization_apply,
    MultilinearMap.alternatization_apply, smul_sum]
  refine Fintype.sum_equiv (Equiv.mulRight e) _ _ fun σ => ?_
  rw [Equiv.coe_mulRight, Perm.sign_mul, smul_smul, mul_comm (Perm.sign σ), ← mul_assoc,
    Int.units_mul_self, one_mul]
  rfl

namespace StandardForm

variable (k : Type*) [CommRing k] (A : Type*) [Ring A] [Algebra k A]

/-- The standard form `∑ sgn(σ) v_{σ 0} ⋯ v_{σ (n-1)}` of `n` elements of an algebra. -/
def standardForm (n : ℕ) : A [⋀^Fin n]→ₗ[k] A :=
  MultilinearMap.alternatization (MultilinearMap.mkPiAlgebraFin k n A)

variable {A} {n : ℕ}

theorem standardForm_apply (v : Fin n → A) :
    standardForm k A n v = ∑ σ : Perm (Fin n), Perm.sign σ • (List.ofFn fun i => v (σ i)).prod := by
  rw [standardForm, MultilinearMap.alternatization_apply]
  rfl

theorem standardForm_zero (v : Fin 0 → A) : standardForm k A 0 v = 1 := by
  rw [standardForm_apply, Fintype.sum_unique]
  simp

/-- The expansion of the standard form along the first factor. -/
theorem standardForm_succ (v : Fin (n + 1) → A) :
    standardForm k A (n + 1) v =
      ∑ j : Fin (n + 1), (-1 : ℤˣ) ^ (j : ℕ) • (v j * standardForm k A n (v ∘ j.succAbove)) := by
  rw [standardForm_apply, univ_perm_fin_succ, ← univ_product_univ]
  simp only [sum_map, Equiv.toEmbedding_apply, sum_product]
  refine sum_congr rfl fun j _ => ?_
  have h₁ (σ : Perm (Fin n)) : (List.ofFn fun i => v (Perm.decomposeFin.symm (j, σ) i)).prod =
      v j * (List.ofFn fun i => v (swap 0 j (σ i).succ)).prod := by
    rw [List.ofFn_succ, List.prod_cons, Perm.decomposeFin_symm_apply_zero]
    simp only [Perm.decomposeFin_symm_apply_succ]
  simp only [h₁]
  refine Fin.cases ?_ (fun j => ?_) j
  · simp [standardForm_apply, mul_sum, mul_smul_comm]
  · have h₂ : (v ∘ j.succ.succAbove) ∘ j.cycleRange = fun i => v (swap 0 j.succ i.succ) :=
      funext fun i => congrArg v (Fin.succAbove_cycleRange j i)
    have h₃ := (standardForm k A n).map_perm (v ∘ j.succ.succAbove) j.cycleRange
    rw [Fin.sign_cycleRange, h₂] at h₃
    rw [Fin.val_succ, pow_succ', mul_smul, ← mul_smul_comm, ← h₃,
      standardForm_apply, mul_sum, smul_sum]
    simp only [mul_smul_comm, Perm.decomposeFin.symm_sign, if_neg (Fin.succ_ne_zero j), mul_smul]

theorem standardForm_one_cons (m : ℕ) :
    (∀ w : Fin (2 * m) → A, standardForm k A (2 * m + 1) (Fin.cons 1 w) = standardForm k A (2 * m) w) ∧
      ∀ w : Fin (2 * m + 1) → A, standardForm k A (2 * m + 2) (Fin.cons 1 w) = 0 := by
  have key (n : ℕ) (w : Fin (n + 1) → A) : standardForm k A (n + 2) (Fin.cons 1 w) =
      standardForm k A (n + 1) w - ∑ j : Fin (n + 1), (-1 : ℤˣ) ^ (j : ℕ) •
        (w j * standardForm k A (n + 1) (Fin.cons 1 (w ∘ j.succAbove))) := by
    rw [standardForm_succ, Fin.sum_univ_succ, sub_eq_add_neg, ← sum_neg_distrib]
    refine congrArg₂ (· + ·) ?_ (sum_congr rfl fun j _ => ?_)
    · simp [Fin.succAbove_zero, Function.comp_def]
    · have h : (Fin.cons 1 w : Fin (n + 2) → A) ∘ j.succ.succAbove = Fin.cons 1 (w ∘ j.succAbove) :=
        funext fun i => Fin.cases (by simp) (fun i => by simp) i
      rw [h, Fin.val_succ, pow_succ', mul_smul, Fin.cons_succ]
      simp
  induction m with
  | zero =>
    have h₀ (w : Fin 0 → A) : standardForm k A 1 (Fin.cons 1 w) = 1 := by
      rw [standardForm_succ, Fin.sum_univ_succ]
      simp [standardForm_zero]
    refine ⟨fun w => (h₀ w).trans (standardForm_zero k w).symm, fun w => ?_⟩
    refine (key 0 w).trans ?_
    simp only [h₀, mul_one]
    rw [standardForm_succ]
    simp [standardForm_zero]
  | succ m ih =>
    have h₁ (w : Fin (2 * (m + 1)) → A) :
        standardForm k A (2 * (m + 1) + 1) (Fin.cons 1 w) = standardForm k A (2 * (m + 1)) w := by
      refine (key (2 * m + 1) w).trans ?_
      simp only [ih.2, mul_zero, smul_zero, sum_const_zero, sub_zero]
      rfl
    refine ⟨h₁, fun w => (key (2 * m + 2) w).trans ?_⟩
    rw [standardForm_succ, sub_eq_zero]
    exact sum_congr rfl fun j _ => congrArg (fun x => _ • (w j * x)) (h₁ _).symm

/-- The standard form of an odd number of elements, the first of which is `1`. -/
theorem standardForm_odd_one (m : ℕ) (w : Fin (2 * m) → A) :
    standardForm k A (2 * m + 1) (Fin.cons 1 w) = standardForm k A (2 * m) w :=
  (standardForm_one_cons k m).1 w

theorem map_standardForm {B : Type*} [Ring B] [Algebra k B] (θ : A →ₐ[k] B) (v : Fin n → A) :
    θ (standardForm k A n v) = standardForm k B n fun i => θ (v i) := by
  simp only [standardForm_apply, map_sum, Units.smul_def, map_zsmul, map_list_prod, List.map_ofFn]
  rfl

/-- The product of anticommuting elements, with one factor moved to the front. -/
theorem mul_prod_succAbove : ∀ {n : ℕ} (v : Fin (n + 1) → A)
    (_ : ∀ i j, i ≠ j → v i * v j = -(v j * v i)) (j : Fin (n + 1)),
    v j * (List.ofFn (v ∘ j.succAbove)).prod = (-1 : ℤˣ) ^ (j : ℕ) • (List.ofFn v).prod
  | 0, v, _, j => by
    obtain rfl := Fin.fin_one_eq_zero j
    simp
  | n + 1, v, h, j => by
    refine Fin.cases ?_ (fun j => ?_) j
    · simp [List.ofFn_succ, Function.comp_def]
    · have ih := mul_prod_succAbove (fun i => v i.succ)
        (fun i j hij => h _ _ fun e => hij (Fin.succ_injective _ e)) j
      have h₁ : List.ofFn (v ∘ j.succ.succAbove) =
          v 0 :: List.ofFn ((fun i => v i.succ) ∘ j.succAbove) := by
        rw [List.ofFn_succ]
        simp [Function.comp_def]
      rw [h₁, List.prod_cons, ← mul_assoc, h _ _ (Fin.succ_ne_zero j), neg_mul, mul_assoc, ih,
        List.ofFn_succ (f := v), List.prod_cons, Fin.val_succ, pow_succ', mul_smul, mul_smul_comm]
      simp

/-- **The standard form of `n` anticommuting elements** is `n!` times their product. -/
theorem standardForm_of_anticommute : ∀ {n : ℕ} (v : Fin n → A)
    (_ : ∀ i j, i ≠ j → v i * v j = -(v j * v i)),
    standardForm k A n v = (n.factorial : ℕ) • (List.ofFn v).prod
  | 0, v, _ => by rw [standardForm_zero]; simp
  | n + 1, v, h => by
    have h₁ (j : Fin (n + 1)) : (-1 : ℤˣ) ^ (j : ℕ) • (v j * standardForm k A n (v ∘ j.succAbove)) =
        n.factorial • (List.ofFn v).prod := by
      rw [standardForm_of_anticommute (v ∘ j.succAbove) fun a b hab =>
        h _ _ fun e => hab (Fin.succAbove_right_injective e), mul_smul_comm,
        mul_prod_succAbove v h j, smul_comm, smul_smul, Int.units_mul_self, one_smul]
    rw [standardForm_succ, sum_congr rfl fun j _ => h₁ j, sum_const, card_univ, Fintype.card_fin,
      smul_smul, Nat.factorial_succ]

section Star

variable [StarRing A]

theorem sign_revPerm_succ (n : ℕ) : Perm.sign (Fin.revPerm : Perm (Fin (n + 1))) =
    (-1) ^ n * Perm.sign (Fin.revPerm : Perm (Fin n)) := by
  have h : finRotate (n + 1) * Fin.revPerm = Perm.decomposeFin.symm (0, Fin.revPerm) := by
    refine Equiv.ext fun i => Fin.cases ?_ (fun i => ?_) i
    · simp
    · simp [Fin.rev_succ]
  have h₁ := congrArg Perm.sign h
  rw [Perm.sign_mul, sign_finRotate, Perm.decomposeFin.symm_sign, if_pos rfl, one_mul] at h₁
  rw [Nat.succ_sub_one] at h₁
  rw [← h₁, ← mul_assoc, Int.units_mul_self, one_mul]

theorem sign_revPerm_even (m : ℕ) :
    Perm.sign (Fin.revPerm : Perm (Fin (2 * m))) = (-1) ^ m := by
  induction m with
  | zero => exact (congrArg _ (Equiv.ext fun i : Fin 0 => i.elim0 : _ = (1 : Perm (Fin 0)))).trans (map_one _)
  | succ m ih =>
    refine (sign_revPerm_succ (2 * m + 1)).trans ?_
    rw [sign_revPerm_succ, ih, pow_succ, pow_succ, pow_mul]
    simp

theorem sign_revPerm_odd (m : ℕ) :
    Perm.sign (Fin.revPerm : Perm (Fin (2 * m + 1))) = (-1) ^ m := by
  rw [sign_revPerm_succ, sign_revPerm_even, pow_mul]
  simp

theorem star_standardForm (v : Fin n → A) (hv : ∀ i, star (v i) = v i) :
    star (standardForm k A n v) = Perm.sign (Fin.revPerm : Perm (Fin n)) • standardForm k A n v := by
  have h (w : Fin n → A) (hw : ∀ i, star (w i) = w i) :
      star (List.ofFn w).prod = (List.ofFn fun i => w i.rev).prod := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [List.ofFn_succ, List.prod_cons, star_mul,
        ih (fun i => v i.succ) (fun i => hv _) (fun i => w i.succ) fun i => hw _, List.ofFn_succ',
        List.concat_eq_append, List.prod_append, hw]
      simp [Fin.rev_castSucc]
  rw [standardForm_apply, star_sum, smul_sum]
  refine Fintype.sum_equiv (Equiv.mulRight Fin.revPerm) _ _ fun σ => ?_
  rw [Units.smul_def, star_zsmul, ← Units.smul_def, h _ fun i => hv _, Equiv.coe_mulRight,
    Perm.sign_mul, smul_smul, mul_comm (Perm.sign σ), ← mul_assoc, Int.units_mul_self, one_mul]
  rfl

end Star

section Trace

variable {M : Type*} [AddCommGroup M] [Module k M]

/-- The trace form `τ(∑ sgn(σ) v_{σ 0} ⋯ v_{σ (n-1)})` of a linear map `τ`. -/
def traceForm (n : ℕ) (τ : A →ₗ[k] M) : A [⋀^Fin n]→ₗ[k] M := τ.compAlternatingMap (standardForm k A n)

variable {k}

theorem traceForm_apply (τ : A →ₗ[k] M) (v : Fin n → A) :
    traceForm k n τ v = τ (standardForm k A n v) := rfl

/-- A trace form of even positive degree is zero, up to elements of order two. -/
theorem traceForm_even {τ : A →ₗ[k] M} (hτ : ∀ a b, τ (a * b) = τ (b * a))
    (hM : ∀ x : M, x + x = 0 → x = 0) {m : ℕ} (hm : m ≠ 0) : traceForm k (2 * m) τ = 0 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm
  let μ := τ.compMultilinearMap (MultilinearMap.mkPiAlgebraFin k (2 * m + 1 + 1) A)
  have h₁ : traceForm k (2 * m + 1 + 1) τ = MultilinearMap.alternatization μ :=
    (LinearMap.compMultilinearMap_alternatization τ _).symm
  have h₂ : μ.domDomCongr (finRotate _) = μ := by
    refine MultilinearMap.ext fun v => ?_
    change τ (List.ofFn fun i => v (finRotate _ i)).prod = τ (List.ofFn v).prod
    rw [List.ofFn_succ' , List.ofFn_succ (f := v), List.concat_eq_append, List.prod_append, List.prod_cons, hτ]
    simp
  have h₃ := MultilinearMap.alternatization_domDomCongr μ (finRotate (2 * m + 1 + 1))
  rw [h₂, sign_finRotate, Nat.add_sub_cancel, pow_succ, pow_mul] at h₃
  refine h₁.trans (AlternatingMap.ext fun v => hM _ ?_)
  have h₄ := congrArg (· v) h₃
  simp at h₄
  exact eq_neg_iff_add_eq_zero.1 h₄

/-- **A trace form of odd degree at least three is zero if an argument is `1`.** -/
theorem traceForm_one_cons {τ : A →ₗ[k] M} (hτ : ∀ a b, τ (a * b) = τ (b * a))
    (hM : ∀ x : M, x + x = 0 → x = 0) {m : ℕ} (hm : m ≠ 0) (w : Fin (2 * m) → A) :
    traceForm k (2 * m + 1) τ (Fin.cons 1 w) = 0 := by
  rw [traceForm_apply, standardForm_odd_one]
  exact congrArg (· w) (traceForm_even hτ hM hm)

/-- The standard form of at least two commuting elements is zero. -/
theorem standardForm_eq_zero_of_commute (n : ℕ) (v : Fin (n + 2) → A)
    (h : ∀ i j, Commute (v i) (v j)) : standardForm k A (n + 2) v = 0 := by
  induction n with
  | zero => simp [standardForm_succ, standardForm_zero, Fin.sum_univ_succ, (h 0 1).eq]
  | succ n ih =>
    rw [standardForm_succ]
    exact Finset.sum_eq_zero fun j _ => by
      rw [ih (v ∘ j.succAbove) fun _ _ => h _ _, mul_zero, smul_zero]

end Trace
/-- The standard form does not depend on the commutative ring. -/
theorem standardForm_eq (k : Type*) {k' A : Type*} [CommRing k] [CommRing k'] [Ring A] [Algebra k A]
    [Algebra k' A] {p : ℕ} (v : Fin p → A) : standardForm k A p v = standardForm k' A p v := by
  rw [standardForm_apply, standardForm_apply]

end StandardForm
