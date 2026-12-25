/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Data.Finset.Sum
import Mathlib.Tactic.LinearCombination
import QOU.Core.QPochhammerThetaTerm

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Partial fractions of `1 / ((c τ; p)_N (τ; p)_N)` over a commutative ring

Let `p`, `c` be invertible in a commutative ring, with inverses `p'`, `c'`, and let `1 - p^{n+1}`,
`1 - c p^n` and `1 - c' p^n` be units for `n ≥ 0`. Then the nodes `c p^k`, `p^k` (`k < N`) have
unit differences, and

* `sum_weights`: the residue weights sum to `1`;
* `sum_weights_div`: the weights divided by the nodes sum to `0`;
* `prod_node`: the weight of the node `c p^k` is
  `c^k p^{k(k+1)} / ((p c; p)_k (p; p)_k (p; p)_{N-1-k} (c'; p)_{N-k})`.

Both sums are Lagrange interpolation at the inverse nodes, read at `0` (`sum_prod_inverse`,
`sum_mul_prod_inverse`): a polynomial of degree less than `n` with `n` roots whose differences are
units is zero, over any commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.QPochhammerPartialFractions

open Finset Polynomial QOU.Core.QPochhammerThetaTerm

variable {R : Type*} [CommRing R]

/-! ## Interpolation with unit differences -/

section Lagrange

variable {ι : Type*} [DecidableEq ι] {s : Finset ι}

