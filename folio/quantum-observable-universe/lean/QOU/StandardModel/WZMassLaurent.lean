import QOU.StandardModel.WZSlotFromMixing

/-!
# The electroweak mass map is exponential in the slot index (bean qou-7kxf)

`twoP m h = Σ_{j ≤ m} C(m+j, 2j) h^{2j}` (`WZSlotFromMixing`). This file proves, for every `m`:

* `twoP_rec`: the three-term recurrence `2P_{m+2} = (h² + 2)·2P_{m+1} − 2P_m`.
* `twoP_laurent`: with `q·q⁻¹ = 1`, `(q + q⁻¹)·2P_m(q − q⁻¹) = q^{2m+1} + q^{−(2m+1)}`.
* `slot_ratio_le`: for `0 < q⁻¹ ≤ 1 ≤ q`, the masses of slots `m` and `m + s` differ by at most
  `2 q^{2s}`. So a mass ratio `R` between two slots needs `2 q^{2s} ≥ R`: the number of slot
  steps grows like `log R / (2 log q)`, never like `R`.

Ring-first, no division, no measured value, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.WZMassLaurent

open Finset QOU.StandardModel.WZSlotFromMixing

section Ring

variable {R : Type*} [CommRing R]

/-- The polynomial in `x = h²`. -/
def a (m : ℕ) (x : R) : R :=
  ∑ j ∈ range (m + 1), ((m + j).choose (2 * j) : R) * x ^ j

theorem twoP_eq_a (m : ℕ) (h : R) : twoP m h = a m (h ^ 2) := by
  unfold twoP a
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [pow_mul]

/-- Extra terms beyond `j = m` vanish, so the sum can run over any longer range. -/
theorem a_ext (m N : ℕ) (hN : m + 1 ≤ N) (x : R) :
    a m x = ∑ j ∈ range N, ((m + j).choose (2 * j) : R) * x ^ j := by
  unfold a
  refine Finset.sum_subset (Finset.range_mono hN) ?_
  intro j hj hnot
  have hj' : m < j := by
    simp only [Finset.mem_range] at hj hnot; omega
  rw [Nat.choose_eq_zero_of_lt (by omega)]
  simp

/-- The coefficient identity behind the recurrence (two Pascal steps). -/
theorem coeff_succ (m j : ℕ) :
    (m + 2 + (j + 1)).choose (2 * (j + 1)) + (m + (j + 1)).choose (2 * (j + 1))
      = 2 * (m + 1 + (j + 1)).choose (2 * (j + 1)) + (m + 1 + j).choose (2 * j) := by
  have e1 : m + 2 + (j + 1) = (m + j + 2) + 1 := by omega
  have e2 : m + 1 + (j + 1) = (m + j + 1) + 1 := by omega
  have e3 : m + (j + 1) = m + j + 1 := by omega
  have e4 : m + 1 + j = m + j + 1 := by omega
  have k : 2 * (j + 1) = (2 * j + 1) + 1 := by omega
  rw [e1, e2, e3, e4, k, show m + j + 2 = m + j + 1 + 1 by omega]
  have a1 := Nat.choose_succ_succ' (m + j + 1 + 1) (2 * j + 1)
  have a2 := Nat.choose_succ_succ' (m + j + 1) (2 * j)
  have a3 := Nat.choose_succ_succ' (m + j + 1) (2 * j + 1)
  omega

theorem coeff_zero (m : ℕ) :
    ((m + 2 + 0).choose (2 * 0) : R) + ((m + 0).choose (2 * 0) : R)
      - 2 * ((m + 1 + 0).choose (2 * 0) : R) = 0 := by
  simp; norm_num

