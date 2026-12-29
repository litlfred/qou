import QOU.StandardModel.WeightAxisExchange
import QOU.Transcendental.Confinement.RelabelMeanZero
import QOU.Transcendental.Confinement.SU3OverlapSusceptibility

set_option autoImplicit false

/-!
# The integer charge of `SU(3)` has mean zero

For the Wilson weight at every real `β`, every `L ≥ 1` and every mass parameter, `⟨Q⟩ = 0`
(`overlap_mean_zero`): exchanging two axes keeps the weight and Haar measure and changes the sign of
the charge. So `⟨Q²⟩` is the variance, and the bound of `SU3OverlapSusceptibility` is a bound on it.

Archimedean step: T3 `overlap_mean_zero`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Module QOU.StandardModel.TorusPlaquetteCharge QOU.StandardModel.WilsonAxisExchange
open QOU.Transcendental.Confinement.HeatBath

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **The mean of the integer charge is zero.** -/
theorem overlap_mean_zero (L : ℕ) [NeZero L] (m β : ℝ) :
    expect (torusWeight V L β) (overlapCharge L m) = 0 := by
  have hr : ∀ a : SU V, reTr V a⁻¹ = reTr V a := fun a => by
    let b := stdOrthonormalBasis ℂ V
    have h1 : op a⁻¹ = ContinuousLinearMap.adjoint (op a) := rfl
    change (LinearMap.trace ℂ V (op a⁻¹ : V →ₗ[ℂ] V)).re = (LinearMap.trace ℂ V (op a : V →ₗ[ℂ] V)).re
    rw [LinearMap.trace_eq_sum_inner _ b, LinearMap.trace_eq_sum_inner _ b, Complex.re_sum,
      Complex.re_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    change (inner ℂ (b i) (op a⁻¹ (b i))).re = (inner ℂ (b i) (op a (b i))).re
    rw [h1, ContinuousLinearMap.adjoint_inner_right, ← inner_conj_symm, Complex.conj_re]
  refine expect_eq_zero relabel _ _ (fun U => ?_) fun U => ?_
  · refine weight_relabel (f := wilson V β) (fun a => ?_) U
    change Real.exp (β / 3 * reTr V a⁻¹) = Real.exp (β / 3 * reTr V a)
    rw [hr]
  · exact charge_relabel m fun l => (op (U l) : V →ₗ[ℂ] V)

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
