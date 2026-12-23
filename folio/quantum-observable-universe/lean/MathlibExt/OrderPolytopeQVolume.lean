/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.PPartitionReciprocity
import MathlibExt.QPolynomialSeries

/-!
# The `q`-Ehrhart series of an order polytope

Let `r` be a relation on `m` elements, and `W(n) = Σ q^|σ|` over the increasing colourings `σ` with
values in `{0, …, n}`. The series `Σ W(n) tⁿ` is the `q`-Ehrhart series of the order polytope. The
results are Propositions 4.5 to 4.11 of Chapoton, arXiv 1301.1844.

* `value_at_infinity` (4.5): `L(1 / (1 - q))` is the value of `(1 - t) Σ W(n) tⁿ` at `t = 1`.
* `binomial_series` (4.7): `[d]! / ∏_{j ≤ d} (1 - qʲ t) = Σ [n + 1] ⋯ [n + d] tⁿ`, over every
  commutative ring; `binomial_series_ratFunc` is the form with the `q`-binomial coefficient.
* `weight_opposite`: the colourings of the opposite poset, with `1 / q` for `q`.
* `volume` (4.9): the `q`-volume is `q^(m (m + 1) / 2)` times the value at `t = 1` of the numerator
  of the opposite poset, with `1 / q` for `q`.
* `series_addMin`, `series_addMax` (4.10, 4.11): one new minimal or maximal element.
-/

set_option autoImplicit false

namespace MathlibExt.OrderPolytopeQVolume

open Finset Polynomial PPartitionLinearExtension OrderPolytopeQEhrhart QPolynomialSeries
  ChapotonNewtonConjecture QEhrhartPolynomial PPartitionReciprocity

variable {R : Type*} [CommRing R] {m : ℕ}

/-- The series `Σ W(n) tⁿ`. -/
noncomputable def series (r : Fin m → Fin m → Prop) (q : Rˣ) : PowerSeries R :=
  PowerSeries.mk (weight r q)

/-! ### Two elements that are comparable with every other -/

/-- The relation with one new element `0` below all others. -/
def addMin (r : Fin m → Fin m → Prop) (i j : Fin (m + 1)) : Prop :=
  i = 0 ∨ ∃ a b, i = Fin.succ a ∧ j = Fin.succ b ∧ r a b

/-- The relation with one new element `0` above all others. -/
def addMax (r : Fin m → Fin m → Prop) (i j : Fin (m + 1)) : Prop :=
  j = 0 ∨ ∃ a b, i = Fin.succ a ∧ j = Fin.succ b ∧ r a b

theorem mem_partitions_addMin {r : Fin m → Fin m → Prop} [DecidableRel r]
    [DecidableRel (addMin r)] {n : ℕ} {σ : Fin (m + 1) → ℕ} :
    σ ∈ partitions (fun i j => addMin r j i) n ↔
      σ 0 ≤ n ∧ (∀ a, σ 0 ≤ σ (Fin.succ a) ∧ σ (Fin.succ a) ≤ n) ∧
        ∀ a b, r a b → σ (Fin.succ a) ≤ σ (Fin.succ b) := by
  rw [mem_partitions]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨h1 0, fun a => ⟨h2 _ _ (Or.inl rfl), h1 _⟩, fun a b h =>
      h2 _ _ (Or.inr ⟨a, b, rfl, rfl, h⟩)⟩
  · rintro ⟨h1, h2, h3⟩
    refine ⟨Fin.cases h1 fun a => (h2 a).2, ?_⟩
    rintro x y (rfl | ⟨a, b, rfl, rfl, h⟩)
    · exact Fin.cases le_rfl (fun a => (h2 a).1) x
    · exact h3 a b h

