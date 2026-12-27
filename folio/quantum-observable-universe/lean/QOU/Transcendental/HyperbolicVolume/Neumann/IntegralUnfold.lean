import Mathlib.MeasureTheory.Group.FundamentalDomain
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# The integral of the sum of the translates over a fundamental domain

If `F` is the sum of the translates of an integrable function `f` under a countable group, then the integral of `F` over a fundamental
domain is the integral of `f` over the whole space.

Archimedean step: T3 integral_eq_setIntegral_of_hasSum
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory

/-- **Unfolding.** -/
theorem integral_eq_setIntegral_of_hasSum {G α E : Type*} [Group G] [Countable G] [MulAction G α] [MeasurableSpace α]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {μ : Measure α} [MeasurableSpace G] [MeasurableSMul G α] [SMulInvariantMeasure G α μ]
    {D : Set α} (h : IsFundamentalDomain G D μ) {f F : α → E} (hf : Integrable f μ)
    (hF : ∀ᵐ x ∂(μ.restrict D), HasSum (fun g : G => f (g⁻¹ • x)) (F x)) : ∫ x, f x ∂μ = ∫ x in D, F x ∂μ := by
  rw [h.integral_eq_tsum' f hf, ← integral_tsum]
  · exact integral_congr_ae (hF.mono fun x hx => hx.tsum_eq)
  · exact fun g => ((measurePreserving_smul g⁻¹ μ).integrable_comp_emb (measurableEmbedding_const_smul _) |>.2 hf).aestronglyMeasurable.restrict
  · rw [← h.lintegral_eq_tsum' fun x => ‖f x‖ₑ]
    exact hf.2.ne

end QOU.HyperbolicVolume.Neumann
