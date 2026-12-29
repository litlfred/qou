/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Antidiag.Pi
import Mathlib.Data.Sym.Card
import Mathlib.RingTheory.Polynomial.HilbertPoly
import Mathlib.Tactic

/-!
# Counting the lattice points of a half-open simplex

Let `Λ` be a group of rational vectors `a : I → ℚ` with `|I| = d + 1` that contains the integer
vectors, has integral coordinate sums, and has finitely many points in the unit cube. For a subset
`A` of the coordinates the half-open cone asks for `0 ≤ aᵢ` when `i ∈ A` and `0 < aᵢ` otherwise.
Its points of height `t` are counted by a polynomial of degree `d` in `t ≥ 1`, and replacing `t`
by `-t` exchanges `A` with its complement up to the sign `(-1) ^ d`.
-/

set_option autoImplicit false

namespace MathlibExt.HalfOpenSimplexCount

open Finset Polynomial

section Poly

/-- The Hilbert polynomial of one box point vanishes in the range where the box point is too high. -/
theorem eval_preHilbertPoly_of_lt {d t k : ℕ} (htk : t < k) (hk : k ≤ t + d) :
    (preHilbertPoly ℚ d k).eval (t : ℚ) = 0 := by
  obtain ⟨m, rfl⟩ : ∃ m, k = t + 1 + m := ⟨k - (t + 1), by omega⟩
  have : (t : ℚ) - ((t + 1 + m : ℕ) : ℚ) + 1 = -(m : ℚ) := by push_cast; ring
  rw [preHilbertPoly, eval_smul, eval_comp]
  simp only [eval_add, eval_sub, eval_X, eval_C, eval_one]
  rw [this, ascPochhammer_eval_neg_coe_nat_of_lt (by omega), smul_zero]

theorem eval_ascPochhammer (d : ℕ) (x : ℚ) :
    (ascPochhammer ℚ d).eval x = ∏ j ∈ range d, (x + j) := by
  induction d with
  | zero => simp
  | succ d ih => rw [ascPochhammer_succ_eval, ih, prod_range_succ]

