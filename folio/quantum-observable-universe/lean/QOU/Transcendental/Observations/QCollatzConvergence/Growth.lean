import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Tactic.Positivity

/-!
# Growth of a `q`-Collatz orbit near `q = -1`

One step divides by `[2]_q`, which vanishes at `q = -1`. On the circle `|q + 1| = 1/2` a step grows by a
factor of at most `8`, and the maximum principle carries the bound to the disc.

Archimedean step: T3 `growth`.
-/

open Complex Filter Topology

namespace QOU.Transcendental.Observations.QCollatz

/-- Growth near `q = -1`, by the maximum principle. -/
theorem growth (F : ℕ → ℂ → ℂ) (hF : ∀ j, Differentiable ℂ (F j)) (w : ℕ → Bool) {S : ℂ → ℂ}
    (hS : Differentiable ℂ S)
    (h : ∀ j q, if w j then (q + 1) * F (j + 1) q = (q ^ 2 + q + 1) * F j q + S q
      else (q + 1) * F (j + 1) q = F j q) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ j, ∀ q ∈ Metric.closedBall (-1 : ℂ) (1 / 2), ‖F j q‖ ≤ K * 8 ^ j := by
  have hc := isCompact_closedBall (-1 : ℂ) (1 / 2)
  obtain ⟨K1, h1⟩ := hc.exists_bound_of_continuousOn (hF 0).continuous.continuousOn
  obtain ⟨K2, h2⟩ := hc.exists_bound_of_continuousOn hS.continuous.continuousOn
  have hm : (-1 : ℂ) ∈ Metric.closedBall (-1 : ℂ) (1 / 2) := by simp
  have k1 := (norm_nonneg _).trans (h1 _ hm)
  have k2 := (norm_nonneg _).trans (h2 _ hm)
  refine ⟨K1 + K2, by linarith, fun j => ?_⟩
  induction j with
  | zero => intro q hq; simpa using (h1 q hq).trans (by linarith)
  | succ j ih =>
    intro q hq
    refine Complex.norm_le_of_forall_mem_frontier_norm_le (U := Metric.ball (-1 : ℂ) (1 / 2))
      Metric.isBounded_ball (hF (j + 1)).diffContOnCl (fun z hz => ?_)
      (by rwa [closure_ball _ (by norm_num)])
    rw [frontier_ball _ (by norm_num)] at hz
    have hz' : ‖z + 1‖ = 1 / 2 := by simpa [dist_eq_norm] using hz
    have hzb := Metric.sphere_subset_closedBall hz
    have i1 := ih z hzb
    have i2 := h2 z hzb
    have h8 : (1 : ℝ) ≤ 8 ^ j := one_le_pow₀ (by norm_num)
    have i3 : ‖z ^ 2 + z + 1‖ ≤ 7 / 4 := by
      have e : z ^ 2 + z + 1 = (z + 1) ^ 2 - (z + 1) + 1 := by ring
      rw [e]
      calc _ ≤ ‖(z + 1) ^ 2‖ + ‖z + 1‖ + ‖(1 : ℂ)‖ :=
            (norm_add_le _ _).trans (by gcongr; exact norm_sub_le _ _)
        _ = 7 / 4 := by rw [norm_pow, hz', norm_one]; norm_num
    have hK : 0 ≤ (K1 + K2) * 8 ^ j := by positivity
    have hK2 : K2 ≤ (K1 + K2) * 8 ^ j := by nlinarith
    have key : ‖z + 1‖ * ‖F (j + 1) z‖ ≤ 7 / 4 * ((K1 + K2) * 8 ^ j) + K2 := by
      have := h j z
      cases hw : w j <;> simp only [hw, ite_true, ite_false, Bool.false_eq_true] at this
      · rw [← norm_mul, this]; linarith
      · rw [← norm_mul, this]
        refine (norm_add_le _ _).trans (add_le_add ?_ i2)
        rw [norm_mul]; exact mul_le_mul i3 i1 (norm_nonneg _) (by norm_num)
    rw [hz'] at key
    rw [pow_succ]; nlinarith

end QOU.Transcendental.Observations.QCollatz
