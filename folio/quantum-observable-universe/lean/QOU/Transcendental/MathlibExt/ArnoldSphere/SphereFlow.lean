import QOU.Transcendental.MathlibExt.ArnoldSphere.SphereField
import QOU.Transcendental.MathlibExt.ArnoldSphere.SphereLiouville
import QOU.Transcendental.MathlibExt.AsymptoticLinking.MeanErgodicFlow
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed

/-!
# The flow on `S³` of a field with a potential preserves the volume form

`μ = ρ σ` is the measure of the volume form on `S³` (`volS`), and `ξ` a field with `i_ξ μ = dα`.
Then `ξ` has a flow (`exists_sphere_flow`), and every flow of `ξ` preserves `μ` (`sphereFlow`).

Archimedean step: T2 Liouville's theorem on the sphere
-/

open MeasureTheory Filter Topology Set
open scoped NNReal ENNReal RealInnerProductSpace
open MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

/-- Finite Borel measures on `ℝⁿ` are equal if they agree on bounded Lipschitz functions. -/
lemma ext_of_lipschitz {X : Type*} [PseudoMetricSpace X] [MeasurableSpace X] [BorelSpace X]
    {μ ν : Measure X} [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (h : ∀ (f : X → ℝ) (L : ℝ≥0), LipschitzWith L f → (∀ x, |f x| ≤ (1 : ℝ≥0)) →
      ∫ x, f x ∂μ = ∫ x, f x ∂ν) : μ = ν := by
  have key : ∀ F : Set X, IsClosed F → μ F = ν F := by
    intro F hF
    let δ : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 1)
    have hδ : ∀ n, 0 < δ n := fun n => by positivity
    have hδ0 : Tendsto δ atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    have t1 := tendsto_lintegral_thickenedIndicator_of_isClosed μ hF hδ hδ0
    have t2 := tendsto_lintegral_thickenedIndicator_of_isClosed ν hF hδ hδ0
    refine tendsto_nhds_unique t1 (t2.congr fun n => ?_)
    let φ : X → ℝ := fun x => (thickenedIndicator (hδ n) F x : ℝ)
    have hL : LipschitzWith (1 * (δ n).toNNReal⁻¹) φ := by
      have hc : LipschitzWith 1 ((↑) : ℝ≥0 → ℝ) :=
        LipschitzWith.of_dist_le_mul fun a b => by rw [NNReal.coe_one, one_mul]; exact le_rfl
      exact hc.comp (lipschitzWith_thickenedIndicator (hδ n) F)
    have h0 : ∀ x, 0 ≤ φ x := fun x => NNReal.coe_nonneg _
    have h1 : ∀ x, φ x ≤ 1 := fun x => by exact_mod_cast thickenedIndicator_le_one (hδ n) F x
    have hb : ∀ x, |φ x| ≤ (1 : ℝ≥0) := fun x => by
      rw [abs_of_nonneg (h0 x)]; simpa using h1 x
    have hi : ∀ κ : Measure X, IsFiniteMeasure κ →
        ∫⁻ x, (thickenedIndicator (hδ n) F x : ℝ≥0∞) ∂κ = ENNReal.ofReal (∫ x, φ x ∂κ) := by
      intro κ _
      rw [ofReal_integral_eq_lintegral_ofReal ?_ (Eventually.of_forall h0)]
      · refine lintegral_congr fun x => ?_
        simp only [φ]; rw [ENNReal.ofReal_coe_nnreal]
      · exact Integrable.of_bound hL.continuous.measurable.aestronglyMeasurable 1
          (Eventually.of_forall fun x => by simpa using hb x)
    rw [hi μ inferInstance, hi ν inferInstance, h φ _ hL hb]
  refine ext_of_generate_finite _ ?_ isPiSystem_isClosed key (key _ isClosed_univ)
  rw [BorelSpace.measurable_eq (α := X), borel_eq_generateFrom_isClosed]

variable {ρ : Eu4 → ℝ} {a ξ : Eu4 → Eu4}

/-- The measure of the volume form `ρ det(x, ·, ·, ·)` on `S³`. -/
noncomputable def volS (ρ : Eu4 → ℝ) : Measure (Sph 4) :=
  (area 4).withDensity fun p => ENNReal.ofReal (ρ p)

