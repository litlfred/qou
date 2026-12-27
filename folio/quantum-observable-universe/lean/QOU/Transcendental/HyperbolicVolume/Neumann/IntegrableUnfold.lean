import Mathlib.MeasureTheory.Group.FundamentalDomain

/-!
# Unfolding an integral over a fundamental domain: integrability

If `f` is integrable, then the sum of its translates is integrable over a fundamental domain.

Archimedean step: T3 integrableOn_of_hasSum
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory

/-- **The sum of the translates of an integrable function is integrable over a fundamental domain.** -/
theorem integrableOn_of_hasSum {G α E : Type*} [Group G] [Countable G] [MulAction G α] [MeasurableSpace α]
    [NormedAddCommGroup E] {μ : Measure α} [MeasurableSpace G] [MeasurableSMul G α] [SMulInvariantMeasure G α μ]
    {D : Set α} (h : IsFundamentalDomain G D μ) {f F : α → E} (hf : Integrable f μ)
    (hF : ∀ᵐ x ∂(μ.restrict D), HasSum (fun g : G => f (g⁻¹ • x)) (F x)) : IntegrableOn F D μ := by
  have hm : ∀ g : G, AEStronglyMeasurable (fun x => f (g⁻¹ • x)) (μ.restrict D) := fun g =>
    ((measurePreserving_smul g⁻¹ μ).integrable_comp_emb (measurableEmbedding_const_smul _) |>.2 hf).aestronglyMeasurable.restrict
  refine ⟨aestronglyMeasurable_of_tendsto_ae Filter.atTop (f := fun s : Finset G => fun x => ∑ g ∈ s, f (g⁻¹ • x))
    (fun s => Finset.aestronglyMeasurable_fun_sum s fun g _ => hm g) hF, ?_⟩
  refine lt_of_le_of_lt (lintegral_mono_ae (g := fun x => ∑' g : G, ‖f (g⁻¹ • x)‖ₑ) (hF.mono fun x hx => ?_)) ?_
  · rw [← hx.tsum_eq]; exact enorm_tsum_le_tsum_enorm
  · rw [lintegral_tsum fun g => (hm g).enorm, ← h.lintegral_eq_tsum' fun x => ‖f x‖ₑ]
    exact hf.2

end QOU.HyperbolicVolume.Neumann