/-- Three-term recurrence: `a_{m+2} = (x + 2) a_{m+1} − a_m`. -/
theorem a_rec (m : ℕ) (x : R) :
    a (m + 2) x = (x + 2) * a (m + 1) x - a m x := by
  have h2 := a_ext (m + 2) (m + 4) (by omega) x
  have h1 := a_ext (m + 1) (m + 4) (by omega) x
  have h0 := a_ext m (m + 4) (by omega) x
  have h1' := a_ext (m + 1) (m + 3) (by omega) x
  -- second difference of the coefficients
  have hsum : a (m + 2) x + a m x - 2 * a (m + 1) x = x * a (m + 1) x := by
    conv_lhs => rw [h2, h1, h0, ← Finset.sum_add_distrib, Finset.mul_sum,
      ← Finset.sum_sub_distrib, Finset.sum_range_succ']
    rw [h1', Finset.mul_sum]
    have hz : ((m + 2 + 0).choose (2 * 0) : R) * x ^ 0 + ((m + 0).choose (2 * 0) : R) * x ^ 0
        - 2 * (((m + 1 + 0).choose (2 * 0) : R) * x ^ 0) = 0 := by simp; norm_num
    rw [hz, add_zero]
    refine Finset.sum_congr rfl fun j _ => ?_
    have hn := congrArg (fun n : ℕ => (n : R)) (coeff_succ m j)
    push_cast at hn
    linear_combination x ^ (j + 1) * hn
  linear_combination hsum

theorem twoP_rec (m : ℕ) (h : R) :
    twoP (m + 2) h = (h ^ 2 + 2) * twoP (m + 1) h - twoP m h := by
  rw [twoP_eq_a, twoP_eq_a, twoP_eq_a, a_rec]

theorem a_zero (x : R) : a 0 x = 1 := by simp [a]

theorem a_one (x : R) : a 1 x = 1 + x := by
  simp [a, Finset.sum_range_succ]

/-- The Laurent identity for every `m`. -/
theorem twoP_laurent {q qi : R} (hq : q * qi = 1) (m : ℕ) :
    (q + qi) * twoP m (q - qi) = q ^ (2 * m + 1) + qi ^ (2 * m + 1) := by
  rw [twoP_eq_a]
  suffices H : ∀ m, (q + qi) * a m ((q - qi) ^ 2) = q ^ (2 * m + 1) + qi ^ (2 * m + 1) ∧
      (q + qi) * a (m + 1) ((q - qi) ^ 2) = q ^ (2 * (m + 1) + 1) + qi ^ (2 * (m + 1) + 1) from
    (H m).1
  intro m
  induction m with
  | zero =>
    refine ⟨by rw [a_zero]; ring, ?_⟩
    rw [a_one]; linear_combination (-(q + qi)) * hq
  | succ n ih =>
    obtain ⟨ih0, ih1⟩ := ih
    refine ⟨ih1, ?_⟩
    rw [a_rec]
    linear_combination ((q - qi) ^ 2 + 2) * ih1 - ih0
      + (-2 * (q ^ (2 * (n + 1) + 1) + qi ^ (2 * (n + 1) + 1))
          + (q * qi + 1) * (q ^ (2 * n + 1) + qi ^ (2 * n + 1))) * hq

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Masses `s` slots apart differ by at most `2 q^{2s}` (for `0 < q⁻¹ ≤ 1 ≤ q`). -/
theorem slot_ratio_le {q qi : R} (hq : q * qi = 1) (hq1 : 1 ≤ q) (hqi0 : 0 ≤ qi)
    (hqi1 : qi ≤ 1) (m s : ℕ) :
    (q + qi) * twoP (m + s) (q - qi) ≤ 2 * q ^ (2 * s) * ((q + qi) * twoP m (q - qi)) := by
  rw [twoP_laurent hq, twoP_laurent hq]
  have hA : qi ^ (2 * (m + s) + 1) ≤ 1 := pow_le_one₀ hqi0 hqi1
  have hB : 1 ≤ q ^ (2 * (m + s) + 1) := one_le_pow₀ hq1
  have hC : 0 ≤ qi ^ (2 * m + 1) := pow_nonneg hqi0 _
  have hD : 0 ≤ q ^ (2 * s) := pow_nonneg (by linarith) _
  have hE : q ^ (2 * (m + s) + 1) = q ^ (2 * s) * q ^ (2 * m + 1) := by ring
  nlinarith [mul_nonneg hD hC]

end Ordered

end QOU.StandardModel.WZMassLaurent