theorem mem_partitions_addMax {r : Fin m → Fin m → Prop} [DecidableRel r]
    [DecidableRel (addMax r)] {n : ℕ} {σ : Fin (m + 1) → ℕ} :
    σ ∈ partitions (fun i j => addMax r j i) n ↔
      σ 0 ≤ n ∧ (∀ a, σ (Fin.succ a) ≤ σ 0) ∧
        ∀ a b, r a b → σ (Fin.succ a) ≤ σ (Fin.succ b) := by
  rw [mem_partitions]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨h1 0, fun a => h2 _ _ (Or.inl rfl), fun a b h => h2 _ _ (Or.inr ⟨a, b, rfl, rfl, h⟩)⟩
  · rintro ⟨h1, h2, h3⟩
    refine ⟨Fin.cases h1 fun a => (h2 a).trans h1, ?_⟩
    rintro x y (rfl | ⟨a, b, rfl, rfl, h⟩)
    · exact Fin.cases le_rfl h2 y
    · exact h3 a b h

/-- The colour `k` of the new minimal element is subtracted from all others. -/
theorem weight_addMin (r : Fin m → Fin m → Prop) [DecidableRel r] [DecidableRel (addMin r)]
    (q : Rˣ) (n : ℕ) : weight (addMin r) q n =
      ∑ k ∈ range (n + 1), ((q : R) ^ (m + 1)) ^ k * weight r q (n - k) := by
  simp_rw [weight_eq, mul_sum]
  rw [sum_sigma']
  refine sum_nbij' (fun σ => ⟨σ 0, fun a => σ (Fin.succ a) - σ 0⟩)
    (fun p => Fin.cons p.1 fun a => p.2 a + p.1) ?_ ?_ ?_ ?_ ?_
  · intro σ hσ
    obtain ⟨h1, h2, h3⟩ := mem_partitions_addMin.1 hσ
    refine mem_sigma.2 ⟨mem_range.2 (Nat.lt_succ_of_le h1), mem_partitions.2 ⟨fun a => ?_,
      fun a b h => ?_⟩⟩
    · exact Nat.sub_le_sub_right (h2 a).2 _
    · exact Nat.sub_le_sub_right (h3 b a h) _
  · rintro ⟨k, τ⟩ hp
    obtain ⟨hk, hτ⟩ := mem_sigma.1 hp
    obtain ⟨h1, h2⟩ := mem_partitions.1 hτ
    have hk := Nat.lt_succ_iff.1 (mem_range.1 hk)
    refine mem_partitions_addMin.2 ⟨by simpa using hk, fun a => ⟨by simp, ?_⟩, fun a b h => ?_⟩
    · have := h1 a; simp only at this hk; simp only [Fin.cons_succ]; omega
    · simpa using h2 b a h
  · intro σ hσ
    have h2 := (mem_partitions_addMin.1 hσ).2.1
    ext i
    refine Fin.cases rfl (fun a => ?_) i
    simp only [Fin.cons_succ]; exact Nat.sub_add_cancel (h2 a).1
  · rintro ⟨k, τ⟩ _; simp
  · intro σ hσ
    have h2 := (mem_partitions_addMin.1 hσ).2.1
    have h3 : ∑ a, σ (Fin.succ a) = ∑ a, (σ (Fin.succ a) - σ 0) + m * σ 0 := by
      rw [← sum_congr rfl fun a _ => Nat.sub_add_cancel (h2 a).1, sum_add_distrib]; simp
    rw [← pow_mul, ← pow_add, Fin.sum_univ_succ, h3]; congr 1; ring

/-- The colour of the new maximal element is the bound for all others. -/
theorem weight_addMax (r : Fin m → Fin m → Prop) [DecidableRel r] [DecidableRel (addMax r)]
    (q : Rˣ) (n : ℕ) : weight (addMax r) q n =
      ∑ k ∈ range (n + 1), (q : R) ^ k * weight r q k := by
  simp_rw [weight_eq, mul_sum]
  rw [sum_sigma']
  refine sum_nbij' (fun σ => ⟨σ 0, fun a => σ (Fin.succ a)⟩) (fun p => Fin.cons p.1 p.2)
    ?_ ?_ ?_ ?_ ?_
  · intro σ hσ
    obtain ⟨h1, h2, h3⟩ := mem_partitions_addMax.1 hσ
    exact mem_sigma.2 ⟨mem_range.2 (Nat.lt_succ_of_le h1), mem_partitions.2 ⟨h2,
      fun a b h => h3 b a h⟩⟩
  · rintro ⟨k, τ⟩ hp
    obtain ⟨hk, hτ⟩ := mem_sigma.1 hp
    obtain ⟨h1, h2⟩ := mem_partitions.1 hτ
    exact mem_partitions_addMax.2 ⟨by simpa using Nat.lt_succ_iff.1 (mem_range.1 hk),
      fun a => by simpa using h1 a, fun a b h => by simpa using h2 b a h⟩
  · intro σ _; exact Fin.cons_self_tail σ
  · rintro ⟨k, τ⟩ _; simp
  · intro σ _
    rw [← pow_add, Fin.sum_univ_succ]

/-- **Chapoton, Proposition 4.10**: `ehr_{P⁻} (1 - q^(1 + m) t) = ehr_P`. -/
theorem series_addMin (r : Fin m → Fin m → Prop) [DecidableRel r] [DecidableRel (addMin r)]
    (q : Rˣ) : series (addMin r) q *
      (1 - PowerSeries.C ((q : R) ^ (m + 1)) * PowerSeries.X) = series r q := by
  ext n
  rw [mul_sub, mul_one, mul_left_comm, map_sub, PowerSeries.coeff_C_mul]
  cases n with
  | zero => simp [series, weight_addMin]
  | succ n =>
    rw [PowerSeries.coeff_succ_mul_X]
    simp only [series, PowerSeries.coeff_mk]
    rw [weight_addMin, weight_addMin, sum_range_succ', mul_sum]
    simp only [Nat.add_sub_add_right, pow_succ, pow_zero, one_mul, Nat.sub_zero]
    rw [add_sub_right_comm, ← sum_sub_distrib, sum_eq_zero fun k _ => by ring, zero_add]

/-- **Chapoton, Proposition 4.11**: `ehr_{P⁺}(t) (1 - t) = ehr_P(q t)`. -/
theorem series_addMax (r : Fin m → Fin m → Prop) [DecidableRel r] [DecidableRel (addMax r)]
    (q : Rˣ) : series (addMax r) q * (1 - PowerSeries.X) =
      PowerSeries.rescale (q : R) (series r q) := by
  ext n
  rw [mul_sub, mul_one, map_sub, PowerSeries.coeff_rescale]
  cases n with
  | zero => simp [series, weight_addMax]
  | succ n =>
    rw [PowerSeries.coeff_succ_mul_X]
    simp only [series, PowerSeries.coeff_mk]
    rw [weight_addMax, weight_addMax, sum_range_succ]; ring

/-! ### The `q`-binomial series -/

/-- **Chapoton, Lemma 4.7, over every commutative ring**:
`(Σ [n + 1] ⋯ [n + d] tⁿ) ∏_{j ≤ d} (1 - qʲ t) = [d]!`. -/
theorem binomial_series (q : Rˣ) (d : ℕ) :
    (PowerSeries.mk fun n : ℕ => qrise q (n + 1) d) * (den q (range (d + 1)) : PowerSeries R) =
      PowerSeries.C (qfact q d) := by
  induction d with
  | zero =>
    ext n
    simp only [den, zero_add, range_one, prod_singleton, pow_zero, C_1, one_mul]
    rw [Polynomial.coe_sub, Polynomial.coe_one, Polynomial.coe_X, mul_sub, mul_one, map_sub]
    cases n with
    | zero => simp [qrise, qfact]
    | succ n => rw [PowerSeries.coeff_succ_mul_X]; simp [qrise, qfact]
  | succ d ih =>
    have h1 : (PowerSeries.mk fun n : ℕ => qrise q (n + 1) (d + 1)) *
        ((1 - C ((q : R) ^ (d + 1)) * X : R[X]) : PowerSeries R) =
        PowerSeries.C (qz q (d + 1)) * PowerSeries.mk fun n : ℕ => qrise q (n + 1) d := by
      ext n
      rw [Polynomial.coe_sub, Polynomial.coe_one, Polynomial.coe_mul, Polynomial.coe_C,
        Polynomial.coe_X, mul_sub, mul_one, mul_left_comm, map_sub, PowerSeries.coeff_C_mul,
        PowerSeries.coeff_C_mul]
      have h2 : ∀ n : ℤ, qrise q (n + 1) (d + 1) = qrise q (n + 1) d * qz q (n + 1 + d) :=
        fun n => prod_range_succ _ _
      have h3 : ∀ n : ℤ, qrise q n (d + 1) = qrise q (n + 1) d * qz q n := fun n => by
        rw [qrise, prod_range_succ']
        refine congrArg₂ _ (prod_congr rfl fun i _ => ?_) (by simp)
        congr 1; push_cast; ring
      cases n with
      | zero =>
        have h4 := h2 0
        rw [zero_add, show (1 : ℤ) + d = d + 1 by ring] at h4
        simp [h4, mul_comm]
      | succ n =>
        rw [PowerSeries.coeff_succ_mul_X, PowerSeries.coeff_mk, PowerSeries.coeff_mk,
          PowerSeries.coeff_mk, h2]
        have h5 := h3 ((n : ℤ) + 1)
        have h6 := qz_add q (d + 1) (n + 1)
        have h7 : ((q ^ ((d : ℤ) + 1) : Rˣ) : R) = (q : R) ^ (d + 1) := by
          rw [← Units.val_pow_eq_pow_val, ← zpow_natCast]; push_cast; rfl
        push_cast
        rw [h5, show (n : ℤ) + 1 + 1 + d = d + 1 + (n + 1) by ring, h6, h7]; ring
    rw [show den q (range (d + 1 + 1)) = (1 - C ((q : R) ^ (d + 1)) * X) * den q (range (d + 1)) by
      rw [den, den, prod_range_succ, mul_comm], Polynomial.coe_mul, ← mul_assoc, h1, mul_assoc, ih,
      ← map_mul, show qfact q (d + 1) = qfact q d * qz q (d + 1) from prod_range_succ _ _, mul_comm]

/-- `[n]! ([n + 1] ⋯ [n + d]) = [n + d]!`, so `[n + 1] ⋯ [n + d] / [d]!` is the `q`-binomial
coefficient. -/
theorem qfact_mul_qrise (q : Rˣ) (n d : ℕ) :
    qfact q n * qrise q (n + 1) d = qfact q (n + d) := by
  rw [qfact, qfact, prod_range_add, qrise]
  refine congrArg _ (prod_congr rfl fun i _ => ?_)
  congr 1; push_cast; ring

/-- The polynomial `∏_{1 ≤ j ≤ d} ([j] + qʲ x)` has the value `[n + 1] ⋯ [n + d]` at `[n]`. -/
theorem eval_binomial (q : Rˣ) (d : ℕ) (n : ℤ) :
    (∏ j ∈ range d, (C (qz q (j + 1)) + C ((q : R) ^ (j + 1)) * X)).eval (qz q n) =
      qrise q (n + 1) d := by
  rw [eval_prod, qrise]
  refine prod_congr rfl fun j _ => ?_
  rw [eval_add, eval_mul, eval_C, eval_C, eval_X, show n + 1 + j = j + 1 + n by ring,
    qz_add q (j + 1),
    ← Units.val_pow_eq_pow_val, ← zpow_natCast]
  push_cast; rfl

/-- **Chapoton, Lemma 4.7**, over `ℚ(q)`: the series of the `q`-binomial coefficients
`[n + d]! / ([n]! [d]!)` is `1 / ∏_{j ≤ d} (1 - qʲ t)`, and these are the values at `[n]` of
`∏_{1 ≤ j ≤ d} ([j] + qʲ x) / [j]`. -/
theorem binomial_series_ratFunc (d : ℕ) :
    ((PowerSeries.mk fun n : ℕ => qfact ratQ (n + d) * (qfact ratQ n * qfact ratQ d)⁻¹) *
        (den ratQ (range (d + 1)) : PowerSeries (RatFunc ℚ)) = 1) ∧
      ∀ n : ℕ, (C (qfact ratQ d)⁻¹ * ∏ j ∈ range d,
        (C (qz ratQ (j + 1)) + C ((ratQ : RatFunc ℚ) ^ (j + 1)) * X)).eval (qz ratQ n) =
          qfact ratQ (n + d) * (qfact ratQ n * qfact ratQ d)⁻¹ := by
  have h0 := qfact_ratQ_ne_zero
  have h1 : ∀ n : ℕ, qfact ratQ (n + d) * (qfact ratQ n * qfact ratQ d)⁻¹ =
      (qfact ratQ d)⁻¹ * qrise ratQ (n + 1) d := fun n => by
    rw [← qfact_mul_qrise, mul_inv]
    linear_combination (qrise ratQ (n + 1) d * (qfact ratQ d)⁻¹) * mul_inv_cancel₀ (h0 n)
  constructor
  · have h2 : (PowerSeries.mk fun n : ℕ => qfact ratQ (n + d) * (qfact ratQ n * qfact ratQ d)⁻¹) =
        PowerSeries.C (qfact ratQ d)⁻¹ * PowerSeries.mk fun n : ℕ => qrise ratQ (n + 1) d := by
      ext n; rw [PowerSeries.coeff_C_mul, PowerSeries.coeff_mk, PowerSeries.coeff_mk, h1]
    rw [h2, mul_assoc, binomial_series, ← map_mul, inv_mul_cancel₀ (h0 d), map_one]
  · intro n
    rw [eval_mul, eval_C, eval_binomial, h1]

/-! ### The value at infinity -/

theorem den_succ (q : Rˣ) (d : ℕ) : den q (range (d + 1)) =
    (∏ i ∈ range d, (1 - C ((q : R) ^ (i + 1)) * X)) * (1 - X) := by
  rw [den, prod_range_succ', pow_zero, C_1, one_mul]

theorem prod_one_sub_ne_zero (d : ℕ) :
    ∏ i ∈ range d, (1 - (ratQ : RatFunc ℚ) ^ (i + 1)) ≠ 0 :=
  prod_ne_zero_iff.2 fun i _ h => ratQ_zpow_ne_one ((i + 1 : ℕ) : ℤ) (by omega) (Units.ext (by
    rw [zpow_natCast, Units.val_pow_eq_pow_val]; exact (sub_eq_zero.1 h).symm))

/-- **Chapoton, Proposition 4.5.** Let `L` have the values `W(n)` at `[n]`. If `D (1 - t) Σ W(n) tⁿ`
is a polynomial `N`, then `L(1 / (1 - q)) D(1) = N(1)`. So `L(1 / (1 - q))` is the value of
`(1 - t) Σ W(n) tⁿ` at `t = 1`. By `exists_denominator` there is such a `D` with `D(1) ≠ 0`. -/
theorem value_at_infinity {L : (RatFunc ℚ)[X]} {W : ℕ → RatFunc ℚ}
    (hL : ∀ n : ℕ, L.eval (qz ratQ n) = W n) {N D : (RatFunc ℚ)[X]}
    (h : PowerSeries.mk W * (1 - PowerSeries.X) * (D : PowerSeries (RatFunc ℚ)) =
      (N : PowerSeries (RatFunc ℚ))) :
    L.eval (1 - (ratQ : RatFunc ℚ))⁻¹ * D.eval 1 = N.eval 1 := by
  obtain ⟨c, hc⟩ := exists_expansion (le_refl L.natDegree)
  set d := L.natDegree
  have hW : (PowerSeries.mk fun n : ℕ => expSum ratQ (range (d + 1)) c n) = PowerSeries.mk W := by
    ext n; rw [PowerSeries.coeff_mk, PowerSeries.coeff_mk, ← eval_expPoly, ← hc, hL]
  have hq : 1 - (ratQ : RatFunc ℚ) ≠ 0 := fun h => ratQ_zpow_ne_one 1 one_ne_zero
    (by rw [zpow_one]; exact Units.ext (sub_eq_zero.1 h).symm)
  have h1 := series_mul_den ratQ (range (d + 1)) c
  rw [hW] at h1
  have hX : ((1 - X : (RatFunc ℚ)[X]) : PowerSeries (RatFunc ℚ)) = 1 - PowerSeries.X := by
    rw [Polynomial.coe_sub, Polynomial.coe_one, Polynomial.coe_X]
  have h2 : num ratQ (range (d + 1)) c * D =
      N * ∏ i ∈ range d, (1 - C ((ratQ : RatFunc ℚ) ^ (i + 1)) * X) := by
    have h3 : (1 - X : (RatFunc ℚ)[X]) ≠ 0 := fun h => by
      simpa using congrArg (Polynomial.eval 0) h
    refine mul_right_cancel₀ h3 (Polynomial.coe_injective _ ?_)
    rw [mul_assoc N, ← den_succ]
    simp only [Polynomial.coe_mul]
    rw [← h1, ← h, hX]; ring
  have h4 := congrArg (Polynomial.eval 1) h2
  rw [eval_mul, eval_mul, eval_one_numerator ratQ d c (inv_mul_cancel₀ hq), ← hc, eval_prod] at h4
  simp only [eval_sub, eval_one, eval_mul, eval_C, eval_X, mul_one] at h4
  refine mul_right_cancel₀ (prod_one_sub_ne_zero d) ?_
  linear_combination h4

/-- There is a denominator that is not zero at `t = 1`. -/
theorem exists_denominator {L : (RatFunc ℚ)[X]} {W : ℕ → RatFunc ℚ}
    (hL : ∀ n : ℕ, L.eval (qz ratQ n) = W n) : ∃ N D : (RatFunc ℚ)[X], D.eval 1 ≠ 0 ∧
      PowerSeries.mk W * (1 - PowerSeries.X) * (D : PowerSeries (RatFunc ℚ)) =
        (N : PowerSeries (RatFunc ℚ)) := by
  obtain ⟨c, hc⟩ := exists_expansion (le_refl L.natDegree)
  refine ⟨num ratQ (range (L.natDegree + 1)) c,
    ∏ i ∈ range L.natDegree, (1 - C ((ratQ : RatFunc ℚ) ^ (i + 1)) * X), ?_, ?_⟩
  · rw [eval_prod]
    simpa using prod_one_sub_ne_zero L.natDegree
  · have hW : (PowerSeries.mk fun n : ℕ => expSum ratQ (range (L.natDegree + 1)) c n) =
        PowerSeries.mk W := by
      ext n; rw [PowerSeries.coeff_mk, PowerSeries.coeff_mk, ← eval_expPoly, ← hc, hL]
    rw [← series_mul_den, hW, den_succ, Polynomial.coe_mul, Polynomial.coe_sub, Polynomial.coe_one,
      Polynomial.coe_X]
    ring

/-! ### The opposite poset and the `q`-volume -/

/-- The colourings of the opposite poset are `n - σ`. -/
theorem weight_opposite (r : Fin m → Fin m → Prop) [DecidableRel r] (q : Rˣ) (n : ℕ) :
    weight (fun i j => r j i) q⁻¹ n = ((q⁻¹ : Rˣ) : R) ^ (m * n) * weight r q n := by
  rw [weight_eq, weight_eq, mul_sum]
  refine sum_nbij' (fun σ x => n - σ x) (fun σ x => n - σ x) ?_ ?_ ?_ ?_ ?_
  · intro σ hσ
    obtain ⟨h1, h2⟩ := mem_partitions.1 hσ
    exact mem_partitions.2 ⟨fun x => Nat.sub_le _ _, fun x y h => Nat.sub_le_sub_left (h2 y x h) _⟩
  · intro σ hσ
    obtain ⟨h1, h2⟩ := mem_partitions.1 hσ
    exact mem_partitions.2 ⟨fun x => Nat.sub_le _ _, fun x y h => Nat.sub_le_sub_left (h2 y x h) _⟩
  · intro σ hσ; ext x; exact Nat.sub_sub_self ((mem_partitions.1 hσ).1 x)
  · intro σ hσ; ext x; exact Nat.sub_sub_self ((mem_partitions.1 hσ).1 x)
  · intro σ hσ
    have h1 : ∑ x, σ x + ∑ x, (n - σ x) = m * n := by
      rw [← sum_add_distrib, sum_congr rfl fun x _ =>
        Nat.add_sub_cancel' ((mem_partitions.1 hσ).1 x)]
      simp
    rw [← h1, pow_add, mul_assoc, ← mul_pow, Units.inv_mul, one_pow, mul_one]

theorem coe_comp (a : R) (P : R[X]) : ((P.comp (C a * X) : R[X]) : PowerSeries R) =
    PowerSeries.rescale a (P : PowerSeries R) := by
  ext n
  rw [Polynomial.coeff_coe, comp_C_mul_X_coeff, PowerSeries.coeff_rescale, Polynomial.coeff_coe,
    mul_comm]

theorem den_inv (q : Rˣ) (d : ℕ) : den q⁻¹ (range (d + 1)) =
    (den q (range (d + 1))).comp (C (((q⁻¹ : Rˣ) : R) ^ d) * X) := by
  rw [den, den, Polynomial.prod_comp, ← prod_range_reflect]
  refine prod_congr rfl fun j hj => ?_
  have hj := Nat.lt_succ_iff.1 (mem_range.1 hj)
  have h1 : ((q⁻¹ : Rˣ) : R) ^ (d + 1 - 1 - j) = (q : R) ^ j * ((q⁻¹ : Rˣ) : R) ^ d := by
    rw [Nat.add_sub_cancel]
    nth_rewrite 2 [← Nat.sub_add_cancel hj]
    rw [pow_add, mul_left_comm, ← mul_pow, Units.mul_inv, one_pow, mul_one]
  simp only [sub_comp, one_comp, mul_comp, C_comp, X_comp]
  rw [h1, C_mul, mul_assoc]

/-- **Chapoton, Proposition 4.9.** Let `E` be the `q`-Ehrhart polynomial of the order polytope of a
partial order on `m` elements. The `q`-Ehrhart series of the opposite poset, with `1 / q` for `q`,
is `N / ∏_{j ≤ m} (1 - q⁻ʲ t)`, and the `q`-volume, `[m]!` times the leading coefficient of `E`, is
`q^(m (m + 1) / 2) N(1)`. -/
theorem volume {r : Fin m → Fin m → Prop} [DecidableRel r]
    (htrans : ∀ x y z, r x y → r y z → r x z) (hanti : ∀ x y, r x y → r y x → x = y)
    (hrefl : ∀ x, r x x) {E : (RatFunc ℚ)[X]} (hE : IsQEhrhart r E) :
    ∃ N : (RatFunc ℚ)[X], series (fun i j => r j i) ratQ⁻¹ *
        (den ratQ⁻¹ (range (m + 1)) : PowerSeries (RatFunc ℚ)) = (N : PowerSeries (RatFunc ℚ)) ∧
      qfact ratQ m * E.leadingCoeff = (ratQ : RatFunc ℚ) ^ (m + 1).choose 2 * N.eval 1 := by
  obtain ⟨E', -, hdeg, huniq⟩ := exists_unique_degree htrans hanti hrefl
  have hdeg : E.natDegree = m := by rw [huniq E hE, hdeg]
  obtain ⟨c, hc⟩ := exists_expansion hdeg.le
  have hW : (PowerSeries.mk fun n : ℕ => expSum ratQ (range (m + 1)) c n) = series r ratQ := by
    ext n; rw [PowerSeries.coeff_mk, series, PowerSeries.coeff_mk, ← eval_expPoly, ← hc, hE n]
  have hop : series (fun i j => r j i) ratQ⁻¹ =
      PowerSeries.rescale (((ratQ⁻¹ : (RatFunc ℚ)ˣ) : RatFunc ℚ) ^ m) (series r ratQ) := by
    ext n
    rw [PowerSeries.coeff_rescale, series, series, PowerSeries.coeff_mk, PowerSeries.coeff_mk,
      weight_opposite, pow_mul]
  refine ⟨(num ratQ (range (m + 1)) c).comp (C (((ratQ⁻¹ : (RatFunc ℚ)ˣ) : RatFunc ℚ) ^ m) * X),
    ?_, ?_⟩
  · rw [hop, den_inv, coe_comp, coe_comp, ← map_mul, ← hW, series_mul_den]
  · have h1 := leading_coeff ratQ m c
    rw [← hc] at h1
    rw [leadingCoeff, hdeg, h1, eval_comp, eval_mul, eval_C, eval_X, mul_one, zpow_neg, ← inv_zpow,
      zpow_natCast, Units.val_pow_eq_pow_val]

end MathlibExt.OrderPolytopeQVolume
