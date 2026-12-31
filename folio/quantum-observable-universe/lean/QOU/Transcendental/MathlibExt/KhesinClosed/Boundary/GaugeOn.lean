import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.IsGaugeField
import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorOpen

/-!
# Gauges near interior points, and smooth fields on a compact set of interior points

The `_on` versions of `IsGauge.near` and `IsGauge.field`, for a manifold with boundary. The closed
versions assume every point is interior (`hI`) and, for `field`, that `M` is compact. Here
`near_on` needs the point to be interior, and `field_on` bounds the field on a compact set `K` of
interior points. The proofs are the same, with compactness of `K` in place of `isCompact_univ`.

Archimedean step: T1 IsGauge.field
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M] {ℓ : Gauge I M} (hℓ : IsGauge ℓ)
include hℓ

/-- Near a point of an extended chart whose preimage is interior. -/
lemma IsGauge.near_on {x₀ : M} {u₀ : KhesinCorrected.E3} (hu : (extChartAt I x₀).target ∈ 𝓝 u₀)
    (h0 : (extChartAt I x₀).symm u₀ ∈ interiorPoints I M) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ u in 𝓝 u₀, ∀ v : KhesinCorrected.E3,
      ℓ ((extChartAt I x₀).symm u) (chartVec x₀ u v) ≤ C * ‖v‖ := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  let e := extChartAt I x₀
  obtain ⟨k, hk, hpk, -⟩ := exists_smoothChart h0 (univ_mem (α := M))
  have hsymm : ∀ {u}, e.target ∈ 𝓝 u → ContMDiffAt 𝓘(ℝ, KhesinCorrected.E3) I 1 e.symm u :=
    fun h => (contMDiffOn_extChartAt_symm x₀).contMDiffAt h
  have hf : ContDiffAt ℝ 1 (fun u => k (e.symm u)) u₀ :=
    contMDiffAt_iff_contDiffAt.1 ((hk.smooth.contMDiffAt (k.open_source.mem_nhds hpk)).comp u₀
      (hsymm hu))
  obtain ⟨C, hC, h1⟩ := eventually_fderiv_le hf
  obtain ⟨D, hD, h2⟩ := hℓ.bound k hk (k (e.symm u₀))
  refine ⟨D * (3 * C), by positivity, ?_⟩
  filter_upwards [h1, hf.continuousAt.eventually h2, (hsymm hu).continuousAt.eventually
    (k.open_source.mem_nhds hpk), eventually_mem_nhds_iff.2 hu] with u h3 h4 h5 h6 v
  have h7 : range I ∈ 𝓝 u := mem_of_superset h6 (extChartAt_target_subset_range x₀)
  have h8 : (mfderiv I 𝓘(ℝ, R3) k (e.symm u) (chartVec x₀ u v) : R3) =
      fderiv ℝ (fun u => k (e.symm u)) u v := by
    unfold chartVec
    rw [mfderivWithin_of_mem_nhds h7]
    refine (congrArg (fun T => T v) (mfderiv_comp u (hk.mdiff h5)
      ((hsymm h6).mdifferentiableAt one_ne_zero))).symm.trans ?_
    rw [mfderiv_eq_fderiv]
    rfl
  have h9 := h4 (mfderiv I 𝓘(ℝ, R3) k (e.symm u) (chartVec x₀ u v))
  rw [hk.symm_comp h5] at h9
  erw [gauge_congr ℓ (k.left_inv h5)] at h9
  refine h9.trans ?_
  rw [mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ hD
  rw [h8]
  refine (nrm_le _).trans ?_
  have h10 := (fderiv ℝ (fun u => k (e.symm u)) u).le_of_opNorm_le h3 v
  linarith

/-- **A smooth field is bounded in every gauge on a compact set of interior points.** -/
theorem IsGauge.field_on {K : Set M} (hK : IsCompact K) (hKi : K ⊆ interiorPoints I M)
    {ξ : Field I M} (hξ : SmoothField ∞ ξ) : ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ K, ℓ x (ξ x) ≤ C := by
  refine hK.induction_on (p := fun A => ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ A, ℓ x (ξ x) ≤ C)
    ⟨0, le_rfl, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun u hu => h u (hst hu)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨max C D, hC.trans (le_max_left _ _), fun u hu => ?_⟩
    rcases hu with hu | hu
    · exact (h u hu).trans (le_max_left _ _)
    · exact (h' u hu).trans (le_max_right _ _)
  · intro x₀ hx₀
    have ht := target_mem_nhds (hKi hx₀)
    obtain ⟨C, hC, h⟩ := hℓ.near_on ht (by rw [extChartAt_to_inv]; exact hKi hx₀)
    have h1 : ContinuousAt (coord ξ x₀) (extChartAt I x₀ x₀) :=
      (hξ x₀).continuousOn.continuousAt ht
    have h2 := h1.norm.eventually (gt_mem_nhds (lt_add_one _))
    have h3 := (continuousAt_extChartAt (I := I) x₀).eventually (h.and h2)
    refine ⟨_, mem_nhdsWithin_of_mem_nhds (inter_mem h3 (extChartAt_source_mem_nhds (I := I) x₀)),
      C * (‖coord ξ x₀ (extChartAt I x₀ x₀)‖ + 1), by positivity, fun x hx => ?_⟩
    have h4 := hx.1.1 (coord ξ x₀ (extChartAt I x₀ x))
    have h5 : chartVec x₀ (extChartAt I x₀ x) (coord ξ x₀ (extChartAt I x₀ x)) =
        ξ ((extChartAt I x₀).symm (extChartAt I x₀ x)) :=
      chartVec_mfderiv ((extChartAt I x₀).map_source hx.2) _
    rw [h5, (extChartAt I x₀).left_inv hx.2] at h4
    exact h4.trans (mul_le_mul_of_nonneg_left hx.1.2.le hC)

end

end MathlibExt.KhesinClosed
