import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TailPochStep
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TailPochTendsto
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TailPochBound

/-!
# `GaroufalidisWheelerConnection`, step 61 of 109: `eps_bound`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 eps_bound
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

/-- `1 − (q^{n+1};q)_∞` decays geometrically. -/
theorem eps_bound (hq : ‖q‖ < 1) : ∃ K : ℝ, 0 ≤ K ∧ ∀ n, ‖1 - tailPoch q n‖ ≤ K * ‖q‖ ^ n := by
  obtain ⟨K, h0, hK⟩ := tailPoch_bound hq
  have h1 : 0 < 1 - ‖q‖ := by linarith
  refine ⟨K / (1 - ‖q‖), by positivity, fun n => ?_⟩
  have key : ∀ m, ‖tailPoch q (n + m) - tailPoch q n‖ ≤ K / (1 - ‖q‖) * ‖q‖ ^ n * (1 - ‖q‖ ^ m) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      have e : tailPoch q (n + (m + 1)) - tailPoch q n = (tailPoch q (n + m) - tailPoch q n) + q ^ (n + m + 1) * tailPoch q (n + m + 1) := by
        rw [← add_assoc]; linear_combination tailPoch_step hq (n + m)
      have b : ‖q ^ (n + m + 1) * tailPoch q (n + m + 1)‖ ≤ ‖q‖ ^ (n + m) * K := by
        rw [norm_mul, norm_pow]
        exact mul_le_mul (pow_le_pow_of_le_one (norm_nonneg _) hq.le (Nat.le_succ _)) (hK _)
          (norm_nonneg _) (by positivity)
      have c : ‖q‖ ^ (n + m) * K = K / (1 - ‖q‖) * ‖q‖ ^ n * (‖q‖ ^ m - ‖q‖ ^ (m + 1)) := by
        rw [div_mul_eq_mul_div, div_mul_eq_mul_div, eq_div_iff h1.ne']; ring
      rw [e]
      calc _ ≤ _ := norm_add_le _ _
        _ ≤ K / (1 - ‖q‖) * ‖q‖ ^ n * (1 - ‖q‖ ^ m) + ‖q‖ ^ (n + m) * K := add_le_add ih b
        _ = _ := by rw [c]; ring
  have ht : Tendsto (fun m => ‖tailPoch q (n + m) - tailPoch q n‖) atTop (𝓝 ‖1 - tailPoch q n‖) := by
    have := (tendsto_add_atTop_iff_nat n).2 (tailPoch_tendsto hq)
    simp only [add_comm _ n] at this
    exact (this.sub_const _).norm
  refine le_of_tendsto' ht fun m => (key m).trans ?_
  exact mul_le_of_le_one_right (by positivity) (by linarith [pow_nonneg (norm_nonneg q) m])

end QOU.QCalculus.GaroufalidisWheelerConnection
