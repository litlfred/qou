import QOU.MassTheory.MTower.StrandGeneralCost
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The colour weights of a strand of any degree have a finite total

**Human statement.** Let `q > 1`. The dimension of a colour grows at most like a constant times
`q^{Σ c_m l_m}`, where `c_m` counts the positive roots that contain the bound state `m`. The
dimension of that bound state is larger than `q^{c_m}`. So the weight is below a constant times a
product of geometric sequences with ratios below one, and the total over all colours is finite.

Archimedean step: `strandWeight_summable`.

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset QStep

/-- A product of geometric sequences, one for each of finitely many numbers, is summable. -/
theorem summable_prod_geometric : ∀ (n : ℕ) (r : Fin n → ℝ), (∀ i, 0 ≤ r i) → (∀ i, r i < 1) →
    Summable fun l : Fin n → ℕ => ∏ i, r i ^ l i := by
  intro n
  induction n with
  | zero => intro r _ _; exact Summable.of_finite
  | succ n ih =>
    intro r h0 h1
    have a := summable_geometric_of_lt_one (h0 0) (h1 0)
    have b := ih (fun i => r i.succ) (fun i => h0 _) (fun i => h1 _)
    have c := a.mul_of_nonneg b (fun _ => pow_nonneg (h0 0) _)
      (fun _ => prod_nonneg fun i _ => pow_nonneg (h0 _) _)
    refine ((Fin.consEquiv fun _ : Fin (n + 1) => ℕ).summable_iff).1 (c.congr fun p => ?_)
    simp [Fin.consEquiv, Fin.prod_univ_succ]

variable {q : ℝ}

theorem qIntSym_pos_real (hq : 1 < q) {n : ℕ} (hn : 0 < n) : 0 < qIntSym q q⁻¹ n := by
  have hq0 : 0 < q := by linarith
  exact sum_pos (fun i _ => by positivity) ⟨0, mem_range.2 hn⟩

/-- `[n + h] (1 − q⁻²) ≤ qⁿ [h]` for `h ≥ 1`. -/
theorem qIntSym_add_le (hq : 1 < q) (n : ℕ) {h : ℕ} (hh : 0 < h) :
    qIntSym q q⁻¹ (n + h) * (1 - q⁻¹ ^ 2) ≤ q ^ n * qIntSym q q⁻¹ h := by
  have hq0 : 0 < q := by linarith
  have hi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hi0 : 0 < q⁻¹ := inv_pos.2 hq0
  have hd : 0 < q - q⁻¹ := by linarith
  have hm : 0 ≤ 1 - q⁻¹ ^ 2 := by nlinarith
  refine le_of_mul_le_mul_left ?_ hd
  have e1 : (q - q⁻¹) * (qIntSym q q⁻¹ (n + h) * (1 - q⁻¹ ^ 2)) =
      (q ^ (n + h) - q⁻¹ ^ (n + h)) * (1 - q⁻¹ ^ 2) := by rw [← sub_mul_qIntSym]; ring
  have e2 : (q - q⁻¹) * (q ^ n * qIntSym q q⁻¹ h) = q ^ n * (q ^ h - q⁻¹ ^ h) := by
    rw [← sub_mul_qIntSym]; ring
  rw [e1, e2]
  obtain ⟨m, rfl⟩ : ∃ m, h = m + 1 := ⟨h - 1, by omega⟩
  have hc : q⁻¹ ^ (m + 1) ≤ q ^ (m + 1) * q⁻¹ ^ 2 := by
    have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
    have : q ^ (m + 1) * q⁻¹ ^ 2 = q ^ m * q⁻¹ := by
      rw [pow_succ]; linear_combination q ^ m * q⁻¹ * hqq
    rw [this, pow_succ]
    exact mul_le_mul_of_nonneg_right
      ((pow_le_one₀ hi0.le hi.le).trans (one_le_pow₀ hq.le)) hi0.le
  have hn : 0 ≤ q⁻¹ ^ (n + (m + 1)) * (1 - q⁻¹ ^ 2) := by positivity
  have hp := mul_le_mul_of_nonneg_left hc (pow_nonneg hq0.le n)
  rw [pow_add q]
  linarith

/-- `q [h] < [h + 1]`. -/
theorem q_mul_qIntSym_lt (hq : 1 < q) (h : ℕ) : q * qIntSym q q⁻¹ h < qIntSym q q⁻¹ (h + 1) := by
  have hq0 : 0 < q := by linarith
  rw [qIntSym_step]
  have : 0 < q⁻¹ ^ h := by positivity
  linarith

/-- The number of positive roots that contain the bound state `m`. -/
def rootsThrough (k : ℕ) (m : Fin (k - 1)) : ℕ :=
  #{p ∈ rootIntervals k | m ∈ Icc p.1 p.2}

theorem rootInterval_card_pos {k : ℕ} {p : Fin (k - 1) × Fin (k - 1)} (hp : p ∈ rootIntervals k) :
    0 < #(Icc p.1 p.2) :=
  card_pos.2 (nonempty_Icc.2 (mem_filter.1 hp).2)

theorem weylNum_pos (hq : 1 < q) (k : ℕ) (l : StrandColour k) : 0 < weylNum q q⁻¹ k l :=
  prod_pos fun p hp => qIntSym_pos_real hq <| by
    have := rootInterval_card_pos hp
    rw [sum_add_distrib, sum_const, smul_eq_mul, mul_one]
    omega