lemma isFiniteMeasure_volS (hρc : Continuous ρ) : IsFiniteMeasure (volS ρ) := by
  have h : Integrable (fun p : Sph 4 => ρ p) (area 4) := by
    obtain ⟨C, hC⟩ := isCompact_univ.exists_bound_of_continuousOn
      (hρc.comp continuous_subtype_val : Continuous fun p : Sph 4 => ρ p).continuousOn
    exact Integrable.of_bound (hρc.comp continuous_subtype_val).measurable.aestronglyMeasurable C
      (Eventually.of_forall fun x => hC x (mem_univ x))
  exact isFiniteMeasure_withDensity_ofReal h.2

lemma integral_volS (hρc : Continuous ρ) (hρ : ∀ x, 0 < ρ x) (f : Sph 4 → ℝ) :
    ∫ p, f p ∂volS ρ = ∫ p, f p * ρ p ∂area 4 := by
  have hm : Measurable fun p : Sph 4 => Real.toNNReal (ρ p) :=
    (hρc.comp continuous_subtype_val).measurable.real_toNNReal
  rw [volS]
  simp only [ENNReal.ofReal]
  rw [integral_withDensity_eq_integral_smul hm]
  refine integral_congr_ae (Eventually.of_forall fun p => ?_)
  change (Real.toNNReal (ρ p) : ℝ) • f p = _
  rw [Real.coe_toNNReal _ (hρ _).le, smul_eq_mul, mul_comm]

/-- `g` is a flow of `ξ` on `S³`. -/
structure IsSphereFlow (ξ : Eu4 → Eu4) (g : ℝ → Sph 4 → Sph 4) : Prop where
  zero : ∀ p, g 0 p = p
  deriv : ∀ p t, HasDerivAt (fun s => (g s p : Eu4)) (ξ (g t p)) t

lemma exists_fld_flow (ha : ContDiff ℝ 2 a) (hρc : ContDiff ℝ 1 ρ) (hρ : ∀ x, 0 < ρ x) :
    ∃ (K : ℝ≥0) (Ξ : ℝ) (G : ℝ → Eu4 → Eu4), LipschitzWith K (fld ρ a) ∧ (∀ x, ‖fld ρ a x‖ ≤ Ξ) ∧
      (∀ x, G 0 x = x) ∧ ∀ x t, HasDerivAt (fun s => G s x) (fld ρ a (G t x)) t := by
  have hc := contDiff_fld ha hρc hρ
  obtain ⟨K, hK⟩ := hc.lipschitzWith_of_hasCompactSupport compact_fld one_ne_zero
  obtain ⟨Ξ, hΞ⟩ := (compact_fld (ρ := ρ) (a := a)).exists_bound_of_continuous hc.continuous
  obtain ⟨G, h0, hd⟩ := exists_flow hK hΞ
  exact ⟨K, Ξ, G, hK, hΞ, h0, hd⟩

/-- **`ξ` has a flow on `S³`.** -/
theorem exists_sphere_flow (ha : ContDiff ℝ 2 a) (hρc : ContDiff ℝ 1 ρ) (hρ : ∀ x, 0 < ρ x)
    (h : IsPotential ρ a ξ) : ∃ g, IsSphereFlow ξ g := by
  obtain ⟨K, Ξ, G, hK, hΞ, h0, hd⟩ := exists_fld_flow ha hρc hρ
  have hn : ∀ t (p : Sph 4), ‖G t p‖ = 1 := fun t p => by
    rw [norm_flow inner_fld h0 hd, norm_eq_of_mem_sphere]
  refine ⟨fun t p => ⟨G t p, by rw [mem_sphere_zero_iff_norm]; exact hn t p⟩, fun p => ?_,
    fun p t => ?_⟩
  · exact Subtype.ext (h0 p)
  · rw [h.eq_fld hρ (hn t p)]
    exact hd p t

section Flow

variable (ha : ContDiff ℝ 2 a) (hρc : ContDiff ℝ 1 ρ) (hρ : ∀ x, 0 < ρ x)
  (h : IsPotential ρ a ξ) {g : ℝ → Sph 4 → Sph 4} (hg : IsSphereFlow ξ g)
include ha hρc hρ h hg