/-- The reflection `t ↦ -t` exchanges the heights `k` and `d + 1 - k`. -/
theorem eval_neg_preHilbertPoly {d k k' : ℕ} (hk : k + k' = d + 1) (x : ℚ) :
    (preHilbertPoly ℚ d k).eval (-x) = (-1) ^ d * (preHilbertPoly ℚ d k').eval x := by
  have h1 : (k' : ℚ) = d + 1 - k := by
    have : ((k + k' : ℕ) : ℚ) = ((d + 1 : ℕ) : ℚ) := by rw [hk]
    push_cast at this; linarith
  rw [preHilbertPoly, preHilbertPoly, eval_smul, eval_smul, eval_comp, eval_comp]
  simp only [eval_add, eval_sub, eval_X, eval_C, eval_one, smul_eq_mul]
  rw [eval_ascPochhammer, eval_ascPochhammer, h1, mul_left_comm]
  congr 1
  have hc : ((-1 : ℚ)) ^ d = ∏ _j ∈ range d, (-1 : ℚ) := by simp
  rw [← prod_range_reflect, hc, ← prod_mul_distrib]
  refine prod_congr rfl fun j hj => ?_
  have hj := mem_range.1 hj
  rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]
  push_cast; ring

end Poly

variable {I : Type*} [Fintype I] [DecidableEq I]

/-- The half-open cone: `0 ≤ aᵢ` for `i ∈ A`, `0 < aᵢ` for `i ∉ A`. -/
def HalfOpen (A : Finset I) (a : I → ℚ) : Prop := ∀ i, 0 ≤ a i ∧ (i ∉ A → 0 < a i)

/-- The half-open unit cube: `[0, 1)` in the directions of `A`, `(0, 1]` in the others. -/
def InBox (A : Finset I) (b : I → ℚ) : Prop :=
  ∀ i, 0 ≤ b i ∧ b i ≤ 1 ∧ (i ∈ A → b i < 1) ∧ (i ∉ A → 0 < b i)

theorem inBox_compl {A : Finset I} {b : I → ℚ} : InBox Aᶜ (1 - b) ↔ InBox A b := by
  refine forall_congr' fun i => ?_
  simp only [Pi.sub_apply, Pi.one_apply, mem_compl, not_not, sub_nonneg, sub_lt_self_iff, sub_pos,
    tsub_le_iff_right, le_add_iff_nonneg_right]
  tauto

omit [Fintype I] in
/-- Every point of the half-open cone is a box point plus a vector of natural numbers. -/
theorem exists_box {A : Finset I} {a : I → ℚ} (ha : HalfOpen A a) :
    ∃ k : I → ℕ, InBox A fun i => a i - k i := by
  refine ⟨fun i => if i ∈ A then ⌊a i⌋₊ else ⌈a i⌉₊ - 1, fun i => ?_⟩
  by_cases hi : i ∈ A
  · have h1 := Nat.floor_le (ha i).1
    have h2 := Nat.lt_floor_add_one (a i)
    simp only [hi, if_true, not_true, false_imp_iff, forall_const, and_true]
    exact ⟨by linarith, by linarith, by linarith⟩
  · have h0 := (ha i).2 hi
    have h1 := Nat.le_ceil (a i)
    have h2 := Nat.ceil_lt_add_one h0.le
    have h3 : 1 ≤ ⌈a i⌉₊ := Nat.one_le_iff_ne_zero.2 (Nat.ceil_pos.2 h0).ne'
    simp only [hi, if_false, not_false_iff, false_imp_iff, forall_const, true_and, Nat.cast_sub h3,
      Nat.cast_one]
    exact ⟨by linarith, by linarith, by linarith⟩

omit [Fintype I] in
/-- The decomposition into a box point and a vector of natural numbers is unique. -/
theorem box_unique {A : Finset I} {b b' : I → ℚ} {k k' : I → ℕ} (hb : InBox A b)
    (hb' : InBox A b') (h : ∀ i, b i + k i = b' i + k' i) : k = k' := by
  funext i
  obtain ⟨h1, h2, h3, h4⟩ := hb i
  obtain ⟨h1', h2', h3', h4'⟩ := hb' i
  have h := h i
  have key : ((k i : ℤ) : ℚ) - (k' i : ℤ) < 1 ∧ ((k' i : ℤ) : ℚ) - (k i : ℤ) < 1 := by
    push_cast
    by_cases hi : i ∈ A
    · have := h3 hi; have := h3' hi; constructor <;> linarith
    · have := h4 hi; have := h4' hi; constructor <;> linarith
  have k1 : (k i : ℤ) - k' i < 1 := by exact_mod_cast key.1
  have k2 : (k' i : ℤ) - k i < 1 := by exact_mod_cast key.2
  omega

theorem card_piAntidiag_univ {d : ℕ} (hI : Fintype.card I = d + 1) (m : ℕ) :
    (piAntidiag (univ : Finset I) m).card = (m + d).choose d := by
  rw [← map_sym_eq_piAntidiag, card_map, sym_univ, card_univ, Sym.card_sym_eq_choose, hI,
    ← Nat.choose_symm_of_eq_add (n := m + d) (a := m) rfl]
  congr 1; omega

variable (L : AddSubgroup (I → ℚ))

/-- The points of `L` of height `t` in the half-open cone. -/
def slice (A : Finset I) (t : ℕ) : Set (I → ℚ) := {a | a ∈ L ∧ HalfOpen A a ∧ ∑ i, a i = t}

/-- The box points of `L`. -/
def boxPts (A : Finset I) : Set (I → ℚ) := {b | b ∈ L ∧ InBox A b}

/-- The height of a box point, as a natural number. -/
def ht (b : I → ℚ) : ℕ := ⌊∑ i, b i⌋₊

section Count

variable {L} {d : ℕ} (hI : Fintype.card I = d + 1)
  (hnat : ∀ k : I → ℕ, (fun i => (k i : ℚ)) ∈ L)
  (hint : ∀ a ∈ L, ∃ z : ℤ, ∑ i, a i = z)
  (hfin : {b | b ∈ L ∧ ∀ i, 0 ≤ b i ∧ b i ≤ 1}.Finite)

omit [Fintype I] [DecidableEq I] in
include hfin in
theorem boxPts_finite (A : Finset I) : (boxPts L A).Finite :=
  hfin.subset fun _ hb => ⟨hb.1, fun i => ⟨(hb.2 i).1, (hb.2 i).2.1⟩⟩

omit [DecidableEq I] in
include hint in
theorem ht_cast {A : Finset I} {b : I → ℚ} (hb : b ∈ boxPts L A) : (ht b : ℚ) = ∑ i, b i := by
  obtain ⟨z, hz⟩ := hint b hb.1
  have h0 : 0 ≤ ∑ i, b i := sum_nonneg fun i _ => (hb.2 i).1
  rw [hz] at h0
  obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le (by exact_mod_cast h0 : 0 ≤ z)
  rw [ht, hz]; simp

omit [DecidableEq I] in
include hI hint in
theorem ht_le {A : Finset I} {b : I → ℚ} (hb : b ∈ boxPts L A) : ht b ≤ d + 1 := by
  have : (ht b : ℚ) ≤ (d + 1 : ℕ) := by
    rw [ht_cast hint hb, ← hI]
    simpa using sum_le_sum fun i (_ : i ∈ univ) => (hb.2 i).2.1
  exact_mod_cast this

/-- The counting polynomial of the half-open cone. -/
noncomputable def countPoly (d : ℕ) (A : Finset I) (hf : (boxPts L A).Finite) : ℚ[X] :=
  ∑ b ∈ hf.toFinset, preHilbertPoly ℚ d (ht b)

include hI hnat hint in
/-- **The count.** For `t ≥ 1` the polynomial counts the points of height `t`. -/
theorem ncard_slice (A : Finset I) (hf : (boxPts L A).Finite) {t : ℕ} (ht1 : 1 ≤ t) :
    (slice L A t).Finite ∧ ((slice L A t).ncard : ℚ) = (countPoly d A hf).eval (t : ℚ) := by
  let g : (I → ℚ) → Finset (I → ℚ) := fun b =>
    if ht b ≤ t then (piAntidiag univ (t - ht b)).image fun k : I → ℕ => fun i => b i + k i else ∅
  have hinj : ∀ b : I → ℚ, Function.Injective fun k : I → ℕ => fun i => b i + (k i : ℚ) :=
    fun b k k' h => funext fun i => by simpa using congrFun h i
  have hS : slice L A t = ↑(hf.toFinset.biUnion g) := by
    ext a
    simp only [coe_biUnion, Set.mem_iUnion, Finset.mem_coe, Set.Finite.mem_toFinset, exists_prop]
    constructor
    · rintro ⟨haL, ha, hs⟩
      obtain ⟨k, hk⟩ := exists_box ha
      have hb : (fun i => a i - k i) ∈ boxPts L A := ⟨L.sub_mem haL (hnat k), hk⟩
      have hh := ht_cast hint hb
      rw [sum_sub_distrib, hs] at hh
      have hh : t = ht (fun i => a i - k i) + ∑ i, k i := by
        have : (t : ℚ) = ((ht (fun i => a i - k i) + ∑ i, k i : ℕ) : ℚ) := by
          push_cast; linarith
        exact_mod_cast this
      refine ⟨_, hb, ?_⟩
      simp only [g]
      rw [if_pos (by omega), mem_image]
      refine ⟨k, mem_piAntidiag.2 ⟨?_, fun _ _ => mem_univ _⟩,
        funext fun i => by ring⟩
      change ∑ i, k i = _
      omega
    · rintro ⟨b, hb, hab⟩
      simp only [g] at hab
      split_ifs at hab with hle
      · obtain ⟨k, hk, rfl⟩ := mem_image.1 hab
        have hk := (mem_piAntidiag.1 hk).1
        refine ⟨L.add_mem hb.1 (hnat k), fun i => ⟨add_nonneg (hb.2 i).1 (Nat.cast_nonneg _),
          fun hi => add_pos_of_pos_of_nonneg ((hb.2 i).2.2.2 hi) (Nat.cast_nonneg _)⟩, ?_⟩
        rw [sum_add_distrib, ← ht_cast hint hb, ← Nat.cast_sum, ← Nat.cast_add]
        congr 1
        have : ∑ i, k i = t - ht b := hk
        omega
      · simp at hab
  refine ⟨hS ▸ finite_toSet _, ?_⟩
  rw [hS, Set.ncard_coe_finset, card_biUnion, countPoly, eval_finset_sum, Nat.cast_sum]
  · refine sum_congr rfl fun b hb => ?_
    have hb := hf.mem_toFinset.1 hb
    simp only [g]
    split_ifs with hle
    · rw [card_image_of_injective _ (hinj b), card_piAntidiag_univ hI,
        preHilbertPoly_eq_choose_sub_add ℚ d (hle.trans (Nat.le_add_right _ _))]
      congr 2; omega
    · have := ht_le hI hint hb
      rw [eval_preHilbertPoly_of_lt (by omega) (by omega)]; simp
  · intro b hb b' hb' hne
    have hb := (hf.mem_toFinset.1 hb).2
    have hb' := (hf.mem_toFinset.1 hb').2
    refine disjoint_left.2 fun a h h' => hne ?_
    simp only [g] at h h'
    split_ifs at h h' <;> first | (exfalso; simp at h h'; done) | skip
    rw [mem_image] at h h'
    obtain ⟨k, -, rfl⟩ := h
    obtain ⟨k', -, he⟩ := h'
    have hk := box_unique hb' hb fun i => congrFun he i
    subst hk
    funext i
    simpa using (congrFun he i).symm

include hI hint hnat in
/-- **Reflection.** Evaluating at `-t` exchanges `A` with its complement. -/
theorem countPoly_eval_neg (A : Finset I) (hf : (boxPts L A).Finite) (hf' : (boxPts L Aᶜ).Finite)
    (x : ℚ) : (countPoly d A hf).eval (-x) = (-1) ^ d * (countPoly d Aᶜ hf').eval x := by
  have h1 : (1 : I → ℚ) ∈ L := by simpa [← Pi.one_def] using hnat fun _ => 1
  have hmap : ∀ {B : Finset I} {b : I → ℚ}, b ∈ boxPts L B → 1 - b ∈ boxPts L Bᶜ :=
    fun hb => ⟨L.sub_mem h1 hb.1, inBox_compl.2 hb.2⟩
  rw [countPoly, countPoly, eval_finset_sum, eval_finset_sum, mul_sum]
  refine sum_bij' (fun b _ => 1 - b) (fun b _ => 1 - b) (fun b hb => ?_) (fun b hb => ?_)
    (fun b _ => sub_sub_cancel _ _) (fun b _ => sub_sub_cancel _ _) fun b hb => ?_
  · simpa using hmap (hf.mem_toFinset.1 hb)
  · simpa using hmap (hf'.mem_toFinset.1 hb)
  · have hb := hf.mem_toFinset.1 hb
    refine eval_neg_preHilbertPoly ?_ x
    have : ((ht b + ht (1 - b) : ℕ) : ℚ) = ((d + 1 : ℕ) : ℚ) := by
      rw [Nat.cast_add, ht_cast hint hb, ht_cast hint (hmap hb), ← hI]
      simp
    exact_mod_cast this

include hnat in
/-- The leading coefficient is positive and the degree is at most `d`. -/
theorem countPoly_coeff_pos (A : Finset I) (hf : (boxPts L A).Finite) :
    0 < (countPoly d A hf).coeff d := by
  rw [countPoly, finset_sum_coeff]
  refine sum_pos (fun b _ => ?_) ⟨fun i => ((if i ∈ A then 0 else 1 : ℕ) : ℚ), ?_⟩
  · rw [coeff_preHilbertPoly_self]; positivity
  · refine hf.mem_toFinset.2 ⟨hnat _, fun i => ?_⟩
    by_cases hi : i ∈ A <;> simp [hi]

omit [DecidableEq I] in
theorem natDegree_countPoly_le (A : Finset I) (hf : (boxPts L A).Finite) :
    (countPoly d A hf).natDegree ≤ d :=
  natDegree_sum_le_of_forall_le _ _ fun _ _ => (natDegree_preHilbertPoly ℚ d _).le

end Count

end MathlibExt.HalfOpenSimplexCount
