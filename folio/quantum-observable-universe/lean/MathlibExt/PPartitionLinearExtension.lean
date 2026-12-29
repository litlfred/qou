/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic

/-!
# `P`-partitions and linear extensions

Let `r` be a relation on `{0, …, m - 1}` that respects the labels: `r x y` implies `x ≤ y`. An
*`r`-partition* is a function `σ` with `σ y ≤ σ x` whenever `r x y`. Sorting its values, largest
first and ties by label, gives a permutation, and `σ` is an `r`-partition exactly when that
permutation is a linear extension of `r`. The functions that sort to a given `π` are the sequences
`a₀ ≥ a₁ ≥ ⋯` with a strict step at each descent of `π`, and these are counted by a `q`-binomial
coefficient.

`q` is a unit of a commutative ring, `[k]` is the `q`-integer of an integer `k` (`qz`), and the
`q`-factorial is multiplied out, so nothing is divided.

* `factorial_mul_sum_stepSeq`: `[m]! Σ q^|a| = q^maj ∏ᵢ [N - des + i]` for sequences with prescribed
  strict steps and values below `N`.
* `factorial_mul_sum_partitions`: `[m]! Σ_σ q^|σ| = Σ_π q^(maj π) ∏ᵢ [i - des π + n]`, over the
  `r`-partitions with values at most `n` and the linear extensions of `r`.
-/

set_option autoImplicit false

namespace MathlibExt.PPartitionLinearExtension

open Finset

variable {R : Type*} [CommRing R]

/-! ### `q`-integers -/

/-- The `q`-integer `[k] = (qᵏ - 1)/(q - 1)` for an integer `k`. -/
def qz (q : Rˣ) : ℤ → R
  | Int.ofNat n => ∑ i ∈ range n, (q : R) ^ i
  | Int.negSucc n => -(((q ^ (-(n + 1 : ℤ)) : Rˣ) : R) * ∑ i ∈ range (n + 1), (q : R) ^ i)

theorem qz_natCast (q : Rˣ) (n : ℕ) : qz q n = ∑ i ∈ range n, (q : R) ^ i := rfl

@[simp] theorem qz_zero (q : Rˣ) : qz q 0 = 0 := by
  simpa using qz_natCast q 0

