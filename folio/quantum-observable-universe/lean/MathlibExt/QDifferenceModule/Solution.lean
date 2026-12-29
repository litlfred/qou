/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.QDifferenceModule.ConvLaurent
import Mathlib.Data.Real.Archimedean

/-!
# Convergent solutions of a linear `q`-difference equation

`exists_solution`: let `B_0, …, B_m` be convergent power series with constant terms `β_i`, and let
`P(j) = Σ β_i r^{ij}`. If `|r| < 1`, `β_0 ≠ 0`, `P(0) = 0` and `P(j) ≠ 0` for `j ≥ 1`, then the
equation

`Σ_i B_i(x) Y(r^i x) = 0`

has a convergent solution with constant term 1.

## Why

The coefficient of `x^j` in the equation is `P(j) y_j` plus a sum over the earlier coefficients. So
the `y_j` are found one after the other. The numbers `P(j)` tend to `β_0 ≠ 0`, hence their inverses
are bounded, and the coefficients of the `B_i` grow at most geometrically. The geometric majorant
then bounds the `y_j`.

-- Ref: [vanderput2006] §3 (the factorisation of a difference operator is convergent).
-/

set_option autoImplicit false

namespace MathlibExt.QDifferenceModule

variable {k : Type*} [CommRing k]

/-- The sequence `y_0 = 1`, `y_j = Σ_{l<j} w_{j,l} y_l`. -/
def recSeq (w : ℕ → ℕ → k) : ℕ → k
  | 0 => 1
  | j + 1 => ∑ l : Fin (j + 1), w (j + 1) l * recSeq w l

theorem recSeq_eq (w : ℕ → ℕ → k) {j : ℕ} (hj : 0 < j) :
    recSeq w j = ∑ l ∈ Finset.range j, w j l * recSeq w l := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hj.ne'
  rw [recSeq, Finset.sum_range]

variable [IsDomain k] {v : AbsoluteValue k ℝ}

