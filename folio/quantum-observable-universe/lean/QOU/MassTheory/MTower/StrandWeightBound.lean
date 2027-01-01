import QOU.MassTheory.MTower.StrandGeneralCost
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset

/-!
# How fast the dimensions of the colours grow

**Human statement.** Let `q > 1` in an ordered commutative ring, with `q̄ = q⁻¹`. Let `c_m` be the
number of positive roots that contain the bound state `m`.

* `weylDim_le`: `dim V_l · (1 − q̄²)^r ≤ Π_m (q^{c_m})^{l_m}`, with `r` the number of positive roots.
* `lt_weylDim_single`: the bound state `m` has dimension larger than `q^{c_m}`.

So each weight is below a constant times a product of geometric sequences with ratios below one.
No division and no limit is used here. The sum over all colours is taken in
`QOU/Transcendental/MassTheory/MTower/StrandGeneralCostReal/`.

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset QStep

/-- The number of positive roots that contain the bound state `m`. -/
def rootsThrough (k : ℕ) (m : Fin (k - 1)) : ℕ :=
  #{p ∈ rootIntervals k | m ∈ Icc p.1 p.2}

theorem rootInterval_card_pos {k : ℕ} {p : Fin (k - 1) × Fin (k - 1)} (hp : p ∈ rootIntervals k) :
    0 < #(Icc p.1 p.2) :=
  card_pos.2 (nonempty_Icc.2 (mem_filter.1 hp).2)

theorem sum_colour_add_one {k : ℕ} (l : StrandColour k) (p : Fin (k - 1) × Fin (k - 1)) :
    ∑ m ∈ Icc p.1 p.2, (l m + 1) = ∑ m ∈ Icc p.1 p.2, l m + #(Icc p.1 p.2) := by
  rw [sum_add_distrib, sum_const, smul_eq_mul, mul_one]

theorem sum_zero_add_one {k : ℕ} (p : Fin (k - 1) × Fin (k - 1)) :
    ∑ m ∈ Icc p.1 p.2, ((0 : StrandColour k) m + 1) = #(Icc p.1 p.2) := by simp

theorem prod_root_pow {R : Type*} [CommRing R] (q : R) (k : ℕ) (l : StrandColour k) :
    ∏ p ∈ rootIntervals k, q ^ (∑ m ∈ Icc p.1 p.2, l m) = ∏ m, (q ^ rootsThrough k m) ^ l m := by
  rw [prod_pow_eq_pow_sum]
  simp_rw [← pow_mul]
  rw [prod_pow_eq_pow_sum]
  congr 1
  simp_rw [rootsThrough, card_eq_sum_ones, sum_mul, one_mul, sum_filter]
  rw [sum_comm]
  refine sum_congr rfl fun p _ => ?_
  rw [← sum_filter]
  exact sum_congr (by ext; simp) fun _ _ => rfl

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q qi : R}

theorem qi_pos (hqq : q * qi = 1) (hq : 1 < q) : 0 < qi := by
  by_contra h; push_neg at h; nlinarith

theorem qi_lt_one (hqq : q * qi = 1) (hq : 1 < q) : qi < 1 := by
  nlinarith [qi_pos hqq hq]

theorem qIntSym_pos (hqq : q * qi = 1) (hq : 1 < q) {n : ℕ} (hn : 0 < n) : 0 < qIntSym q qi n := by
  have hq0 : 0 < q := by linarith
  have hi0 := qi_pos hqq hq
  exact sum_pos (fun i _ => by positivity) ⟨0, mem_range.2 hn⟩

/-- `[n + h] (1 − q̄²) ≤ qⁿ [h]` for `h ≥ 1`. -/
theorem qIntSym_add_le (hqq : q * qi = 1) (hq : 1 < q) (n : ℕ) {h : ℕ} (hh : 0 < h) :
    qIntSym q qi (n + h) * (1 - qi ^ 2) ≤ q ^ n * qIntSym q qi h := by
  have hq0 : 0 < q := by linarith
  have hi := qi_lt_one hqq hq
  have hi0 := qi_pos hqq hq
  have hm : 0 ≤ 1 - qi ^ 2 := by nlinarith
  refine le_of_mul_le_mul_left ?_ (show 0 < q - qi by linarith)
  have e1 : (q - qi) * (qIntSym q qi (n + h) * (1 - qi ^ 2)) =
      (q ^ (n + h) - qi ^ (n + h)) * (1 - qi ^ 2) := by rw [← sub_mul_qIntSym]; ring
  have e2 : (q - qi) * (q ^ n * qIntSym q qi h) = q ^ n * (q ^ h - qi ^ h) := by
    rw [← sub_mul_qIntSym]; ring
  rw [e1, e2]
  obtain ⟨m, rfl⟩ : ∃ m, h = m + 1 := ⟨h - 1, by omega⟩
  have hc : qi ^ (m + 1) ≤ q ^ (m + 1) * qi ^ 2 := by
    have : q ^ (m + 1) * qi ^ 2 = q ^ m * qi := by
      rw [pow_succ]; linear_combination q ^ m * qi * hqq
    rw [this, pow_succ]
    exact mul_le_mul_of_nonneg_right
      ((pow_le_one₀ hi0.le hi.le).trans (one_le_pow₀ hq.le)) hi0.le
  have hn : 0 ≤ qi ^ (n + (m + 1)) * (1 - qi ^ 2) := mul_nonneg (pow_nonneg hi0.le _) hm
  have hp := mul_le_mul_of_nonneg_left hc (pow_nonneg hq0.le n)
  rw [pow_add q]
  linarith