theorem qz_succ (q : Rˣ) (k : ℤ) : qz q (k + 1) = qz q k + ((q ^ k : Rˣ) : R) := by
  rcases k with n | n
  · have : (Int.ofNat n : ℤ) + 1 = ((n + 1 : ℕ) : ℤ) := by simp
    rw [this, qz_natCast, sum_range_succ]
    simp [qz]
  · have e : Int.negSucc n + 1 = -(n : ℤ) := by rw [Int.negSucc_eq]; ring
    have hg : ∀ j : ℕ, ((q ^ (-(j + 1 : ℤ)) : Rˣ) : R) * ∑ i ∈ range (j + 1), (q : R) ^ i
        = ((q ^ (-(j : ℤ)) : Rˣ) : R) * (∑ i ∈ range j, (q : R) ^ i) +
          ((q ^ (-(j + 1 : ℤ)) : Rˣ) : R) := fun j => by
      have : ((q ^ (-(j + 1 : ℤ)) : Rˣ) : R) * (q : R) = ((q ^ (-(j : ℤ)) : Rˣ) : R) := by
        rw [← Units.val_mul, ← zpow_add_one]; congr 2; ring
      rw [sum_range_succ', pow_zero, mul_add, mul_one, ← this, mul_assoc, mul_sum]
      simp only [pow_succ', mul_sum]
    have hn : qz q (-(n : ℤ)) = -(((q ^ (-(n : ℤ)) : Rˣ) : R) * ∑ i ∈ range n, (q : R) ^ i) := by
      cases n with
      | zero => simp
      | succ n =>
        rw [show (-((n + 1 : ℕ) : ℤ)) = Int.negSucc n by rw [Int.negSucc_eq]; push_cast; ring]
        simp only [qz, Int.negSucc_eq]
    rw [e, hn]
    simp only [qz, hg n, Int.negSucc_eq]
    ring

theorem qz_add (q : Rˣ) (a b : ℤ) : qz q (a + b) = qz q a + ((q ^ a : Rˣ) : R) * qz q b := by
  induction b using Int.induction_on with
  | zero => simp
  | succ b ih =>
    rw [← add_assoc, qz_succ, ih, qz_succ, mul_add, ← Units.val_mul, ← zpow_add, add_assoc]
  | pred b ih =>
    have h1 := qz_succ q (a + (-b - 1))
    have h2 := qz_succ q (-(b : ℤ) - 1)
    rw [show a + (-(b : ℤ) - 1) + 1 = a + -b by ring, ih, zpow_add, Units.val_mul] at h1
    rw [sub_add_cancel] at h2
    rw [h2] at h1
    linear_combination -h1

/-- The product `[c] [c + 1] ⋯ [c + m - 1]`. -/
def qrise (q : Rˣ) (c : ℤ) (m : ℕ) : R := ∏ i ∈ range m, qz q (c + i)

/-- The `q`-factorial `[1] [2] ⋯ [m]`. -/
def qfact (q : Rˣ) (m : ℕ) : R := ∏ i ∈ range m, qz q (i + 1)

theorem qrise_sub (q : Rˣ) (c : ℤ) (m : ℕ) :
    qrise q (c + 1) (m + 1) - qrise q c (m + 1) =
      ((q ^ c : Rˣ) : R) * qz q (m + 1) * qrise q (c + 1) m := by
  have h1 : qrise q (c + 1) (m + 1) = qrise q (c + 1) m * qz q (c + (m + 1)) := by
    rw [qrise, prod_range_succ, qrise]; congr 2; ring
  have h2 : qrise q c (m + 1) = qrise q (c + 1) m * qz q c := by
    rw [qrise, prod_range_succ', qrise]
    congr 1
    · exact prod_congr rfl fun i _ => by congr 1; push_cast; ring
    · simp
  rw [h1, h2, qz_add]; ring

theorem qrise_eq_zero (q : Rˣ) {d m : ℕ} (h : d < m) : qrise q (-d) m = 0 :=
  prod_eq_zero (mem_range.2 h) (by simp)

/-! ### Sequences with prescribed strict steps -/

/-- Sequences of length `m` with values below `N` that drop by at least `δ i` after place `i`. -/
def stepSeq (δ : ℕ → ℕ) (m N : ℕ) : Finset (Fin m → ℕ) :=
  (Fintype.piFinset fun _ => range N).filter fun a =>
    ∀ i j : Fin m, (j : ℕ) = i + 1 → a j + δ i ≤ a i

theorem mem_stepSeq {δ : ℕ → ℕ} {m N : ℕ} {a : Fin m → ℕ} : a ∈ stepSeq δ m N ↔
    (∀ i, a i < N) ∧ ∀ i j : Fin m, (j : ℕ) = i + 1 → a j + δ i ≤ a i := by
  simp [stepSeq]

theorem le_of_step {δ : ℕ → ℕ} {m : ℕ} {a : Fin m → ℕ}
    (h : ∀ i j : Fin m, (j : ℕ) = i + 1 → a j + δ i ≤ a i) {i j : Fin m} (hij : i ≤ j) :
    a j ≤ a i := by
  obtain ⟨j, hj⟩ := j
  induction j with
  | zero => exact le_of_eq (congrArg a (Fin.ext (Nat.le_zero.1 hij).symm))
  | succ j ih =>
    rcases eq_or_lt_of_le hij with rfl | hlt
    · exact le_rfl
    · have h1 := ih (by omega) (Nat.lt_succ_iff.1 hlt)
      have h2 := h ⟨j, by omega⟩ ⟨j + 1, hj⟩ rfl
      exact (Nat.le_add_right _ _).trans (h2.trans h1)

/-- Splitting off the first entry. -/
theorem sum_stepSeq_succ (q : Rˣ) (δ : ℕ → ℕ) (m N : ℕ) :
    ∑ a ∈ stepSeq δ (m + 1) N, (q : R) ^ ∑ i, a i =
      ∑ a ∈ range N, (q : R) ^ a *
        ∑ b ∈ stepSeq (fun i => δ (i + 1)) m (a + 1 - δ 0), (q : R) ^ ∑ i, b i := by
  simp_rw [mul_sum]
  rw [sum_sigma']
  refine sum_nbij' (fun a => ⟨a 0, Fin.tail a⟩) (fun p => Fin.cons p.1 p.2) ?_ ?_ ?_ ?_ ?_
  · intro a ha
    obtain ⟨h1, h2⟩ := mem_stepSeq.1 ha
    refine mem_sigma.2 ⟨mem_range.2 (h1 0), mem_stepSeq.2 ⟨fun i => ?_, fun i j hij => ?_⟩⟩
    · have hm : 0 < m := i.pos
      have h3 := h2 0 (Fin.succ ⟨0, hm⟩) (by simp)
      have h4 := le_of_step h2 (i := Fin.succ ⟨0, hm⟩) (j := i.succ) (by simp [Fin.le_def])
      simp only [Fin.val_zero] at h3
      show a i.succ < a 0 + 1 - δ 0
      omega
    · simpa [Fin.tail] using h2 i.succ j.succ (by simp [hij])
  · rintro ⟨a, b⟩ hp
    obtain ⟨ha, hb⟩ := mem_sigma.1 hp
    obtain ⟨h1, h2⟩ := mem_stepSeq.1 hb
    simp only at ha h1 h2
    have ha := mem_range.1 ha
    refine mem_stepSeq.2 ⟨fun i => ?_, fun i j hij => ?_⟩
    · refine Fin.cases ?_ (fun i => ?_) i
      · simpa using ha
      · have := h1 i; simp only [Fin.cons_succ]; omega
    · obtain ⟨j, rfl⟩ : ∃ j', j = Fin.succ j' :=
        ⟨j.pred (by rintro rfl; simp at hij), by simp⟩
      revert hij
      refine Fin.cases (fun hij => ?_) (fun i hij => ?_) i
      · have := h1 j; simp only [Fin.cons_succ, Fin.cons_zero, Fin.val_zero]; omega
      · simpa using h2 i j (by simpa using hij)
  · intro a _; exact Fin.cons_self_tail a
  · rintro ⟨a, b⟩ _; simp
  · intro a _
    rw [Fin.sum_univ_succ, pow_add]; rfl

/-- The number of strict steps, with multiplicity. -/
def des (δ : ℕ → ℕ) (m : ℕ) : ℕ := ∑ i ∈ range (m - 1), δ i

/-- The sum of the places of the strict steps, counted from one. -/
def maj (δ : ℕ → ℕ) (m : ℕ) : ℕ := ∑ i ∈ range (m - 1), (i + 1) * δ i

theorem des_succ (δ : ℕ → ℕ) (m : ℕ) :
    des δ (m + 2) = δ 0 + des (fun i => δ (i + 1)) (m + 1) := by
  simp [des, sum_range_succ', add_comm]

theorem maj_succ (δ : ℕ → ℕ) (m : ℕ) :
    maj δ (m + 2) = des δ (m + 2) + maj (fun i => δ (i + 1)) (m + 1) := by
  simp only [maj, des, Nat.add_sub_cancel, show m + 2 - 1 = m + 1 from rfl,
    sum_range_succ', add_mul, one_mul, zero_mul, sum_add_distrib]
  ring

/-- **Sequences with prescribed strict steps.** With at most a unit step required at each place,
`[m]! Σ q^|a| = q^maj [N - des] [N - des + 1] ⋯ [N - des + m - 1]`. -/
theorem factorial_mul_sum_stepSeq (q : Rˣ) (m : ℕ) : ∀ (δ : ℕ → ℕ), (∀ i, δ i ≤ 1) → ∀ N : ℕ,
    qfact q m * ∑ a ∈ stepSeq δ m N, (q : R) ^ ∑ i, a i =
      (q : R) ^ maj δ m * qrise q ((N : ℤ) - des δ m) m := by
  induction m with
  | zero => intro δ _ N; simp [qfact, qrise, maj, stepSeq, filter_true_of_mem]
  | succ m ih =>
    intro δ hδ N
    rw [sum_stepSeq_succ]
    cases m with
    | zero =>
      have h1 : qz q 1 = 1 := by simpa using qz_succ q 0
      simp [qfact, qrise, maj, des, stepSeq, filter_true_of_mem, qz_natCast, h1]
    | succ m =>
      have key : ∀ a ∈ range N, qfact q (m + 2) * ((q : R) ^ a *
          ∑ b ∈ stepSeq (fun i => δ (i + 1)) (m + 1) (a + 1 - δ 0), (q : R) ^ ∑ i, b i) =
          (q : R) ^ maj δ (m + 2) *
            (qrise q (((a + 1 : ℕ) : ℤ) - des δ (m + 2)) (m + 2) -
              qrise q ((a : ℤ) - des δ (m + 2)) (m + 2)) := by
        intro a _
        have h1 := ih (fun i => δ (i + 1)) (fun i => hδ _) (a + 1 - δ 0)
        have hc : ((a + 1 - δ 0 : ℕ) : ℤ) - des (fun i => δ (i + 1)) (m + 1) =
            (a : ℤ) - des δ (m + 2) + 1 := by
          have := hδ 0
          rw [des_succ, Nat.cast_sub (by omega)]; push_cast; ring
        rw [hc] at h1
        have h2 := qrise_sub q ((a : ℤ) - des δ (m + 2)) (m + 1)
        have h3 : (q : R) ^ a = ((q ^ ((a : ℤ) - des δ (m + 2)) : Rˣ) : R) *
            (q : R) ^ des δ (m + 2) := by
          rw [← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_mul,
            ← zpow_natCast, ← zpow_natCast, ← zpow_add, sub_add_cancel]
        rw [show (((a + 1 : ℕ) : ℤ) - des δ (m + 2)) = (a : ℤ) - des δ (m + 2) + 1 by
          push_cast; ring, h2, h3, maj_succ, pow_add,
          show qfact q (m + 2) = qfact q (m + 1) * qz q ((m + 1 : ℕ) + 1) from prod_range_succ _ _]
        linear_combination ((q ^ ((a : ℤ) - des δ (m + 2)) : Rˣ) : R) *
          (q : R) ^ des δ (m + 2) * qz q ((m + 1 : ℕ) + 1) * h1
      rw [mul_sum, sum_congr rfl key, ← mul_sum,
        sum_range_sub (fun a : ℕ => qrise q ((a : ℤ) - des δ (m + 2)) (m + 2))]
      have hle : des δ (m + 2) < m + 2 := by
        have := sum_le_sum fun i (_ : i ∈ range (m + 1)) => hδ i
        simp only [sum_const, card_range, smul_eq_mul, mul_one] at this
        exact Nat.lt_succ_of_le this
      rw [Nat.cast_zero, zero_sub, qrise_eq_zero q hle, sub_zero]

/-! ### Linear extensions -/

variable {m : ℕ}

/-- The indicator of the descents of `π`: `1` at `i` when `π (i + 1) < π i`. -/
def descent (π : Equiv.Perm (Fin m)) (i : ℕ) : ℕ :=
  if ∃ h : i + 1 < m, π ⟨i + 1, h⟩ < π ⟨i, by omega⟩ then 1 else 0

/-- The `r`-partitions with values at most `n`: `σ y ≤ σ x` whenever `r x y`. -/
def partitions (r : Fin m → Fin m → Prop) [DecidableRel r] (n : ℕ) : Finset (Fin m → ℕ) :=
  (Fintype.piFinset fun _ => range (n + 1)).filter fun σ => ∀ x y, r x y → σ y ≤ σ x

/-- The linear extensions of `r`: permutations that list `x` before `y` whenever `r x y`. -/
def linearExtensions (r : Fin m → Fin m → Prop) [DecidableRel r] : Finset (Equiv.Perm (Fin m)) :=
  univ.filter fun π => ∀ i j, r (π i) (π j) → i ≤ j

theorem mem_partitions {r : Fin m → Fin m → Prop} [DecidableRel r] {n : ℕ} {σ : Fin m → ℕ} :
    σ ∈ partitions r n ↔ (∀ x, σ x ≤ n) ∧ ∀ x y, r x y → σ y ≤ σ x := by
  simp [partitions, Nat.lt_succ_iff]

theorem mem_linearExtensions {r : Fin m → Fin m → Prop} [DecidableRel r]
    {π : Equiv.Perm (Fin m)} : π ∈ linearExtensions r ↔ ∀ i j, r (π i) (π j) → i ≤ j := by
  simp [linearExtensions]

/-- The permutation that lists the values of `σ` largest first, with ties in the order of the
labels. -/
def sortDesc (σ : Fin m → ℕ) : Equiv.Perm (Fin m) := Tuple.sort (OrderDual.toDual ∘ σ)

theorem eq_sortDesc_iff {σ : Fin m → ℕ} {π : Equiv.Perm (Fin m)} : π = sortDesc σ ↔
    ∀ i j : Fin m, (j : ℕ) = i + 1 → σ (π j) + descent π i ≤ σ (π i) := by
  rw [sortDesc, Tuple.eq_sort_iff]
  constructor
  · rintro ⟨h1, h2⟩ i j hij
    have hlt : i < j := Fin.lt_def.2 (by omega)
    have h3 : σ (π j) ≤ σ (π i) := h1 hlt.le
    unfold descent
    split_ifs with hd
    · obtain ⟨h, hd⟩ := hd
      have ej : j = ⟨i + 1, h⟩ := Fin.ext hij
      refine Nat.succ_le_of_lt (lt_of_le_of_ne h3 fun e => ?_)
      exact absurd (h2 i j hlt (congrArg OrderDual.toDual e.symm)) (by rw [ej]; exact hd.not_gt)
    · exact h3
  · intro h
    refine ⟨fun i j hij => le_of_step (a := fun i => σ (π i)) h hij, fun i j hij he => ?_⟩
    replace he : σ (π i) = σ (π j) := he
    obtain ⟨j, hj⟩ := j
    induction j with
    | zero => exact absurd hij (Nat.not_lt_zero _)
    | succ j ih =>
      have h1 := h ⟨j, by omega⟩ ⟨j + 1, hj⟩ rfl
      have hle : i ≤ ⟨j, by omega⟩ := Nat.lt_succ_iff.1 hij
      have h2 := le_of_step (a := fun i => σ (π i)) h hle
      (try simp only at h2)
      have hd : descent π j = 0 := by simp only at h1; omega
      have hstep : π ⟨j, by omega⟩ < π ⟨j + 1, hj⟩ := by
        refine lt_of_le_of_ne (not_lt.1 fun hlt => ?_) fun e => by
          simpa using congrArg Fin.val (π.injective e)
        rw [descent, if_pos ⟨hj, hlt⟩] at hd; exact one_ne_zero hd
      rcases eq_or_lt_of_le hle with e | hlt
      · rw [e]; exact hstep
      · have h3 : σ (π i) = σ (π ⟨j, by omega⟩) :=
          le_antisymm (he.le.trans ((Nat.le_add_right _ _).trans h1)) h2
        exact lt_trans (ih (by omega) hlt h3) hstep

/-- **The partitions of `r`, by linear extension.** -/
theorem sum_partitions (r : Fin m → Fin m → Prop) [DecidableRel r] (hr : ∀ x y, r x y → x ≤ y)
    (q : Rˣ) (n : ℕ) :
    ∑ σ ∈ partitions r n, (q : R) ^ ∑ x, σ x =
      ∑ π ∈ linearExtensions r, ∑ a ∈ stepSeq (descent π) m (n + 1), (q : R) ^ ∑ i, a i := by
  rw [sum_sigma']
  refine sum_nbij' (fun σ => ⟨sortDesc σ, σ ∘ sortDesc σ⟩) (fun p => p.2 ∘ p.1.symm) ?_ ?_ ?_ ?_ ?_
  · intro σ hσ
    obtain ⟨h1, h2⟩ := mem_partitions.1 hσ
    have hs := eq_sortDesc_iff.1 (rfl : sortDesc σ = sortDesc σ)
    refine mem_sigma.2 ⟨mem_linearExtensions.2 fun i j hij => ?_,
      mem_stepSeq.2 ⟨fun i => Nat.lt_succ_of_le (h1 _), hs⟩⟩
    by_contra hlt
    have hlt := not_le.1 hlt
    have h3 := h2 _ _ hij
    have h4 := le_of_step (a := fun i => σ (sortDesc σ i)) hs hlt.le
    exact absurd ((Tuple.eq_sort_iff.1 (rfl : sortDesc σ = _)).2 j i hlt
      (congrArg OrderDual.toDual (le_antisymm h3 h4))) (hr _ _ hij).not_gt
  · rintro ⟨π, a⟩ hp
    obtain ⟨hπ, ha⟩ := mem_sigma.1 hp
    obtain ⟨h1, h2⟩ := mem_stepSeq.1 ha
    refine mem_partitions.2 ⟨fun x => Nat.lt_succ_iff.1 (h1 _), fun x y hxy => ?_⟩
    exact le_of_step h2 (mem_linearExtensions.1 hπ _ _ (by simpa using hxy))
  · intro σ _; ext x; simp
  · rintro ⟨π, a⟩ hp
    have ha := (mem_stepSeq.1 (mem_sigma.1 hp).2).2
    have hs : π = sortDesc (a ∘ π.symm) := eq_sortDesc_iff.2 (by simpa using ha)
    simp only [← hs, Sigma.mk.injEq, heq_eq_eq, true_and]
    ext i; simp
  · intro σ _
    exact congrArg _ (Equiv.sum_comp (sortDesc σ) σ).symm

/-- **The generating function of the partitions of `r`** (Stanley; Kim and Song, Lemma 2.1):
`[m]! Σ_σ q^|σ| = Σ_π q^(maj π) ∏ᵢ [i - des π + n]`, with `i` from `1` to `m`. -/
theorem factorial_mul_sum_partitions (r : Fin m → Fin m → Prop) [DecidableRel r]
    (hr : ∀ x y, r x y → x ≤ y) (q : Rˣ) (n : ℕ) :
    qfact q m * ∑ σ ∈ partitions r n, (q : R) ^ ∑ x, σ x =
      ∑ π ∈ linearExtensions r, (q : R) ^ maj (descent π) m *
        ∏ i ∈ range m, qz q ((i + 1 : ℤ) - des (descent π) m + n) := by
  rw [sum_partitions r hr, mul_sum]
  refine sum_congr rfl fun π _ => ?_
  rw [factorial_mul_sum_stepSeq q m (descent π) (fun i => by unfold descent; split_ifs <;> simp)]
  refine congrArg _ (prod_congr rfl fun i _ => congrArg _ ?_)
  push_cast; ring

end MathlibExt.PPartitionLinearExtension