theorem weylDim_pos (hq : 1 < q) (k : ℕ) (l : StrandColour k) : 0 < weylDim q q⁻¹ k l := by
  rw [weylDim, Ring.inverse_eq_inv']
  exact mul_pos (weylNum_pos hq k l) (inv_pos.2 (weylNum_pos hq k 0))

theorem prod_root_pow (k : ℕ) (l : StrandColour k) :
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

/-- The dimension of a colour is at most a constant times `∏ (q^{c_m})^{l_m}`. -/
theorem weylDim_le (hq : 1 < q) (k : ℕ) (l : StrandColour k) :
    weylDim q q⁻¹ k l ≤
      ((1 - q⁻¹ ^ 2)⁻¹) ^ #(rootIntervals k) * ∏ m, (q ^ rootsThrough k m) ^ l m := by
  have hq0 : 0 < q := by linarith
  have hi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hi0 : 0 < q⁻¹ := inv_pos.2 hq0
  have hm : 0 < 1 - q⁻¹ ^ 2 := by nlinarith
  rw [weylDim, Ring.inverse_eq_inv', ← div_eq_mul_inv, div_le_iff₀ (weylNum_pos hq k 0),
    ← prod_root_pow, ← prod_const, ← prod_mul_distrib, weylNum, weylNum, ← prod_mul_distrib]
  refine prod_le_prod₀ (fun p hp => ?_) fun p hp => ?_
  · refine (qIntSym_pos_real hq ?_).le
    have := rootInterval_card_pos hp
    rw [sum_add_distrib, sum_const, smul_eq_mul, mul_one]; omega
  · have h := qIntSym_add_le hq (∑ m ∈ Icc p.1 p.2, l m) (rootInterval_card_pos hp)
    have e1 : ∑ m ∈ Icc p.1 p.2, (l m + 1) = ∑ m ∈ Icc p.1 p.2, l m + #(Icc p.1 p.2) := by
      rw [sum_add_distrib, sum_const, smul_eq_mul, mul_one]
    have e0 : ∑ m ∈ Icc p.1 p.2, ((0 : StrandColour k) m + 1) = #(Icc p.1 p.2) := by simp
    rw [e1, e0, mul_assoc, ← div_eq_inv_mul, le_div_iff₀ hm]
    exact h

/-- The dimension of the bound state `m` is larger than `q^{c_m}`. -/
theorem lt_weylDim_single (hq : 1 < q) (k : ℕ) (m : Fin (k - 1)) :
    q ^ rootsThrough k m < weylDim q q⁻¹ k (Pi.single m 1) := by
  have hq0 : 0 < q := by linarith
  rw [weylDim, Ring.inverse_eq_inv', ← div_eq_mul_inv, lt_div_iff₀ (weylNum_pos hq k 0)]
  have e : q ^ rootsThrough k m = ∏ p ∈ rootIntervals k, if m ∈ Icc p.1 p.2 then q else 1 := by
    rw [← prod_filter, prod_const]; rfl
  have hc : ∀ p : Fin (k - 1) × Fin (k - 1),
      ∑ i ∈ Icc p.1 p.2, ((Pi.single m 1 : StrandColour k) i + 1) =
        (if m ∈ Icc p.1 p.2 then 1 else 0) + #(Icc p.1 p.2) := fun p => by
    rw [sum_add_distrib, sum_const, smul_eq_mul, mul_one]
    simp only [Pi.single_apply, sum_ite_eq']
  have e0 : ∀ p : Fin (k - 1) × Fin (k - 1),
      ∑ i ∈ Icc p.1 p.2, ((0 : StrandColour k) i + 1) = #(Icc p.1 p.2) := fun p => by simp
  rw [e, weylNum, weylNum, ← prod_mul_distrib]
  refine prod_lt_prod₀ (fun p hp => ?_) (fun p hp => ?_) ⟨(m, m), ?_, ?_⟩
  · rw [e0]
    have := qIntSym_pos_real hq (rootInterval_card_pos hp)
    split_ifs <;> positivity
  · rw [e0, hc]
    split_ifs
    · rw [add_comm]; exact (q_mul_qIntSym_lt hq _).le
    · rw [one_mul, zero_add]
  · simp [rootIntervals]
  · rw [e0, hc, if_pos (by simp), if_pos (by simp), add_comm]
    exact q_mul_qIntSym_lt hq _

theorem strandWeight_pos (hq : 1 < q) (k : ℕ) (l : StrandColour k) :
    0 < strandWeight q q⁻¹ k l := by
  rw [strandWeight, Ring.inverse_eq_inv']
  exact mul_pos (weylDim_pos hq k l)
    (inv_pos.2 (prod_pos fun i _ => pow_pos (weylDim_pos hq k _) _))

/-- **Finite total weight at every degree.** -/
theorem strandWeight_summable (hq : 1 < q) (k : ℕ) :
    Summable (strandWeight q q⁻¹ k) := by
  have hq0 : 0 < q := by linarith
  have hr := summable_prod_geometric (k - 1)
    (fun m => q ^ rootsThrough k m / weylDim q q⁻¹ k (Pi.single m 1))
    (fun m => (div_pos (by positivity) (weylDim_pos hq k _)).le)
    (fun m => (div_lt_one (weylDim_pos hq k _)).2 (lt_weylDim_single hq k m))
  refine Summable.of_nonneg_of_le (fun l => (strandWeight_pos hq k l).le) (fun l => ?_)
    (hr.mul_left (((1 - q⁻¹ ^ 2)⁻¹) ^ #(rootIntervals k)))
  have hp : 0 < ∏ i, weylDim q q⁻¹ k (Pi.single i 1) ^ l i :=
    prod_pos fun i _ => pow_pos (weylDim_pos hq k _) _
  simp_rw [div_pow]
  rw [strandWeight, Ring.inverse_eq_inv', prod_div_distrib, ← mul_div_assoc, div_eq_mul_inv]
  exact mul_le_mul_of_nonneg_right (weylDim_le hq k l) (inv_pos.2 hp).le

end QOU.MTower.StrandBindingCost
