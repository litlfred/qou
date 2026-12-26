import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 72 of 111: `second_order_zero`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 second_order_zero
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

/-- a solution of `w_{m+2} - 2 w_{m+1} + w_m = q^{m+2} w_{m+2}` that tends to `0` is `0` -/
theorem second_order_zero (hq : ‖q‖ < 1) {w : ℕ → ℂ}
    (hrec : ∀ m, w (m + 2) - 2 * w (m + 1) + w m = q ^ (m + 2) * w (m + 2))
    (h0 : Tendsto w atTop (𝓝 0)) : ∀ m, w m = 0 := by
  have hb := norm_nonneg q
  have h1 : 0 < 1 - ‖q‖ := by linarith
  obtain ⟨m0, hm0⟩ := exists_pow_lt_of_lt_one (show 0 < (1 - ‖q‖) ^ 2 / 2 by positivity) hq
  have half : ∀ S : ℝ, 0 ≤ S → (∀ i, ‖w (m0 + i)‖ ≤ S) → ∀ i, ‖w (m0 + i)‖ ≤ S / 2 := by
    intro S hS hw i
    have t0 : Tendsto (fun i => w (m0 + i)) atTop (𝓝 0) := by
      simpa [add_comm] using (tendsto_add_atTop_iff_nat m0).2 h0
    have t1 : Tendsto (fun i => w (m0 + i) - w (m0 + i + 1)) atTop (𝓝 0) := by
      simpa [add_assoc] using t0.sub ((tendsto_add_atTop_iff_nat 1).2 t0)
    have d1 : ∀ i, ‖w (m0 + i) - w (m0 + i + 1)‖ ≤ S * ‖q‖ ^ m0 / (1 - ‖q‖) * ‖q‖ ^ i := by
      intro i
      have := dist_le_of_le_geometric_of_tendsto ‖q‖ (S * ‖q‖ ^ m0) hq (fun n => ?_) t1 i
      · rw [dist_zero_right] at this
        refine this.trans (le_of_eq (by ring))
      · rw [dist_eq_norm]
        have e : w (m0 + n) - w (m0 + n + 1) - (w (m0 + (n + 1)) - w (m0 + (n + 1) + 1)) =
            q ^ (m0 + n + 2) * w (m0 + (n + 2)) := by
          have := hrec (m0 + n)
          rw [show m0 + (n + 1) = m0 + n + 1 by ring, show m0 + (n + 2) = m0 + n + 2 by ring]
          linear_combination this
        rw [e, norm_mul, norm_pow, mul_comm]
        calc _ ≤ S * ‖q‖ ^ (m0 + n) := mul_le_mul (hw _)
              (pow_le_pow_of_le_one hb hq.le (by omega)) (by positivity) hS
          _ = _ := by rw [pow_add]; ring
    have := dist_le_of_le_geometric_of_tendsto ‖q‖ _ hq (fun n => by rw [dist_eq_norm]; exact d1 n) t0 i
    rw [dist_zero_right] at this
    refine this.trans ?_
    have h2 : ‖q‖ ^ i ≤ 1 := pow_le_one₀ hb hq.le
    rw [div_mul_eq_mul_div, div_div, ← pow_two, div_le_iff₀ (by positivity)]
    have h3 : ‖q‖ ^ m0 * ‖q‖ ^ i ≤ (1 - ‖q‖) ^ 2 / 2 :=
      (mul_le_of_le_one_right (by positivity) h2).trans hm0.le
    calc _ = S * (‖q‖ ^ m0 * ‖q‖ ^ i) := by ring
      _ ≤ S * ((1 - ‖q‖) ^ 2 / 2) := mul_le_mul_of_nonneg_left h3 hS
      _ = _ := by ring
  obtain ⟨S, hS⟩ := h0.norm.bddAbove_range
  have hS0 : 0 ≤ S := (norm_nonneg _).trans (hS ⟨0, rfl⟩)
  have hN : ∀ kernelSeries : ℕ, ∀ i, ‖w (m0 + i)‖ ≤ S * (1 / 2) ^ kernelSeries := by
    intro kernelSeries
    induction kernelSeries with
    | zero => intro i; simpa using hS ⟨m0 + i, rfl⟩
    | succ kernelSeries ih => intro i; refine (half _ (by positivity) ih i).trans (le_of_eq (by ring))
  have hz : ∀ i, w (m0 + i) = 0 := fun i => by
    have t : Tendsto (fun kernelSeries : ℕ => S * (1 / 2 : ℝ) ^ kernelSeries) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num : (1/2 : ℝ) < 1)).const_mul S
    exact norm_le_zero_iff.1 (ge_of_tendsto' t fun kernelSeries => hN kernelSeries i)
  have down : ∀ n m, m + n = m0 → w m = 0 ∧ w (m + 1) = 0 := by
    intro n
    induction n with
    | zero => intro m hm; subst hm; exact ⟨hz 0, hz 1⟩
    | succ n ih =>
      intro m hm
      have h := ih (m + 1) (by omega)
      have r := hrec m
      rw [show m + 2 = m + 1 + 1 by ring, h.1, h.2] at r
      exact ⟨by simpa using r, h.1⟩
  intro m
  rcases le_total m m0 with h | h
  · exact (down (m0 - m) m (by omega)).1
  · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le h; exact hz i

end QOU.QCalculus.GaroufalidisWheelerConnection
