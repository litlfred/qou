import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EpsBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableNpow

/-!
# `GaroufalidisWheelerConnection`, step 63 of 109: `sum_eps`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 sum_eps
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

variable {q : ℂ}

/-- `Σ_n (1 − (q^{n+1};q)_∞)` is the Lambert series. -/
theorem sum_eps (hq : ‖q‖ < 1) : HasSum (fun n => 1 - tailPoch q n) (lambertSum q) := by
  obtain ⟨K, h0, hK⟩ := tailPoch_bound hq
  obtain ⟨K', h0', hK'⟩ := eps_bound hq
  have hb : ∀ j n : ℕ, ‖(n : ℂ) * (q ^ (j + 1)) ^ n * tailPoch q n‖ ≤ ((n : ℝ) + 1) * ‖q‖ ^ n * K := by
    intro j n
    rw [norm_mul, norm_mul, Complex.norm_natCast, ← pow_mul, norm_pow]
    refine mul_le_mul (mul_le_mul (by linarith) (pow_le_pow_of_le_one (norm_nonneg _) hq.le ?_)
      (by positivity) (by positivity)) (hK n) (norm_nonneg _) (by positivity)
    nlinarith
  have hb' : ∀ j n : ℕ, ‖(q ^ (j + 1)) ^ n * tailPoch q n‖ ≤ ((n : ℝ) + 1) * ‖q‖ ^ n * K := by
    intro j n
    rw [norm_mul, ← pow_mul, norm_pow]
    refine mul_le_mul ?_ (hK n) (norm_nonneg _) (by positivity)
    have : ‖q‖ ^ ((j + 1) * n) ≤ ‖q‖ ^ n := pow_le_pow_of_le_one (norm_nonneg _) hq.le (by nlinarith)
    have h2 := pow_nonneg (norm_nonneg q) n
    nlinarith [(Nat.cast_nonneg n : (0:ℝ) ≤ n)]
  have hS := (summable_npow hq).mul_right K
  have sN : ∀ j, Summable fun n : ℕ => (n : ℂ) * (q ^ (j + 1)) ^ n * tailPoch q n := fun j =>
    Summable.of_norm_bounded hS (hb j)
  have sP : ∀ j, Summable fun n : ℕ => (q ^ (j + 1)) ^ n * tailPoch q n := fun j =>
    Summable.of_norm_bounded hS (hb' j)
  set Nn : ℕ → ℂ := fun j => ∑' n : ℕ, (n : ℂ) * (q ^ (j + 1)) ^ n * tailPoch q n with hNn
  set Pp : ℕ → ℂ := fun j => ∑' n : ℕ, (q ^ (j + 1)) ^ n * tailPoch q n with hPp
  have rP : ∀ j, Pp (j + 1) = (1 - q ^ (j + 1)) * Pp j := by
    intro j
    have e1 := (sP j).tsum_eq_zero_add
    have e2 := (sP (j + 1)).tsum_eq_zero_add
    have e3 : ∑' n : ℕ, (q ^ (j + 1)) ^ (n + 1) * tailPoch q (n + 1) =
        q ^ (j + 1) * Pp j + ∑' n : ℕ, (q ^ (j + 1 + 1)) ^ (n + 1) * tailPoch q (n + 1) := by
      simp only [hPp]
      rw [← tsum_mul_left, ← ((sP j).mul_left _).tsum_add ((summable_nat_add_iff 1).2 (sP (j + 1)))]
      refine tsum_congr fun n => ?_
      linear_combination (q ^ (j + 1)) ^ (n + 1) * tailPoch_step hq n
    simp only [pow_zero, one_mul] at e1 e2
    change Pp j = _ at e1; change Pp (j + 1) = _ at e2
    linear_combination e2 - e1 - e3
  have rN : ∀ j, Nn (j + 1) = (1 - q ^ (j + 1)) * Nn j - q ^ (j + 1) * Pp j := by
    intro j
    have e1 := (sN j).tsum_eq_zero_add
    have e2 := (sN (j + 1)).tsum_eq_zero_add
    have e3 : ∑' n : ℕ, ((n + 1 : ℕ) : ℂ) * (q ^ (j + 1)) ^ (n + 1) * tailPoch q (n + 1) =
        q ^ (j + 1) * Nn j + q ^ (j + 1) * Pp j +
          ∑' n : ℕ, ((n + 1 : ℕ) : ℂ) * (q ^ (j + 1 + 1)) ^ (n + 1) * tailPoch q (n + 1) := by
      simp only [hPp, hNn]
      rw [← tsum_mul_left, ← tsum_mul_left, ← ((sN j).mul_left _).tsum_add ((sP j).mul_left _),
        ← (((sN j).mul_left _).add ((sP j).mul_left _)).tsum_add ((summable_nat_add_iff 1).2 (sN (j + 1)))]
      refine tsum_congr fun n => ?_
      push_cast
      linear_combination ((n : ℂ) + 1) * (q ^ (j + 1)) ^ (n + 1) * tailPoch_step hq n
    simp only [Nat.cast_zero, zero_mul, zero_add] at e1 e2
    change Nn j = _ at e1; change Nn (j + 1) = _ at e2
    linear_combination e2 - e1 - e3
  have hpow : ∀ n : ℕ, Tendsto (fun j : ℕ => (q ^ (j + 1)) ^ (n + 1)) atTop (𝓝 0) := fun n => by
    have := ((tendsto_add_atTop_iff_nat 1).2 (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq)).pow (n + 1)
    simpa using this
  have tN : Tendsto Nn atTop (𝓝 0) := by
    rw [show (0 : ℂ) = ∑' n : ℕ, (0 : ℂ) by simp]
    refine tendsto_tsum_of_dominated_convergence hS (fun n => ?_) (Eventually.of_forall fun j n => hb j n)
    rcases n with _ | n
    · simp
    · simpa using ((hpow n).const_mul ((n + 1 : ℕ) : ℂ)).mul_const (tailPoch q (n + 1))
  have tP : Tendsto Pp atTop (𝓝 (tailPoch q 0)) := by
    rw [show tailPoch q 0 = ∑' n : ℕ, if n = 0 then tailPoch q 0 else 0 by rw [tsum_ite_eq]]
    refine tendsto_tsum_of_dominated_convergence hS (fun n => ?_) (Eventually.of_forall fun j n => hb' j n)
    rcases n with _ | n
    · simp
    · simpa using (hpow n).mul_const (tailPoch q (n + 1))
  have hp0 : tailPoch q 0 ≠ 0 := mul_ne_zero (pochInf_ne_zero hq hq) (inv_ne_zero (qPoch_ne_zero hq 0))
  have hP0 : ∀ j, Pp j ≠ 0 := by
    intro j h
    have : ∀ m, Pp (j + m) = 0 := fun m => by
      induction m with
      | zero => exact h
      | succ m ih => rw [← add_assoc, rP, ih, mul_zero]
    have t2 := (tendsto_add_atTop_iff_nat j).2 tP
    simp only [add_comm _ j, this] at t2
    exact hp0 (tendsto_nhds_unique t2 tendsto_const_nhds)
  have hx := one_sub_pow_ne_zero hq
  have tele : ∀ j, q ^ (j + 1) / (1 - q ^ (j + 1)) = Nn j / Pp j - Nn (j + 1) / Pp (j + 1) := by
    intro j
    rw [rP, rN, sub_div, mul_div_mul_left _ _ (hx j), mul_div_mul_right _ _ (hP0 j)]; ring
  have hlam : lambertSum q = Nn 0 / Pp 0 := by
    have sl : Summable fun j : ℕ => q ^ (j + 1) / (1 - q ^ (j + 1)) := by
      have h1 : 0 < 1 - ‖q‖ := by linarith
      refine Summable.of_norm_bounded ((summable_geometric_of_lt_one (norm_nonneg q) hq).mul_right (1 - ‖q‖)⁻¹) fun j => ?_
      rw [norm_div, norm_pow, div_eq_mul_inv]
      have h2 : 1 - ‖q‖ ≤ ‖1 - q ^ (j + 1)‖ := by
        have := norm_sub_norm_le (1 : ℂ) (q ^ (j + 1))
        rw [norm_one, norm_pow] at this
        have h3 : ‖q‖ ^ (j + 1) ≤ ‖q‖ := pow_le_of_le_one (norm_nonneg _) hq.le (by omega)
        linarith
      exact mul_le_mul (pow_le_pow_of_le_one (norm_nonneg _) hq.le (Nat.le_succ _))
        (inv_anti₀ h1 h2) (by positivity) (by positivity)
    have h := sl.hasSum.tendsto_sum_nat
    simp only [tele, Finset.sum_range_sub'] at h
    have h2 : Tendsto (fun j => Nn 0 / Pp 0 - Nn j / Pp j) atTop (𝓝 (Nn 0 / Pp 0 - 0 / tailPoch q 0)) :=
      tendsto_const_nhds.sub (tN.div tP hp0)
    have := tendsto_nhds_unique h h2
    rw [zero_div, sub_zero] at this
    rw [← this, lambertSum]; exact tsum_congr tele
  have hP1 : Pp 0 = 1 := by
    have h := (sP 0).hasSum.tendsto_sum_nat
    have e : ∀ m, ∑ n ∈ range (m + 1), (q ^ (0 + 1)) ^ n * tailPoch q n = tailPoch q m := by
      intro m
      induction m with
      | zero => simp
      | succ m ih => rw [sum_range_succ, ih, zero_add, pow_one]; exact (tailPoch_step hq m).symm
    have h' := (tendsto_add_atTop_iff_nat 1).2 h
    simp only [e] at h'
    exact tendsto_nhds_unique h' (tailPoch_tendsto hq)
  have se : Summable fun n => 1 - tailPoch q n :=
    Summable.of_norm_bounded ((summable_geometric_of_lt_one (norm_nonneg q) hq).mul_left K') hK'
  have hN0 : ∑' n, (1 - tailPoch q n) = Nn 0 := by
    have h := (tendsto_add_atTop_iff_nat 1).2 (sN 0).hasSum.tendsto_sum_nat
    have e : ∀ m : ℕ, ∑ n ∈ range (m + 1), (n : ℂ) * (q ^ (0 + 1)) ^ n * tailPoch q n =
        ∑ n ∈ range m, (1 - tailPoch q n) - m * (1 - tailPoch q m) := by
      intro m
      induction m with
      | zero => simp
      | succ m ih =>
        rw [sum_range_succ, ih, sum_range_succ _ m, zero_add, pow_one]
        push_cast; linear_combination (-(m : ℂ) - 1) * tailPoch_step hq m
    simp only [e] at h
    have hz : Tendsto (fun m : ℕ => (m : ℂ) * (1 - tailPoch q m)) atTop (𝓝 0) := by
      have t := ((summable_npow hq).mul_right K').tendsto_atTop_zero
      refine squeeze_zero_norm (fun m => ?_) t
      rw [norm_mul, Complex.norm_natCast]
      calc (m : ℝ) * ‖1 - tailPoch q m‖ ≤ (m + 1) * (K' * ‖q‖ ^ m) := by
            gcongr; · linarith
            · exact hK' m
        _ = _ := by ring
    have h2 := se.hasSum.tendsto_sum_nat.sub hz
    rw [sub_zero] at h2
    exact tendsto_nhds_unique h2 h
  rw [hlam, hP1, div_one, ← hN0]; exact se.hasSum

end QOU.QCalculus.GaroufalidisWheelerConnection
