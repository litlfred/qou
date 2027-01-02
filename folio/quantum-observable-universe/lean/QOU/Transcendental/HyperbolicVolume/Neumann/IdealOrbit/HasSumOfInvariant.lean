import Mathlib.MeasureTheory.Function.AEEqOfIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralUnfold

/-!
# A function with the right integral over every invariant set

Archimedean step: T3 ae_hasSum_of_setIntegral_invariant
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open scoped Pointwise
open MeasureTheory Set Filter

/-- **A function with the integral `d · μ(D ∩ B)` over every invariant set `B`** has the sum `d` over almost every orbit. Here `D` is a fundamental domain
of finite measure of a countable group. -/
theorem ae_hasSum_of_setIntegral_invariant {G α E : Type*} [Group G] [Countable G] [MulAction G α] [MeasurableSpace α]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {μ : Measure α} [MeasurableSpace G] [MeasurableSMul G α] [SMulInvariantMeasure G α μ]
    {D : Set α} (h : IsFundamentalDomain G D μ) (hD : μ D ≠ ⊤) {f : α → E} (hf : Integrable f μ) {d : E}
    (hB : ∀ B : Set α, MeasurableSet B → (∀ (g : G) x, g • x ∈ B ↔ x ∈ B) → ∫ x in B, f x ∂μ = (μ (D ∩ B)).toReal • d) :
    ∀ᵐ x ∂μ, HasSum (fun g : G => f (g • x)) d := by
  have hmp : ∀ g : G, MeasurePreserving (fun x : α => g • x) μ μ := fun g => measurePreserving_smul g μ
  -- the sum converges for almost every point of `D`
  have hs : ∀ᵐ x ∂(μ.restrict D), Summable fun g : G => f (g⁻¹ • x) := by
    have h1 := h.lintegral_eq_tsum' fun x => ‖f x‖ₑ
    have h2 : ∀ g : G, AEMeasurable (fun x => ‖f (g⁻¹ • x)‖ₑ) (μ.restrict D) := fun g =>
      (((hmp g⁻¹).integrable_comp_emb (measurableEmbedding_const_smul _)).2 hf).aestronglyMeasurable.enorm.restrict
    rw [← lintegral_tsum h2] at h1
    filter_upwards [ae_lt_top' (AEMeasurable.ennreal_tsum h2) (h1 ▸ hf.2.ne)] with x hx
    exact Summable.of_nnnorm (ENNReal.tsum_coe_ne_top_iff_summable.1 hx.ne)
  -- the sum over the orbits
  let F : α → E := fun x => ∑' g : G, f (g⁻¹ • x)
  have hF : ∀ᵐ x ∂(μ.restrict D), HasSum (fun g : G => f (g⁻¹ • x)) (F x) := hs.mono fun x hx => hx.hasSum
  have hFi : ∀ (γ : G) x, F (γ • x) = F x := fun γ x => by
    show ∑' g : G, f (g⁻¹ • γ • x) = ∑' g : G, f (g⁻¹ • x)
    rw [← (Equiv.mulLeft γ).tsum_eq]
    exact tsum_congr fun g => by rw [Equiv.coe_mulLeft, mul_inv_rev, mul_smul, inv_smul_smul]
  have hint : ∀ B : Set α, MeasurableSet B → (∀ (g : G) x, g • x ∈ B ↔ x ∈ B) → ∫ x in D ∩ B, F x ∂μ = (μ (D ∩ B)).toReal • d := fun B hBm hBi => by
    have h1 := integral_eq_setIntegral_of_hasSum h (f := B.indicator f) (F := B.indicator F) (hf.indicator hBm) (hF.mono fun x hx => by
      by_cases hxB : x ∈ B
      · rw [indicator_of_mem hxB]
        exact hx.congr_fun fun g => indicator_of_mem ((hBi _ _).2 hxB) f
      · rw [indicator_of_notMem hxB]
        exact hasSum_zero.congr_fun fun g => indicator_of_notMem (fun hg => hxB ((hBi _ _).1 hg)) f)
    rw [integral_indicator hBm, setIntegral_indicator hBm, hB B hBm hBi] at h1
    exact h1.symm
  -- the sum is integrable on `D`
  have hFint : Integrable F (μ.restrict D) := by
    have h1 := h.lintegral_eq_tsum' fun x => ‖f x‖ₑ
    have h2 : ∀ g : G, AEStronglyMeasurable (fun x => f (g⁻¹ • x)) (μ.restrict D) := fun g =>
      (((hmp g⁻¹).integrable_comp_emb (measurableEmbedding_const_smul _)).2 hf).aestronglyMeasurable.restrict
    rw [← lintegral_tsum fun g => (h2 g).enorm] at h1
    refine ⟨aestronglyMeasurable_of_tendsto_ae (atTop : Filter (Finset G)) (f := fun s x => ∑ g ∈ s, f (g⁻¹ • x))
      (fun s => Finset.aestronglyMeasurable_fun_sum s fun g _ => h2 g) hF, ?_⟩
    exact (lintegral_mono fun x => enorm_tsum_le_tsum_enorm).trans_lt (h1 ▸ hf.2)
  -- the sum is `d` on `D`
  haveI : IsFiniteMeasure (μ.restrict D) := ⟨by rw [Measure.restrict_apply_univ]; exact hD.lt_top⟩
  have hFd : F =ᵐ[μ.restrict D] fun _ => d := by
    refine Integrable.ae_eq_of_forall_setIntegral_eq _ _ hFint (integrable_const d) fun A hA _ => ?_
    obtain ⟨D₀, h0, hD₀, h1⟩ := h.nullMeasurableSet.exists_measurable_subset_ae_eq
    let B : Set α := ⋃ g : G, (fun x => g • x) ⁻¹' (D₀ ∩ A)
    have hBm : MeasurableSet B := .iUnion fun g => measurable_const_smul g (hD₀.inter hA)
    have hBi : ∀ (g : G) x, g • x ∈ B ↔ x ∈ B := fun g x => by
      simp only [B, mem_iUnion, mem_preimage, smul_smul]
      exact ⟨fun ⟨k, hk⟩ => ⟨k * g, hk⟩, fun ⟨k, hk⟩ => ⟨k * g⁻¹, by rwa [inv_mul_cancel_right]⟩⟩
    have hDB : (A ∩ D : Set α) =ᵐ[μ] (D ∩ B : Set α) := by
      have h2 : ∀ g : G, g ≠ 1 → μ (g • D ∩ D) = 0 := fun g hg => by
        have := h.aedisjoint hg
        rwa [Function.onFun, one_smul] at this
      have h3 : ∀ᵐ x ∂μ, ∀ g : G, g ≠ 1 → x ∉ g • D ∩ D := by
        refine ae_all_iff.2 fun g => ?_
        by_cases hg : g = 1
        · exact .of_forall fun x h => absurd hg h
        · filter_upwards [measure_eq_zero_iff_ae_notMem.1 (h2 g hg)] with x hx _ using hx
      filter_upwards [h1.mem_iff, h3] with x hx hx3
      refine propext ⟨fun hxA => ⟨hxA.2, mem_iUnion.2 ⟨1, ?_⟩⟩, fun hxB => ?_⟩
      · show (1 : G) • x ∈ D₀ ∩ A
        rw [one_smul]
        exact ⟨hx.2 hxA.2, hxA.1⟩
      · obtain ⟨g, hg⟩ := mem_iUnion.1 hxB.2
        by_cases hg1 : g⁻¹ = 1
        · rw [inv_eq_one.1 hg1, mem_preimage, one_smul] at hg
          exact ⟨hg.2, hxB.1⟩
        · exact absurd ⟨mem_smul_set_iff_inv_smul_mem.2 (by rw [inv_inv]; exact h0 hg.1), hxB.1⟩ (hx3 _ hg1)
    rw [Measure.restrict_restrict hA, setIntegral_congr_set hDB, hint B hBm hBi, setIntegral_const, Measure.real, measure_congr hDB]
  -- the good points are an invariant set
  have hgood : ∀ᵐ x ∂(μ.restrict D), HasSum (fun g : G => f (g⁻¹ • x)) d := by
    filter_upwards [hF, hFd] with x h1 h2
    rwa [h2] at h1
  have hinv : ∀ᵐ x ∂μ, HasSum (fun g : G => f (g⁻¹ • x)) d := by
    let N : Set α := {x | ¬ HasSum (fun g : G => f (g⁻¹ • x)) d}
    refine h.measure_zero_of_invariant N (fun γ => ?_) ?_
    · ext x
      rw [mem_smul_set_iff_inv_smul_mem]
      refine not_congr ?_
      rw [← (Equiv.mulLeft γ).hasSum_iff (f := fun g : G => f (g⁻¹ • x))]
      refine iff_of_eq (congrArg (HasSum · d) (funext fun g => ?_))
      show f (g⁻¹ • γ⁻¹ • x) = f ((γ * g)⁻¹ • x)
      rw [mul_inv_rev, mul_smul]
    · have := ae_iff.1 hgood
      rwa [Measure.restrict_apply₀' h.nullMeasurableSet] at this
  filter_upwards [hinv] with x hx
  exact (Equiv.inv G).hasSum_iff.1 (by simpa [Function.comp_def] using hx)

end QOU.HyperbolicVolume.Neumann