/-- `q [h] < [h + 1]`. -/
theorem q_mul_qIntSym_lt (hqq : q * qi = 1) (hq : 1 < q) (h : ℕ) :
    q * qIntSym q qi h < qIntSym q qi (h + 1) := by
  rw [qIntSym_step]
  linarith [pow_pos (qi_pos hqq hq) h]

theorem weylNum_pos (hqq : q * qi = 1) (hq : 1 < q) (k : ℕ) (l : StrandColour k) :
    0 < weylNum q qi k l :=
  prod_pos fun p hp => qIntSym_pos hqq hq <| by
    rw [sum_colour_add_one]; exact Nat.add_pos_right _ (rootInterval_card_pos hp)

theorem inverse_pos {x : R} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x :=
  pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel _ hu]; exact one_pos) hx.le

theorem weylDim_pos (hqq : q * qi = 1) (hq : 1 < q) {k : ℕ} (hu : IsUnit (weylNum q qi k 0))
    (l : StrandColour k) : 0 < weylDim q qi k l :=
  mul_pos (weylNum_pos hqq hq k l) (inverse_pos (weylNum_pos hqq hq k 0) hu)

theorem strandWeight_pos (hqq : q * qi = 1) (hq : 1 < q) {k : ℕ} (hu : IsUnit (weylNum q qi k 0))
    (hb : ∀ i, IsUnit (weylDim q qi k (Pi.single i 1))) (l : StrandColour k) :
    0 < strandWeight q qi k l :=
  mul_pos (weylDim_pos hqq hq hu l) (inverse_pos
    (prod_pos fun i _ => pow_pos (weylDim_pos hqq hq hu _) _)
    (IsUnit.prod_univ_iff.2 fun i => (hb i).pow _))

/-- **Growth of the dimensions.** -/
theorem weylDim_le (hqq : q * qi = 1) (hq : 1 < q) {k : ℕ} (hu : IsUnit (weylNum q qi k 0))
    (l : StrandColour k) :
    weylDim q qi k l * (1 - qi ^ 2) ^ #(rootIntervals k) ≤ ∏ m, (q ^ rootsThrough k m) ^ l m := by
  have hm : 0 ≤ 1 - qi ^ 2 := by nlinarith [qi_pos hqq hq, qi_lt_one hqq hq]
  have h0 := weylNum_pos hqq hq k 0
  refine le_of_mul_le_mul_right ?_ h0
  have e : weylDim q qi k l * (1 - qi ^ 2) ^ #(rootIntervals k) * weylNum q qi k 0 =
      weylNum q qi k l * (1 - qi ^ 2) ^ #(rootIntervals k) := by
    rw [weylDim]
    linear_combination weylNum q qi k l * (1 - qi ^ 2) ^ #(rootIntervals k) *
      Ring.mul_inverse_cancel _ hu
  rw [e, ← prod_root_pow, ← prod_const, weylNum, weylNum, ← prod_mul_distrib, ← prod_mul_distrib]
  refine prod_le_prod₀ (fun p hp => ?_) fun p hp => ?_
  · refine mul_nonneg (qIntSym_pos hqq hq ?_).le hm
    rw [sum_colour_add_one]; exact Nat.add_pos_right _ (rootInterval_card_pos hp)
  · rw [sum_colour_add_one, sum_zero_add_one]
    exact qIntSym_add_le hqq hq _ (rootInterval_card_pos hp)

