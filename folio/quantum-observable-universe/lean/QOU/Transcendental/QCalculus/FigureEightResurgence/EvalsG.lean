import QOU.Transcendental.QCalculus.FigureEightResurgence.EvalsTerm
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.SummableG

/-!
# The q-difference solutions as values of integer power series

One step of the chain in `FigureEightResurgence.lean`.



Archimedean step: T3 evals_G
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open ConvergentSeries Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The two solutions of the `q`-difference equation as values of integer power series**, at `x = κ^{k−1}`. -/
theorem evals_G {κ : ℂ} (h0 : κ ≠ 0) (hκ : ‖κ‖ ≤ 1 / 8) (k : ℕ) :
    (∃ M : ℝ, Evals (1 / 8) κ (toC (QCalculus.FigureEightStokesQSeries.G ℤ 0 k)) M (gA κ (κ ^ k * κ⁻¹))) ∧
    ∃ M : ℝ, Evals (1 / 8) κ (toC (QCalculus.FigureEightStokesQSeries.G ℤ 1 k)) M
      ((2 * ((k : ℂ) - 1) + E1 κ) * gA κ (κ ^ k * κ⁻¹) + 2 * gB κ (κ ^ k * κ⁻¹)) := by
  have h1 : ‖κ‖ < 1 := hκ.trans_lt (by norm_num)
  have ex : ∀ n, κ ^ QCalculus.FigureEightStokesQSeries.expo k n = κ ^ (n * (n + 1) / 2) * (κ ^ k * κ⁻¹) ^ n :=
    fun n => by
      have e : n * (n + 1) / 2 = n * (n - 1) / 2 + n := by
        rcases n with _ | n
        · rfl
        · have : (n + 1) * (n + 1 + 1) = (n + 1) * (n + 1 - 1) + (n + 1) * 2 := by simp; ring
          rw [this, Nat.add_mul_div_right _ _ two_pos]
      rw [QCalculus.FigureEightStokesQSeries.expo, e, pow_add, pow_add, mul_pow, ← pow_mul, inv_pow]
      field_simp
  have v0 : ∀ n, (-1) ^ n * κ ^ QCalculus.FigureEightStokesQSeries.expo k n * (qPochFin κ κ n)⁻¹ ^ 2 =
      gCoef κ n * (κ ^ k * κ⁻¹) ^ n := fun n => by
    rw [ex, gCoef, div_eq_mul_inv, inv_pow]; ring
  have key : ∀ j : ℕ, ∃ M : ℝ, Evals (1 / 8) κ (toC (QCalculus.FigureEightStokesQSeries.G ℤ j k)) M
      (∑' n, (-1) ^ n * κ ^ QCalculus.FigureEightStokesQSeries.expo k n * (qPochFin κ κ n)⁻¹ ^ 2 *
        if j = 0 then 1 else 2 * ((k : ℂ) - 1) + E1 κ + 2 * harm κ n) := fun j => by
    obtain ⟨W, hW⟩ := evals_term (by norm_num) (by norm_num) hκ j k
    refine ⟨_, evals_tsum (by norm_num) hκ hW ?_ fun i => ?_⟩
    · have s1 := summable_geometric_of_lt_one (r := (8 / 49 : ℝ)) (by norm_num) (by norm_num)
      have s2 := summable_pow_mul_geometric_of_norm_lt_one 1 (r := (8 / 49 : ℝ)) (by norm_num)
      refine ((s1.mul_left (8 * |W|)).add (s2.mul_left (8 * (32 / 7)))).of_norm_bounded fun n => ?_
      have b : (1 / 8 : ℝ) ^ QCalculus.FigureEightStokesQSeries.expo k n ≤ 8 * (1 / 8) ^ n := by
        have := QCalculus.FigureEightStokesQSeries.le_expo k n
        have := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1 / 8) (by norm_num)
          (by omega : n ≤ QCalculus.FigureEightStokesQSeries.expo k n + 1)
        rw [pow_succ] at this
        linarith
      have c : ((1 - 1 / 8 : ℝ)⁻¹ ^ n) ^ 2 = (64 / 49) ^ n := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
      have d : (8 / 49 : ℝ) ^ n = (1 / 8) ^ n * (64 / 49) ^ n := by rw [← mul_pow]; norm_num
      have w : ‖W + n * (4 * (1 - 1 / 8 : ℝ)⁻¹)‖ ≤ |W| + n * (32 / 7) := by
        refine (norm_add_le _ _).trans ?_
        rw [Real.norm_eq_abs, Real.norm_of_nonneg (by positivity)]
        norm_num
      rw [norm_mul, Real.norm_of_nonneg (by positivity), c]
      refine (mul_le_mul (mul_le_mul_of_nonneg_right b (by positivity)) w (norm_nonneg _) (by positivity)).trans_eq ?_
      rw [d]; ring
    · have z := hasSum_sum_of_ne_finset_zero (L := SummationFilter.unconditional ℕ)
        (f := fun n => PowerSeries.coeff i (toC (QCalculus.FigureEightStokesQSeries.term ℤ j k n)))
        (s := Finset.range (i + 2)) fun n hn => by
          simp only [toC, PowerSeries.coeff_map]
          rw [QCalculus.FigureEightStokesQSeries.coeff_term_eq_zero ℤ j k n i
            (by simpa using hn), map_zero]
      convert z using 1
      simp only [toC, PowerSeries.coeff_map]
      rw [QCalculus.FigureEightStokesQSeries.coeff_G_eq_sum_of_le ℤ j k i _ le_rfl, map_sum, map_sum]
  obtain ⟨sA, sB⟩ := summable_g h0 h1 (κ ^ k * κ⁻¹)
  refine ⟨?_, ?_⟩
  · obtain ⟨M, hM⟩ := key 0
    refine ⟨M, ?_⟩
    convert hM using 1
    rw [gA]
    exact tsum_congr fun n => by rw [v0, if_pos rfl, mul_one]
  · obtain ⟨M, hM⟩ := key 1
    refine ⟨M, ?_⟩
    convert hM using 1
    have := ((sA.hasSum.mul_left (2 * ((k : ℂ) - 1) + E1 κ)).add (sB.hasSum.mul_left 2)).tsum_eq
    rw [gA, gB, ← this]
    exact tsum_congr fun n => by rw [v0, if_neg one_ne_zero]; ring


end QOU.QCalculus.FigureEightResurgence
