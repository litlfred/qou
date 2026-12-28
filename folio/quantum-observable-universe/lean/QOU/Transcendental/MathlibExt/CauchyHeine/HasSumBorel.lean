import Mathlib.MeasureTheory.Integral.DominatedConvergence
import QOU.Transcendental.MathlibExt.CauchyHeine.IntegrableMoment

/-!
# The Borel transform of a series of moments

One step of the chain in `CauchyHeine.lean`.

Let `c n = ∫ w vⁿ⁺¹`. If `‖w‖ e^{A ‖v‖}` is integrable, the Borel transform `∑ c (n+1) ζⁿ / n!` of the
series `∑ c n τⁿ` converges for `‖ζ‖ < A`, to `∫ w v² e^{ζ v}`.

*Why.* Expand the exponential under the integral.

Archimedean step: T3 hasSum_borel
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory

/-- **The Borel transform of a series of moments** converges on the disc of radius `A`. -/
theorem hasSum_borel {X : Type*} [MeasurableSpace X] {μ : Measure X} {w v : X → ℂ} {A : ℝ}
    (hw : AEStronglyMeasurable w μ) (hv : AEStronglyMeasurable v μ)
    (h : Integrable (fun x => ‖w x‖ * Real.exp (A * ‖v x‖)) μ) {ζ : ℂ} (hζ : ‖ζ‖ < A) :
    HasSum (fun n : ℕ => (∫ x, w x * v x ^ (n + 2) ∂μ) * (ζ ^ n / n.factorial))
      (∫ x, w x * (v x ^ 2 * exp (ζ * v x)) ∂μ) := by
  have key : HasSum (fun n : ℕ => ∫ x, w x * (v x ^ 2 * ((ζ * v x) ^ n / n.factorial)) ∂μ)
      (∫ x, w x * (v x ^ 2 * exp (ζ * v x)) ∂μ) := by
    refine hasSum_integral_of_dominated_convergence
      (fun n x => ‖w x‖ * (‖v x‖ ^ 2 * ((‖ζ‖ * ‖v x‖) ^ n / n.factorial))) (fun n => ?_)
      (fun n => Filter.Eventually.of_forall fun x => le_of_eq (by simp [norm_pow]))
      (Filter.Eventually.of_forall fun x => ?_) ?_ (Filter.Eventually.of_forall fun x => ?_)
    · simp only [div_eq_mul_inv]
      exact hw.mul ((hv.pow 2).mul (((hv.const_mul ζ).pow n).mul_const _))
    · exact ((Real.summable_pow_div_factorial _).mul_left _).mul_left _
    · refine (integrable_moment hw hv h hζ 2).congr (Filter.Eventually.of_forall fun x => ?_)
      simp only [tsum_mul_left]
      rw [Real.exp_eq_exp_ℝ, NormedSpace.exp_eq_tsum_div]
    · have := NormedSpace.expSeries_div_hasSum_exp ℂ (ζ * v x)
      rw [← exp_eq_exp_ℂ] at this
      exact (this.mul_left _).mul_left _
  convert key using 1
  funext n
  rw [← integral_mul_const]
  exact integral_congr_ae (Filter.Eventually.of_forall fun x => by ring)

end Complex.CauchyHeine