/-- The dimension of the bound state `m` is larger than `q^{c_m}`. -/
theorem lt_weylDim_single (hqq : q * qi = 1) (hq : 1 < q) {k : ℕ} (hu : IsUnit (weylNum q qi k 0))
    (m : Fin (k - 1)) : q ^ rootsThrough k m < weylDim q qi k (Pi.single m 1) := by
  have hq0 : 0 < q := by linarith
  refine lt_of_mul_lt_mul_right ?_ (weylNum_pos hqq hq k 0).le
  have e' : weylDim q qi k (Pi.single m 1) * weylNum q qi k 0 = weylNum q qi k (Pi.single m 1) := by
    rw [weylDim]
    linear_combination weylNum q qi k (Pi.single m 1) * Ring.mul_inverse_cancel _ hu
  have e : q ^ rootsThrough k m = ∏ p ∈ rootIntervals k, if m ∈ Icc p.1 p.2 then q else 1 := by
    rw [← prod_filter, prod_const]; rfl
  have hc : ∀ p : Fin (k - 1) × Fin (k - 1), ∑ i ∈ Icc p.1 p.2, (Pi.single m 1 : StrandColour k) i =
      if m ∈ Icc p.1 p.2 then 1 else 0 := fun p => by
    simp only [Pi.single_apply, sum_ite_eq']
  rw [e', e, weylNum, weylNum, ← prod_mul_distrib]
  refine prod_lt_prod₀ (fun p hp => ?_) (fun p hp => ?_) ⟨(m, m), ?_, ?_⟩
  · rw [sum_zero_add_one]
    have := qIntSym_pos hqq hq (rootInterval_card_pos hp)
    split_ifs <;> positivity
  · rw [sum_zero_add_one, sum_colour_add_one, hc]
    split_ifs
    · rw [add_comm]; exact (q_mul_qIntSym_lt hqq hq _).le
    · rw [one_mul, zero_add]
  · simp [rootIntervals]
  · rw [sum_zero_add_one, sum_colour_add_one, hc, if_pos (by simp), if_pos (by simp), add_comm]
    exact q_mul_qIntSym_lt hqq hq _

/-- A slot function with values in `[0, B]` on `[0, 1]` changes by at most `B`. -/
theorem abs_slot_sub_le {f : R → R} {B : R} (hf : ∀ y, 0 ≤ y → y ≤ 1 → 0 ≤ f y ∧ f y ≤ B) {y : R}
    (h0 : 0 ≤ y) (h1 : y ≤ 1) : |f y - f 1| ≤ B := by
  have a := hf y h0 h1
  have b := hf 1 zero_le_one le_rfl
  exact abs_le.2 ⟨by linarith, by linarith⟩

/-- **Each weight is below a constant times a product of powers of numbers below one.** Here
`r m = q^{c_m} / dim Λᵐ`, written with `Ring.inverse`. -/
theorem strandWeight_le (hqq : q * qi = 1) (hq : 1 < q) {k : ℕ} (hu : IsUnit (weylNum q qi k 0))
    (hb : ∀ i, IsUnit (weylDim q qi k (Pi.single i 1))) (l : StrandColour k) :
    strandWeight q qi k l * (1 - qi ^ 2) ^ #(rootIntervals k) ≤
      ∏ m, (q ^ rootsThrough k m * Ring.inverse (weylDim q qi k (Pi.single m 1))) ^ l m := by
  have hP : IsUnit (∏ i, weylDim q qi k (Pi.single i 1) ^ l i) :=
    IsUnit.prod_univ_iff.2 fun i => (hb i).pow _
  have hp : 0 < ∏ i, weylDim q qi k (Pi.single i 1) ^ l i :=
    prod_pos fun i _ => pow_pos (weylDim_pos hqq hq hu _) _
  refine le_of_mul_le_mul_right ?_ hp
  have e1 : strandWeight q qi k l * (1 - qi ^ 2) ^ #(rootIntervals k) *
      ∏ i, weylDim q qi k (Pi.single i 1) ^ l i =
      weylDim q qi k l * (1 - qi ^ 2) ^ #(rootIntervals k) := by
    rw [strandWeight]
    linear_combination weylDim q qi k l * (1 - qi ^ 2) ^ #(rootIntervals k) *
      Ring.mul_inverse_cancel _ hP
  have e2 : (∏ m, (q ^ rootsThrough k m * Ring.inverse (weylDim q qi k (Pi.single m 1))) ^ l m) *
      ∏ i, weylDim q qi k (Pi.single i 1) ^ l i = ∏ m, (q ^ rootsThrough k m) ^ l m := by
    rw [← prod_mul_distrib]
    refine prod_congr rfl fun m _ => ?_
    rw [← mul_pow, mul_assoc, Ring.inverse_mul_cancel _ (hb m), mul_one]
  rw [e1, e2]
  exact weylDim_le hqq hq hu l

/-- The ratio of the bound state `m` lies in `[0, 1)`. -/
theorem ratio_mem (hqq : q * qi = 1) (hq : 1 < q) {k : ℕ} (hu : IsUnit (weylNum q qi k 0))
    (hb : ∀ i, IsUnit (weylDim q qi k (Pi.single i 1))) (m : Fin (k - 1)) :
    0 ≤ q ^ rootsThrough k m * Ring.inverse (weylDim q qi k (Pi.single m 1)) ∧
      q ^ rootsThrough k m * Ring.inverse (weylDim q qi k (Pi.single m 1)) < 1 := by
  have hd := weylDim_pos hqq hq hu (Pi.single m 1)
  have hi := inverse_pos hd (hb m)
  refine ⟨mul_nonneg (pow_nonneg (by linarith) _) hi.le, ?_⟩
  have h := mul_lt_mul_of_pos_right (lt_weylDim_single hqq hq hu m) hi
  rwa [Ring.mul_inverse_cancel _ (hb m)] at h

end QOU.MTower.StrandBindingCost
