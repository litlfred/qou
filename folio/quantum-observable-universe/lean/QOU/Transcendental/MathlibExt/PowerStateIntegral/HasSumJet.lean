import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2Le
import Mathlib.Analysis.Complex.LocallyUniformLimit

/-!
# Taylor coefficients of a sum of holomorphic functions

One step of `PowerStateIntegral.lean`.

A series of holomorphic functions with a summable bound may be differentiated term by term.

Archimedean step: T3 hasSum_jet
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The first two Taylor coefficients of a sum are the sums of the coefficients, which are again bounded by the
majorant. -/
theorem hasSum_jet {f : ℕ → ℂ → ℂ} {u : ℕ → ℝ} {δ : ℝ} (h0 : 0 < δ) (hu : Summable u)
    (hf : ∀ m, DifferentiableOn ℂ (f m) (Metric.ball 0 δ)) (hb : ∀ m, ∀ s ∈ Metric.ball (0 : ℂ) δ, ‖f m s‖ ≤ u m) :
    HasSum (fun m => deriv (f m) 0) (deriv (fun s => ∑' m, f m s) 0) ∧
      HasSum (fun m => coef2 (f m)) (coef2 fun s => ∑' m, f m s) ∧
      ∀ m, ‖deriv (f m) 0‖ ≤ 2 * u m / δ ∧ ‖coef2 (f m)‖ ≤ 8 * u m / δ ^ 2 := by
  have d2 : 0 < δ / 2 := by linarith
  have sub : ∀ z ∈ Metric.ball (0 : ℂ) (δ / 2), Metric.closedBall z (δ / 2) ⊆ Metric.ball 0 δ := by
    intro z hz w hw
    rw [Metric.mem_ball] at hz ⊢
    rw [Metric.mem_closedBall] at hw
    linarith [dist_triangle w z 0]
  have b1 : ∀ m, ∀ z ∈ Metric.ball (0 : ℂ) (δ / 2), ‖deriv (f m) z‖ ≤ 2 * u m / δ := fun m z hz => by
    refine (norm_deriv_le_of_forall_mem_sphere_norm_le d2 (DifferentiableOn.diffContOnCl
      ((hf m).mono (Metric.closure_ball_subset_closedBall.trans (sub z hz))))
        fun w hw => hb m w (sub z hz (Metric.sphere_subset_closedBall hw))).trans_eq ?_
    field_simp
  have s1 : ∀ z ∈ Metric.ball (0 : ℂ) δ, HasSum (fun m => deriv (f m) z) (deriv (fun s => ∑' m, f m s) z) :=
    fun z hz => hasSum_deriv_of_summable_norm hu hf Metric.isOpen_ball hb hz
  have ssub : Metric.ball (0 : ℂ) (δ / 2) ⊆ Metric.ball 0 δ := Metric.ball_subset_ball (by linarith)
  have s2 := hasSum_deriv_of_summable_norm (F := fun m => deriv (f m)) ((hu.mul_left 2).div_const δ)
    (fun m => ((hf m).deriv Metric.isOpen_ball).mono ssub) Metric.isOpen_ball b1 (Metric.mem_ball_self d2)
  have e : (fun z => ∑' m, deriv (f m) z) =ᶠ[𝓝 0] deriv fun s => ∑' m, f m s := by
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) h0] with z hz using (s1 z hz).tsum_eq
  rw [e.deriv_eq] at s2
  exact ⟨s1 0 (Metric.mem_ball_self h0), s2.div_const 2, fun m =>
    ⟨b1 m 0 (Metric.mem_ball_self d2), coef2_le h0 (hf m) (hb m)⟩⟩

end Complex.Faddeev