lemma exists_extension : ∃ (K : ℝ≥0) (Ξ : ℝ) (G : ℝ → Eu4 → Eu4), LipschitzWith K (fld ρ a) ∧
    (∀ x, ‖fld ρ a x‖ ≤ Ξ) ∧ (∀ x, G 0 x = x) ∧
    (∀ x t, HasDerivAt (fun s => G s x) (fld ρ a (G t x)) t) ∧
    ∀ t (p : Sph 4), (g t p : Eu4) = G t p := by
  obtain ⟨K, Ξ, G, hK, hΞ, h0, hd⟩ := exists_fld_flow ha hρc hρ
  refine ⟨K, Ξ, G, hK, hΞ, h0, hd, fun t p => ?_⟩
  have h1 : ∀ t, HasDerivAt (fun s => (g s p : Eu4)) (fld ρ a (g t p)) t := fun t => by
    rw [← h.eq_fld hρ (norm_eq_of_mem_sphere _)]; exact hg.deriv p t
  exact congrFun (solution_unique hK h1 (hd p) (t₀ := 0) (by simp only [hg.zero, h0])) t

lemma continuous_sphere_flow : Continuous (Function.uncurry g) := by
  obtain ⟨K, Ξ, G, hK, hΞ, h0, hd, hG⟩ := exists_extension ha hρc hρ h hg
  refine Continuous.subtype_mk (p := fun x => x ∈ Metric.sphere (0 : Eu4) 1)
    (f := fun q : ℝ × Sph 4 => (g q.1 q.2 : Eu4)) ?_ (fun q => (g q.1 q.2).2) |>.congr fun q => rfl
  simp only [hG]
  exact (continuous_flow h0 hd hK hΞ).comp
    (continuous_fst.prodMk (continuous_subtype_val.comp continuous_snd))

lemma sphere_flow_add (s t : ℝ) (p : Sph 4) : g (s + t) p = g s (g t p) := by
  obtain ⟨K, Ξ, G, hK, hΞ, h0, hd, hG⟩ := exists_extension ha hρc hρ h hg
  exact Subtype.ext (by rw [hG, hG, hG, flow_add h0 hd hK])

/-- **The flow preserves the volume form.** -/
theorem sphere_flow_pres (t : ℝ) : MeasurePreserving (g t) (volS ρ) (volS ρ) := by
  obtain ⟨K, Ξ, G, hK, hΞ, h0, hd, hG⟩ := exists_extension ha hρc hρ h hg
  haveI := isFiniteMeasure_volS hρc.continuous
  have hgm : Measurable (g t) :=
    ((continuous_sphere_flow ha hρc hρ h hg).comp (continuous_const.prodMk continuous_id)).measurable
  refine ⟨hgm, ?_⟩
  have hcm : Measurable ((↑) : Sph 4 → Eu4) := measurable_subtype_coe
  have hV : ContDiff ℝ 1 fun x => ρ x • fld ρ a x := hρc.smul (contDiff_fld ha hρc hρ)
  have key : Measure.map ((↑) : Sph 4 → Eu4) (Measure.map (g t) (volS ρ)) =
      Measure.map ((↑) : Sph 4 → Eu4) (volS ρ) := by
    refine ext_of_lipschitz fun f L hf hb => ?_
    have hfm : ∀ κ : Measure Eu4, AEStronglyMeasurable f κ := fun κ =>
      hf.continuous.measurable.aestronglyMeasurable
    have hfg : AEStronglyMeasurable (fun p : Sph 4 => f p) (Measure.map (g t) (volS ρ)) :=
      (hf.continuous.measurable.comp hcm).aestronglyMeasurable
    rw [integral_map hcm.aemeasurable (hfm _),
      integral_map hgm.aemeasurable hfg,
      integral_map hcm.aemeasurable (hfm _), integral_volS hρc.continuous hρ,
      integral_volS hρc.continuous hρ]
    simp only [hG]
    exact integral_sphere_comp_flow hK compact_fld inner_fld hρc.continuous hV
      (divE_smul_fld ha hρ) h0 hd hf hb t
  have hemb : MeasurableEmbedding ((↑) : Sph 4 → Eu4) :=
    MeasurableEmbedding.subtype_coe Metric.isClosed_sphere.measurableSet
  ext s hs
  have h1 := congrArg (fun κ : Measure Eu4 => κ ((↑) '' s)) key
  simp only [hemb.map_apply, preimage_image_eq s Subtype.val_injective] at h1
  exact h1

/-- The flow of `ξ` as a measure-preserving flow. -/
def sphereFlow : MFlow (volS ρ) where
  g := g
  meas := (continuous_sphere_flow ha hρc hρ h hg).measurable
  add := sphere_flow_add ha hρc hρ h hg
  zero := hg.zero
  pres := sphere_flow_pres ha hρc hρ h hg

end Flow

end MathlibExt.ArnoldSphere