omit [IsDomain k] in
/-- Finitely many convergent series have a common bound. -/
theorem exists_common_bound (m : ℕ) (B : ℕ → PowerSeries k) (hB : ∀ i, IsConv v (B i)) :
    ∃ C R : ℝ, 0 ≤ C ∧ 1 ≤ R ∧ ∀ i < m, ∀ n, v (PowerSeries.coeff n (B i)) ≤ C * R ^ n := by
  induction m with
  | zero => exact ⟨0, 1, le_rfl, le_rfl, fun i hi => absurd hi (Nat.not_lt_zero i)⟩
  | succ m ih =>
    obtain ⟨C, R, hC, hR, h⟩ := ih
    obtain ⟨C', R', hC', hR', h'⟩ := hB m
    refine ⟨C + C', max R R', by positivity, hR.trans (le_max_left _ _), fun i hi n => ?_⟩
    have hR0 : 0 ≤ R := zero_le_one.trans hR
    have hR0' : 0 ≤ R' := zero_le_one.trans hR'
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
    · exact (h i hi n).trans (mul_le_mul (le_add_of_nonneg_right hC')
        (pow_le_pow_left₀ hR0 (le_max_left _ _) n) (by positivity) (by positivity))
    · exact (h' n).trans (mul_le_mul (le_add_of_nonneg_left hC)
        (pow_le_pow_left₀ hR0' (le_max_right _ _) n) (by positivity) (by positivity))

/-- The inverses of the numbers `P(j) = Σ β_i r^{ij}`, `j ≥ 1`, are bounded, since `P(j)` tends to
`β_0 ≠ 0`. -/
theorem exists_inverse_bound (m : ℕ) (β : ℕ → k) (r : k) (hr : v r < 1) (h0 : β 0 ≠ 0) (inv : ℕ → k)
    (hinv : ∀ j, 0 < j → inv j * ∑ i ∈ Finset.range (m + 1), β i * r ^ (i * j) = 1) :
    ∃ D : ℝ, 0 ≤ D ∧ ∀ j, 0 < j → v (inv j) ≤ D := by
  set b := ∑ i ∈ Finset.range m, v (β (i + 1))
  have hb : 0 ≤ b := Finset.sum_nonneg fun i _ => v.nonneg _
  have hβ : 0 < v (β 0) := v.pos h0
  obtain ⟨J, hJ⟩ := exists_pow_lt_of_lt_one (show 0 < v (β 0) / (2 * (b + 1)) by positivity) hr
  refine ⟨2 / v (β 0) + ∑ j ∈ Finset.range J, v (inv j),
    add_nonneg (by positivity) (Finset.sum_nonneg fun _ _ => v.nonneg _), fun j hj => ?_⟩
  rcases lt_or_ge j J with hjJ | hjJ
  · exact (Finset.single_le_sum (f := fun j => v (inv j)) (fun _ _ => v.nonneg _)
      (Finset.mem_range.2 hjJ)).trans (le_add_of_nonneg_left (by positivity))
  refine le_trans ?_ (le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => v.nonneg _))
  set P := ∑ i ∈ Finset.range (m + 1), β i * r ^ (i * j) with hP
  have hrj : v r ^ j ≤ v (β 0) / (2 * (b + 1)) :=
      (pow_le_pow_of_le_one (v.nonneg _) hr.le hjJ).trans hJ.le
  have hP' : v (β 0) ≤ v P + v r ^ j * b := by
    have h1 : β 0 = P + -∑ i ∈ Finset.range m, β (i + 1) * r ^ ((i + 1) * j) := by
      rw [hP, Finset.sum_range_succ']; simp
    calc v (β 0) ≤ v P + v (∑ i ∈ Finset.range m, β (i + 1) * r ^ ((i + 1) * j)) := by
          conv_lhs => rw [h1]
          exact (v.add_le _ _).trans_eq (by rw [v.map_neg])
      _ ≤ v P + v r ^ j * b := by
          refine add_le_add le_rfl ((v.sum_le _ _).trans ?_)
          rw [Finset.mul_sum]
          refine Finset.sum_le_sum fun i _ => ?_
          rw [v.map_mul, map_pow, mul_comm]
          refine mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one (v.nonneg _) hr.le ?_)
              (v.nonneg _)
          exact Nat.le_mul_of_pos_left j i.succ_pos
  have h2 : v (β 0) / 2 ≤ v P := by
    have : v r ^ j * b ≤ v (β 0) / 2 := by
      calc v r ^ j * b ≤ v (β 0) / (2 * (b + 1)) * (b + 1) := by
            exact mul_le_mul hrj (by linarith) hb (by positivity)
        _ = _ := by rw [div_mul_eq_mul_div, mul_comm 2 (b + 1), mul_comm (v (β 0)),
              mul_div_mul_left _ _ (by positivity)]
    linarith
  have h3 : v (inv j) * v P = 1 := by rw [← v.map_mul, hinv j hj, map_one]
  have h4 : v (inv j) * (v (β 0) / 2) ≤ 1 := h3 ▸ mul_le_mul_of_nonneg_left h2 (v.nonneg _)
  rw [le_div_iff₀ hβ]
  linarith

/-- **A convergent solution** of `Σ_i B_i(x) Y(r^i x) = 0` with constant term 1. -/
theorem exists_solution (hk : IsField k) (m : ℕ) (B : ℕ → PowerSeries k) (hB : ∀ i, IsConv v (B i))
    (r : k)
    (hr : v r < 1) (h0 : PowerSeries.coeff 0 (B 0) ≠ 0)
    (hP0 : ∑ i ∈ Finset.range (m + 1), PowerSeries.coeff 0 (B i) = 0)
    (hP : ∀ j, 0 < j → ∑ i ∈ Finset.range (m + 1), PowerSeries.coeff 0 (B i) * r ^ (i * j) ≠ 0) :
    ∃ Y : PowerSeries k, IsConv v Y ∧ PowerSeries.coeff 0 Y = 1 ∧
      ∑ i ∈ Finset.range (m + 1),
          B i * PowerSeries.mk (fun l => r ^ (i * l) * PowerSeries.coeff l Y) = 0 := by
  have hex : ∀ j, ∃ u, 0 < j → u * ∑ i ∈ Finset.range (m + 1),
      PowerSeries.coeff 0 (B i) * r ^ (i * j) = 1 :=
    fun j => by
      rcases Nat.eq_zero_or_pos j with rfl | hj
      · exact ⟨0, fun h => absurd h (lt_irrefl 0)⟩
      · obtain ⟨u, hu⟩ := hk.mul_inv_cancel (hP j hj)
        exact ⟨u, fun _ => by rw [mul_comm]; exact hu⟩
  choose inv hinv using hex
  obtain ⟨D, hD, hDb⟩ := exists_inverse_bound m _ r hr h0 inv hinv
  obtain ⟨C, R, hC, hR, hCR⟩ := exists_common_bound (m + 1) B hB
  set w : ℕ → ℕ → k := fun j l => -(inv j * ∑ i ∈ Finset.range (m + 1),
    PowerSeries.coeff (j - l) (B i) * r ^ (i * l)) with hw
  set y := recSeq w with hy
  have hy0 : y 0 = 1 := by rw [hy, recSeq]
  have hR0 : 0 ≤ R := zero_le_one.trans hR
  have hwb : ∀ j, 0 < j → ∀ l, v (w j l) ≤ D * ((m + 1 : ℕ) * C) * R ^ (j - l) := fun j hj l => by
    rw [hw]
    show v (-_) ≤ _
    rw [v.map_neg, v.map_mul, mul_assoc]
    refine mul_le_mul (hDb j hj) ((v.sum_le _ _).trans ?_) (v.nonneg _) hD
    refine (Finset.sum_le_card_nsmul _ _ (C * R ^ (j - l)) fun i hi => ?_).trans_eq
      (by rw [Finset.card_range, nsmul_eq_mul, mul_assoc])
    rw [v.map_mul, map_pow]
    exact (mul_le_of_le_one_right (v.nonneg _) (pow_le_one₀ (v.nonneg _) hr.le)).trans
      (hCR i (Finset.mem_range.1 hi) _)
  refine ⟨PowerSeries.mk y, ⟨1, max 1 (R * (1 + D * ((m + 1 : ℕ) * C))), zero_le_one,
      le_max_left _ _,
    fun n => ?_⟩, by rw [PowerSeries.coeff_mk, hy0], ?_⟩
  · rw [PowerSeries.coeff_mk]
    have := bound_of_majorant (fun n => v (y n)) (A := D * ((m + 1 : ℕ) * C)) (R := R)
        (by positivity) hR0
      (v.nonneg _) (fun n hn => ?_) n
    · refine this.trans ?_
      rw [hy0, map_one]
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) (le_max_right _ _) n)
          zero_le_one
    · show v (y n) ≤ _
      rw [hy, recSeq_eq w hn, Finset.mul_sum]
      refine (v.sum_le _ _).trans (Finset.sum_le_sum fun j _ => ?_)
      rw [v.map_mul, ← mul_assoc]
      exact mul_le_mul_of_nonneg_right (hwb n hn j) (v.nonneg _)
  · ext j
    rw [map_sum, map_zero]
    simp only [PowerSeries.coeff_mul, PowerSeries.coeff_mk]
    have hre : ∀ i, ∑ p ∈ Finset.HasAntidiagonal.antidiagonal j,
        PowerSeries.coeff p.1 (B i) * (r ^ (i * p.2) * y p.2) =
        ∑ l ∈ Finset.range (j + 1), PowerSeries.coeff (j - l) (B i) * (r ^ (i * l) * y l) :=
            fun i => by
      rw [← Finset.Nat.sum_antidiagonal_swap, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
      rfl
    rw [Finset.sum_congr rfl fun i _ => hre i, Finset.sum_comm, Finset.sum_range_succ, Nat.sub_self]
    rcases Nat.eq_zero_or_pos j with rfl | hj
    · rw [Finset.range_zero, Finset.sum_empty, zero_add, hy0]
      simpa using hP0
    · have h1 : ∑ i ∈ Finset.range (m + 1), PowerSeries.coeff 0 (B i) * (r ^ (i * j) * y j) =
          (∑ i ∈ Finset.range (m + 1), PowerSeries.coeff 0 (B i) * r ^ (i * j)) * y j := by
        rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun i _ => by ring
      have h2 : y j = -(inv j * ∑ l ∈ Finset.range j, ∑ i ∈ Finset.range (m + 1),
          PowerSeries.coeff (j - l) (B i) * (r ^ (i * l) * y l)) := by
        rw [hy, recSeq_eq w hj, Finset.mul_sum, ← Finset.sum_neg_distrib]
        refine Finset.sum_congr rfl fun l _ => ?_
        rw [hw, neg_mul, mul_assoc, Finset.sum_mul]
        exact congrArg (fun s => -(inv j * s)) (Finset.sum_congr rfl fun i _ => by ring)
      rw [h1]
      have h3 := hinv j hj
      set S := ∑ l ∈ Finset.range j, ∑ i ∈ Finset.range (m + 1),
          PowerSeries.coeff (j - l) (B i) * (r ^ (i * l) * y l)
      rw [h2]
      linear_combination -S * h3

end MathlibExt.QDifferenceModule