omit [DecidableEq ι] in
/-- A polynomial of degree less than `#s` that vanishes at `#s` points with unit differences. -/
theorem eq_zero_of_eval_eq_zero {f : R[X]} {u : ι → R}
    (hu : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (u i - u j)) (hf : ∀ i ∈ s, f.eval (u i) = 0)
    (hd : f.degree < #s) : f = 0 := by
  have hdvd : ∏ i ∈ s, (X - C (u i)) ∣ f :=
    Finset.prod_dvd_of_coprime
      (fun i hi j hj hij => isCoprime_X_sub_C_of_isUnit_sub (hu i hi j hj hij))
      fun i hi => dvd_iff_isRoot.mpr (hf i hi)
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim _ _
  by_contra h0
  refine (monic_prod_of_monic s _ fun i _ => monic_X_sub_C (u i)).not_dvd_of_degree_lt h0 ?_ hdvd
  rwa [degree_prod_of_monic _ _ fun i _ => monic_X_sub_C (u i),
    sum_congr rfl fun i _ => degree_X_sub_C (u i), sum_const, nsmul_one]

variable {v v' : ι → R}

/-- The basis polynomial at the inverse node `v' i`. -/
noncomputable def basis (s : Finset ι) (v v' : ι → R) (i : ι) : R[X] :=
  ∏ j ∈ s.erase i, C (Ring.inverse (1 - v j * v' i)) * (1 - C (v j) * X)

theorem eval_basis_zero (i : ι) :
    (basis s v v' i).eval 0 = ∏ j ∈ s.erase i, Ring.inverse (1 - v j * v' i) := by
  rw [basis, eval_prod]
  exact prod_congr rfl fun j _ => by simp

theorem eval_basis_self (hu : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (1 - v j * v' i)) {i : ι}
    (hi : i ∈ s) : (basis s v v' i).eval (v' i) = 1 := by
  rw [basis, eval_prod]
  refine prod_eq_one fun j hj => ?_
  have h := hu i hi j (mem_of_mem_erase hj) (ne_of_mem_erase hj).symm
  simpa using Ring.inverse_mul_cancel _ h

theorem eval_basis_ne (hv : ∀ i, v i * v' i = 1) {i j : ι} (hj : j ∈ s) (hij : j ≠ i) :
    (basis s v v' i).eval (v' j) = 0 := by
  rw [basis, eval_prod]
  exact prod_eq_zero (mem_erase.mpr ⟨hij, hj⟩) (by simp [hv])

theorem degree_basis_lt {i : ι} (hi : i ∈ s) : (basis s v v' i).degree < #s := by
  refine (degree_prod_le _ _).trans_lt (lt_of_le_of_lt (sum_le_card_nsmul _ _ 1 fun j _ => ?_) ?_)
  · have h : C (Ring.inverse (1 - v j * v' i)) * (1 - C (v j) * X) =
        C (-(Ring.inverse (1 - v j * v' i) * v j)) * X + C (Ring.inverse (1 - v j * v' i)) := by
      simp only [C_neg, C_mul]; ring
    rw [h]
    exact degree_linear_le
  · rw [card_erase_of_mem hi, nsmul_one]
    exact_mod_cast Nat.sub_lt (card_pos.mpr ⟨i, hi⟩) one_pos

omit [DecidableEq ι] in
theorem isUnit_sub (hv : ∀ i, v i * v' i = 1)
    (hu : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (1 - v j * v' i)) :
    ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (v' i - v' j) := fun i hi j hj hij => by
  have h : v' i - v' j = -(v' j * (1 - v j * v' i)) := by linear_combination (-v' i) * hv j
  rw [h]
  exact ((IsUnit.of_mul_eq_one (a := _) (v j) (by rw [mul_comm, hv])).mul (hu i hi j hj hij)).neg

/-- Interpolation of a polynomial of small degree at the inverse nodes. -/
theorem sum_basis_eq (hv : ∀ i, v i * v' i = 1)
    (hu : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (1 - v j * v' i)) {g : R[X]} (hg : g.degree < #s) :
    ∑ i ∈ s, C (g.eval (v' i)) * basis s v v' i = g := by
  refine sub_eq_zero.mp (eq_zero_of_eval_eq_zero (isUnit_sub hv hu) (fun i hi => ?_)
    ((degree_sub_le _ _).trans_lt (max_lt ?_ hg)))
  · rw [eval_sub, eval_finset_sum, sum_eq_single_of_mem i hi fun j _ hj => by
      rw [eval_mul, eval_basis_ne hv hi (Ne.symm hj), mul_zero], eval_mul, eval_C,
      eval_basis_self hu hi, mul_one, sub_self]
  · refine (degree_sum_le _ _).trans_lt ((Finset.sup_lt_iff ?_).mpr fun i hi => ?_)
    · exact WithBot.bot_lt_coe _
    · rw [← smul_eq_C_mul]
      exact (degree_smul_le _ _).trans_lt (degree_basis_lt hi)

/-- **The weights `∏_{j ≠ i} (1 - v j / v i)⁻¹` sum to `1`.** -/
theorem sum_prod_inverse (hv : ∀ i, v i * v' i = 1)
    (hu : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (1 - v j * v' i)) (hs : s.Nonempty) :
    ∑ i ∈ s, ∏ j ∈ s.erase i, Ring.inverse (1 - v j * v' i) = 1 := by
  have h := congrArg (eval 0) (sum_basis_eq hv hu (g := 1)
    (degree_one_le.trans_lt (by exact_mod_cast hs.card_pos)))
  simpa [eval_finset_sum, eval_basis_zero] using h

/-- **The weights divided by the nodes sum to `0`.** -/
theorem sum_mul_prod_inverse (hv : ∀ i, v i * v' i = 1)
    (hu : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (1 - v j * v' i)) (hs : 1 < #s) :
    ∑ i ∈ s, v' i * ∏ j ∈ s.erase i, Ring.inverse (1 - v j * v' i) = 0 := by
  have h := congrArg (eval 0) (sum_basis_eq hv hu (g := X)
    (degree_X_le.trans_lt (by exact_mod_cast hs)))
  simpa [eval_finset_sum, eval_basis_zero] using h

end Lagrange

/-! ## The nodes `c p^k` and `p^k` -/

variable {p p' c c' : R}

/-- `c^k p^{k(k+1)} / ((p c; p)_k (p; p)_k)`. -/
noncomputable def W (p c : R) (k : ℕ) : R :=
  c ^ k * p ^ (k * (k + 1)) * Ring.inverse (qPochFinRing (p * c) p k * qPochFinRing p p k)

/-- The weight in the family of `c`, truncated at `N`. -/
noncomputable def WN (p c c' : R) (N k : ℕ) : R :=
  W p c k * Ring.inverse (qPochFinRing p p (N - 1 - k) * qPochFinRing c' p (N - k))

/-- The conditions on `p` and `c`: they are invertible, and the differences of nodes are units. -/
structure Generic (p p' c c' : R) : Prop where
  p_mul : p * p' = 1
  c_mul : c * c' = 1
  pow : ∀ n : ℕ, IsUnit (1 - p * p ^ n)
  left : ∀ n : ℕ, IsUnit (1 - c * p ^ n)
  right : ∀ n : ℕ, IsUnit (1 - c' * p ^ n)

theorem Generic.symm (h : Generic p p' c c') : Generic p p' c' c :=
  ⟨h.p_mul, by rw [mul_comm, h.c_mul], h.pow, h.right, h.left⟩

theorem Generic.left_succ (h : Generic p p' c c') (n : ℕ) : IsUnit (1 - p * c * p ^ n) := by
  have := h.left (n + 1)
  rwa [pow_succ', ← mul_assoc, mul_comm c p] at this

theorem isUnit_qPoch {x : R} (h : ∀ n : ℕ, IsUnit (1 - x * p ^ n)) (N : ℕ) :
    IsUnit (qPochFinRing x p N) := IsUnit.prod_iff.mpr fun n _ => h n

theorem pow_mul_pow_cancel (hp : p * p' = 1) (j m : ℕ) : p ^ (j + m) * p' ^ j = p ^ m := by
  rw [pow_add, mul_right_comm, ← mul_pow, hp, one_pow, one_mul]

/-- `∏_{j<k} (1 - d⁻¹ p^{j-k}) = (p d; p)_k / ((-d)^k p^{k(k+1)/2})`, without division. -/
theorem prod_reflect {d d' : R} (hp : p * p' = 1) (hd : d * d' = 1) (k : ℕ) :
    (∏ j ∈ range k, (1 - d' * (p ^ j * p' ^ k))) *
      ((-d) ^ k * p ^ (∑ m ∈ range k, (m + 1))) = qPochFinRing (p * d) p k := by
  have hr : ∏ j ∈ range k, (1 - d' * (p ^ j * p' ^ k)) =
      ∏ m ∈ range k, (1 - d' * p' ^ (m + 1)) := by
    rw [← prod_range_reflect]
    refine prod_congr rfl fun j hj => ?_
    rw [mem_range] at hj
    have e : p' ^ k = p' ^ (k - 1 - j) * p' ^ (j + 1) := by rw [← pow_add]; congr 1; omega
    rw [e, ← mul_assoc (p ^ (k - 1 - j)), ← mul_pow, hp, one_pow, one_mul]
  have hc : (-d) ^ k = ∏ _m ∈ range k, (-d) := by rw [prod_const, card_range]
  rw [hr, ← prod_pow_eq_pow_sum, hc, ← prod_mul_distrib, ← prod_mul_distrib, qPochFinRing]
  refine prod_congr rfl fun m _ => ?_
  have hm : p ^ (m + 1) * p' ^ (m + 1) = 1 := by rw [← mul_pow, hp, one_pow]
  rw [show p * d * p ^ m = d * p ^ (m + 1) by ring]
  linear_combination (d * d') * hm + hd

/-- The product over the whole other family, seen from the node `k`. -/
theorem prod_other {d d' : R} (hp : p * p' = 1) (hd : d * d' = 1) {N k : ℕ} (hk : k ≤ N) :
    (∏ j ∈ range N, (1 - d' * (p ^ j * p' ^ k))) *
      ((-d) ^ k * p ^ (∑ m ∈ range k, (m + 1))) =
      qPochFinRing (p * d) p k * qPochFinRing d' p (N - k) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [prod_range_add, ← prod_reflect hp hd, Nat.add_sub_cancel_left, mul_right_comm]
  exact congrArg _ (prod_congr rfl fun j _ => by rw [pow_mul_pow_cancel hp])

/-- The product over the node's own family. -/
theorem prod_own (hp : p * p' = 1) {N k : ℕ} (hk : k < N) :
    (∏ j ∈ (range N).erase k, (1 - p ^ j * p' ^ k)) *
      ((-1) ^ k * p ^ (∑ m ∈ range k, (m + 1))) =
      qPochFinRing p p k * qPochFinRing p p (N - 1 - k) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hk
  have h1 : (range (k + m + 1)).erase k = (range k).disjUnion
      ((range m).map ⟨fun j => k + (1 + j), fun a b h => by simpa using h⟩) (by
        rw [disjoint_left]; intro a ha hb
        simp only [mem_map, mem_range, Function.Embedding.coeFn_mk] at ha hb
        obtain ⟨b, -, rfl⟩ := hb; omega) := by
    ext a
    simp only [mem_erase, mem_range, mem_disjUnion, mem_map, Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨h1, h2⟩
      rcases Nat.lt_or_gt_of_ne h1 with h | h
      · exact Or.inl h
      · exact Or.inr ⟨a - k - 1, by omega, by omega⟩
    · rintro (h | ⟨b, hb, rfl⟩) <;> constructor <;> omega
  have h2 := prod_reflect (d := 1) (d' := 1) hp (one_mul 1) k
  simp only [one_mul, mul_one] at h2
  rw [h1, prod_disjUnion, prod_map, mul_right_comm, h2, show k + m + 1 - 1 - k = m by omega]
  refine congrArg _ (prod_congr rfl fun j _ => ?_)
  change 1 - p ^ (k + (1 + j)) * p' ^ k = _
  rw [pow_mul_pow_cancel hp, pow_add, pow_one]

theorem inverse_prod {ι : Type*} (s : Finset ι) (g : ι → R) :
    ∏ i ∈ s, Ring.inverse (g i) = Ring.inverse (∏ i ∈ s, g i) :=
  (map_prod (MonoidWithZero.inverse : R →*₀ R) g s).symm

/-- **The residue weight at the node `k`.** -/
theorem prod_node (h : Generic p p' c c') {N k : ℕ} (hk : k < N) :
    (∏ j ∈ (range N).erase k, Ring.inverse (1 - p ^ j * p' ^ k)) *
      ∏ j ∈ range N, Ring.inverse (1 - c' * (p ^ j * p' ^ k)) = WN p c c' N k := by
  have h1 := prod_own h.p_mul hk
  have h2 := prod_other h.p_mul h.c_mul hk.le
  have e : p ^ (k * (k + 1)) = p ^ (∑ m ∈ range k, (m + 1)) * p ^ (∑ m ∈ range k, (m + 1)) := by
    rw [← pow_add]
    congr 1
    have h3 := Finset.sum_range_id_mul_two (k + 1)
    rw [Finset.sum_range_succ' (fun m => m) k, Nat.add_sub_cancel, add_zero] at h3
    linarith
  have hs : ((-1 : R) ^ k) * (-1) ^ k = 1 := by rw [← mul_pow]; simp
  have hAB := ((isUnit_qPoch h.pow (N - 1 - k)).mul (isUnit_qPoch h.right (N - k))).mul
    ((isUnit_qPoch h.left_succ k).mul (isUnit_qPoch h.pow k))
  rw [inverse_prod, inverse_prod, ← Ring.mul_inverse_rev, WN, W, mul_assoc,
    ← Ring.mul_inverse_rev]
  set A := ∏ j ∈ (range N).erase k, (1 - p ^ j * p' ^ k)
  set B := ∏ j ∈ range N, (1 - c' * (p ^ j * p' ^ k))
  set P := p ^ (∑ m ∈ range k, (m + 1))
  have key : (B * A) * (c ^ k * p ^ (k * (k + 1))) =
      qPochFinRing p p (N - 1 - k) * qPochFinRing c' p (N - k) *
        (qPochFinRing (p * c) p k * qPochFinRing p p k) := by
    have h12 := congrArg₂ (· * ·) h1 h2
    simp only [neg_pow c] at h12
    rw [e]
    linear_combination h12 - B * A * (c ^ k * (P * P)) * hs
  have hM := isUnit_of_mul_isUnit_right (key ▸ hAB)
  rw [← key, Ring.mul_inverse_rev (B * A), Ring.mul_inverse_cancel_left _ _ hM]

/-- The nodes `c p^k` and `p^k`. -/
def node (p c : R) : ℕ ⊕ ℕ → R := Sum.elim (fun k => c * p ^ k) fun k => p ^ k

theorem node_mul (h : Generic p p' c c') (i : ℕ ⊕ ℕ) : node p c i * node p' c' i = 1 := by
  have hk : ∀ k, p ^ k * p' ^ k = 1 := fun k => by rw [← mul_pow, h.p_mul, one_pow]
  cases i with
  | inl k =>
    change c * p ^ k * (c' * p' ^ k) = 1
    linear_combination (c * c') * hk k + h.c_mul
  | inr k => exact hk k

/-- A difference `1 - d p^{b-a}` is a unit. -/
theorem isUnit_ratio {d d' : R} (hp : p * p' = 1) (hd : d * d' = 1)
    (h1 : ∀ n : ℕ, IsUnit (1 - d * p ^ n)) (h2 : ∀ n : ℕ, IsUnit (1 - d' * p ^ n)) (a b : ℕ) :
    IsUnit (1 - d * (p ^ b * p' ^ a)) := by
  rcases le_total a b with hab | hab
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hab
    rw [pow_mul_pow_cancel hp]
    exact h1 m
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hab
    have hm : p ^ m * p' ^ m = 1 := by rw [← mul_pow, hp, one_pow]
    have hb : p ^ b * p' ^ (b + m) = p' ^ m := by
      rw [pow_add, ← mul_assoc, ← mul_pow, hp, one_pow, one_mul]
    have e : 1 - d * (p ^ b * p' ^ (b + m)) = -(d * p' ^ m) * (1 - d' * p ^ m) := by
      rw [hb]; linear_combination (-(d * d')) * hm - hd
    rw [e]
    refine (IsUnit.neg (IsUnit.of_mul_eq_one (a := _) (d' * p ^ m) ?_)).mul (h2 m)
    linear_combination (d * d') * hm + hd

theorem isUnit_node (h : Generic p p' c c') (i j : ℕ ⊕ ℕ) (hij : i ≠ j) :
    IsUnit (1 - node p c j * node p' c' i) := by
  have own : ∀ a b : ℕ, a ≠ b → IsUnit (1 - p ^ b * p' ^ a) := fun a b hab => by
    rcases Nat.lt_or_gt_of_ne hab with hlt | hlt
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hlt
      rw [add_assoc, pow_mul_pow_cancel h.p_mul, pow_succ']
      exact h.pow m
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hlt
      have hm : p ^ (m + 1) * p' ^ (m + 1) = 1 := by rw [← mul_pow, h.p_mul, one_pow]
      have hb : p ^ b * p' ^ (b + m + 1) = p' ^ (m + 1) := by
        rw [add_assoc, pow_add, ← mul_assoc, ← mul_pow, h.p_mul, one_pow, one_mul]
      have e : 1 - p ^ b * p' ^ (b + m + 1) = -p' ^ (m + 1) * (1 - p * p ^ m) := by
        rw [hb, ← pow_succ']; linear_combination -hm
      rw [e]
      exact (IsUnit.neg (IsUnit.of_mul_eq_one (a := _) (p ^ (m + 1)) (by rw [mul_comm, hm]))).mul
        (h.pow m)
  rcases i with a | a <;> rcases j with b | b
  · have e : 1 - c * p ^ b * (c' * p' ^ a) = 1 - p ^ b * p' ^ a := by
      linear_combination (-(p ^ b * p' ^ a)) * h.c_mul
    change IsUnit (1 - c * p ^ b * (c' * p' ^ a))
    rw [e]
    exact own a b fun e => hij (congrArg _ e)
  · have e : 1 - p ^ b * (c' * p' ^ a) = 1 - c' * (p ^ b * p' ^ a) := by ring
    change IsUnit (1 - p ^ b * (c' * p' ^ a))
    rw [e]
    exact isUnit_ratio h.p_mul h.symm.c_mul h.right h.left a b
  · change IsUnit (1 - c * p ^ b * p' ^ a)
    rw [mul_assoc]
    exact isUnit_ratio h.p_mul h.c_mul h.left h.right a b
  · exact own a b fun e => hij (congrArg _ e)

theorem prod_inl (h : Generic p p' c c') {N k : ℕ} (hk : k < N) :
    ∏ j ∈ ((range N).disjSum (range N)).erase (Sum.inl k),
      Ring.inverse (1 - node p c j * node p' c' (Sum.inl k)) = WN p c c' N k := by
  have : ((range N).disjSum (range N)).erase (Sum.inl k) =
      ((range N).erase k).disjSum (range N) := by
    ext (a | a) <;> simp
  rw [this, prod_disjSum, ← prod_node h hk]
  refine congrArg₂ _ (prod_congr rfl fun j _ => ?_) (prod_congr rfl fun j _ => ?_)
  · change Ring.inverse (1 - c * p ^ j * (c' * p' ^ k)) = _
    exact congrArg _ (by linear_combination (-(p ^ j * p' ^ k)) * h.c_mul)
  · change Ring.inverse (1 - p ^ j * (c' * p' ^ k)) = _
    exact congrArg _ (by ring)

theorem prod_inr (h : Generic p p' c c') {N k : ℕ} (hk : k < N) :
    ∏ j ∈ ((range N).disjSum (range N)).erase (Sum.inr k),
      Ring.inverse (1 - node p c j * node p' c' (Sum.inr k)) = WN p c' c N k := by
  have : ((range N).disjSum (range N)).erase (Sum.inr k) =
      (range N).disjSum ((range N).erase k) := by
    ext (a | a) <;> simp
  rw [this, prod_disjSum, ← prod_node h.symm hk, mul_comm]
  refine congrArg _ (prod_congr rfl fun j _ => ?_)
  change Ring.inverse (1 - c * p ^ j * p' ^ k) = _
  rw [mul_assoc]

/-- **The weights sum to `1`.** -/
theorem sum_weights (h : Generic p p' c c') {N : ℕ} (hN : 0 < N) :
    ∑ k ∈ range N, WN p c c' N k + ∑ k ∈ range N, WN p c' c N k = 1 := by
  rw [← sum_prod_inverse (s := (range N).disjSum (range N)) (node_mul h)
    (fun i _ j _ hij => isUnit_node h i j hij) ⟨Sum.inl 0, by simpa using hN⟩, sum_disjSum]
  exact congrArg₂ _ (sum_congr rfl fun k hk => (prod_inl h (mem_range.mp hk)).symm)
    (sum_congr rfl fun k hk => (prod_inr h (mem_range.mp hk)).symm)

/-- **The weights divided by the nodes sum to `0`.** -/
theorem sum_weights_div (h : Generic p p' c c') {N : ℕ} (hN : 0 < N) :
    c' * ∑ k ∈ range N, p' ^ k * WN p c c' N k + ∑ k ∈ range N, p' ^ k * WN p c' c N k = 0 := by
  rw [← sum_mul_prod_inverse (s := (range N).disjSum (range N)) (node_mul h)
    (fun i _ j _ hij => isUnit_node h i j hij) (by rw [card_disjSum, card_range]; omega),
    sum_disjSum, mul_sum]
  refine congrArg₂ _ (sum_congr rfl fun k hk => ?_) (sum_congr rfl fun k hk => ?_)
  · rw [prod_inl h (mem_range.mp hk), ← mul_assoc]; rfl
  · rw [prod_inr h (mem_range.mp hk)]; rfl

/-- The step from one weight to the next. -/
theorem W_succ (h : Generic p p' c c') (k : ℕ) :
    W p c (k + 1) * ((1 - p ^ (k + 1)) * (1 - c * p ^ (k + 1))) =
      W p c k * (c * (p ^ (k + 1)) ^ 2) := by
  have e1 : qPochFinRing p p (k + 1) = qPochFinRing p p k * (1 - p * p ^ k) := prod_range_succ _ _
  have e2 : qPochFinRing (p * c) p (k + 1) = qPochFinRing (p * c) p k * (1 - p * c * p ^ k) :=
    prod_range_succ _ _
  have e3 : p ^ ((k + 1) * (k + 1 + 1)) = p ^ (k * (k + 1)) * (p ^ (k + 1)) ^ 2 := by
    rw [← pow_mul, ← pow_add]; congr 1; ring
  have e4 : (1 - p ^ (k + 1)) * (1 - c * p ^ (k + 1)) = (1 - p * c * p ^ k) * (1 - p * p ^ k) := by
    rw [pow_succ']; ring
  have u : IsUnit ((1 - p * c * p ^ k) * (1 - p * p ^ k)) := (h.left_succ k).mul (h.pow k)
  rw [W, W, e1, e2, e3, e4, mul_mul_mul_comm (qPochFinRing (p * c) p k), Ring.mul_inverse_rev]
  linear_combination (c ^ (k + 1) * (p ^ (k * (k + 1)) * (p ^ (k + 1)) ^ 2) *
    Ring.inverse (qPochFinRing (p * c) p k * qPochFinRing p p k)) * Ring.inverse_mul_cancel _ u

end QOU.Core.QPochhammerPartialFractions
