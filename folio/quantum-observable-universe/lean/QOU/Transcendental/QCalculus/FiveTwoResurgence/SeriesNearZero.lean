import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.Basic

/-!
# Values of integer power series near zero

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 series_near_zero
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology

/-- **A power series that converges at one point `κ₀ ≠ 0`** differs from its constant term by at most a multiple of `|κ|` for
`|κ| ≤ |κ₀|/2`, and converges absolutely there. -/
theorem series_near_zero {a : ℕ → ℂ} {κ₀ : ℂ} (h0 : κ₀ ≠ 0) (hs : Summable fun n => a n * κ₀ ^ n) :
    ∃ C : ℝ, 0 ≤ C ∧ (Summable fun n => ‖a n‖ * (‖κ₀‖ / 2) ^ n) ∧
      ∀ κ : ℂ, ‖κ‖ ≤ ‖κ₀‖ / 2 → ∀ v, HasSum (fun n => a n * κ ^ n) v → ‖v - a 0‖ ≤ C * ‖κ‖ := by
  have p : 0 < ‖κ₀‖ := norm_pos_iff.2 h0
  obtain ⟨M, hM⟩ : ∃ M, ∀ n, ‖a n * κ₀ ^ n‖ ≤ M := by
    obtain ⟨M, hM⟩ := (hs.tendsto_atTop_zero.norm).bddAbove_range
    exact ⟨M, fun n => hM ⟨n, rfl⟩⟩
  have M0 : 0 ≤ M := (norm_nonneg _).trans (hM 0)
  have hM' : ∀ n, ‖a n‖ * ‖κ₀‖ ^ n ≤ M := fun n => by rw [← norm_pow, ← norm_mul]; exact hM n
  have g : HasSum (fun n : ℕ => (1 / 2 : ℝ) ^ n) 2 := by
    convert hasSum_geometric_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num) using 1; norm_num
  refine ⟨2 * M / ‖κ₀‖, by positivity, ?_, fun κ hκ v hv => ?_⟩
  · refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_) (g.summable.mul_left M)
    rw [div_eq_mul_one_div, mul_pow, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right (hM' n) (by positivity)
  · have h := (hasSum_nat_add_iff' 1).2 hv
    rw [Finset.sum_range_one, pow_zero, mul_one] at h
    rw [← h.tsum_eq]
    refine (tsum_of_norm_bounded (g.mul_left (M / ‖κ₀‖ * ‖κ‖)) fun n => ?_).trans (le_of_eq (by ring))
    rw [norm_mul, norm_pow, pow_succ]
    calc ‖a (n + 1)‖ * (‖κ‖ ^ n * ‖κ‖) ≤ ‖a (n + 1)‖ * ((‖κ₀‖ / 2) ^ n * ‖κ‖) := by gcongr
      _ = ‖a (n + 1)‖ * ‖κ₀‖ ^ (n + 1) * (1 / ‖κ₀‖ * ‖κ‖ * (1 / 2) ^ n) := by
          rw [div_eq_mul_one_div ‖κ₀‖, mul_pow, pow_succ ‖κ₀‖]; field_simp
      _ ≤ M * (1 / ‖κ₀‖ * ‖κ‖ * (1 / 2) ^ n) := by gcongr; exact hM' _
      _ = _ := by ring

end QOU.QCalculus.FiveTwoResurgence
