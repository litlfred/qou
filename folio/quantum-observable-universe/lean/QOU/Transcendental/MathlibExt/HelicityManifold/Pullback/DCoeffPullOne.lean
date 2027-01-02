import QOU.Transcendental.MathlibExt.HelicityManifold.Pullback.SmoothOnePullOne

/-!
# The pull-back of a potential: `dCoeff_pullOne`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `dCoeff_pullOne`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

variable [IsManifold I ∞ M] [IsManifold J ∞ N]

/-- **The exterior derivative commutes with the pull-back**, in charts. -/
theorem dCoeff_pullOne {φ : M → N} (hφ : ContMDiff I J 2 φ) {α : OneForm J N}
    (hα : SmoothOne α) {x₀ : M} {y₀ : N} {u : E3} (hu : u ∈ chartDom I J φ x₀ y₀) (v w : E3) :
    dCoeff (pullOne (I := I) φ α) x₀ v w u =
      dCoeff α y₀ (fderivWithin ℝ (inCharts I J φ x₀ y₀) (range I) u v)
        (fderivWithin ℝ (inCharts I J φ x₀ y₀) (range I) u w) (inCharts I J φ x₀ y₀ u) := by
  let ψ := inCharts I J φ x₀ y₀
  let L := fderivWithin ℝ ψ (range I) u
  have hur : u ∈ range I := extChartAt_target_subset_range x₀ hu.1
  have hU : UniqueDiffWithinAt ℝ (range I) u := I.uniqueDiffOn u hur
  have hD := chartDom_mem (J := J) hφ.continuous hu
  have h1 := contDiffOn_inCharts hφ x₀ y₀
  have h2 : ContDiffWithinAt ℝ 2 ψ (range I) u := (h1 u hu).mono_of_mem_nhdsWithin hD
  have hψ : HasFDerivWithinAt ψ L (range I) u :=
    (h2.differentiableWithinAt (by norm_num)).hasFDerivWithinAt
  have hψu : ψ u ∈ (extChartAt J y₀).target := (extChartAt J y₀).map_source hu.2
  have hV : UniqueDiffWithinAt ℝ (range J) (ψ u) :=
    J.uniqueDiffOn _ (extChartAt_target_subset_range y₀ hψu)
  let S := fderivWithin ℝ (fderivWithin ℝ ψ (range I)) (range I) u
  have h3 : HasFDerivWithinAt (fderivWithin ℝ ψ (range I)) S (range I) u :=
    ((h2.fderivWithin_right (m := 1) I.uniqueDiffOn (by norm_num) hur).differentiableWithinAt
      one_ne_zero).hasFDerivWithinAt
  have hS : S v w = S w v := (h2.isSymmSndFDerivWithinAt (by simp) I.uniqueDiffOn
    (I.range_subset_closure_interior hur) hur).eq v w
  -- the coefficients of `α`
  let b : E3 → E3 →L[ℝ] ℝ := fun z => rowForm (coeffVec α y₀ z)
  let B := fderivWithin ℝ b (range J) (ψ u)
  have hb : HasFDerivWithinAt b B (range J) (ψ u) :=
    (((contDiffOn_rowForm hα y₀ _ hψu).differentiableWithinAt one_ne_zero).mono_of_mem_nhdsWithin
      (extChartAt_target_mem_nhdsWithin_of_mem hψu)).hasFDerivWithinAt
  have hDI : chartDom I J φ x₀ y₀ ⊆ range I := fun z hz => extChartAt_target_subset_range x₀ hz.1
  have hbψ : HasFDerivWithinAt (fun z => b (ψ z)) (B.comp L) (range I) u :=
    (hb.comp (s := chartDom I J φ x₀ y₀) u (hψ.mono hDI) fun z hz =>
      extChartAt_target_subset_range y₀
        ((extChartAt J y₀).map_source hz.2)).mono_of_mem_nhdsWithin hD
  have e1 : ∀ v w, fderivWithin ℝ (coeff1 (pullOne (I := I) φ α) x₀ w) (range I) u v =
      B (L v) (L w) + b (ψ u) (S v w) := fun v w => by
    have h4 := hbψ.clm_apply (h3.clm_apply (hasFDerivWithinAt_const w u (range I)))
    have h5 := h4.congr_of_eventuallyEq
      (eventually_of_mem hD fun z hz => coeff1_pullOne hφ α hz w) (coeff1_pullOne hφ α hu w)
    rw [h5.fderivWithin hU]
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.flip_apply, ContinuousLinearMap.zero_apply, map_zero, zero_add]
    exact add_comm _ _
  have e2 : ∀ V W, fderivWithin ℝ (coeff1 α y₀ W) (range J) (ψ u) V = B V W := fun V W => by
    have h4 := hb.clm_apply (hasFDerivWithinAt_const W (ψ u) (range J))
    have h5 : HasFDerivWithinAt (coeff1 α y₀ W) _ (range J) (ψ u) :=
      h4.congr (fun z _ => (rowForm_coeffVec α y₀ z W).symm) (rowForm_coeffVec α y₀ _ W).symm
    rw [h5.fderivWithin hV]
    simp
  change _ = fderivWithin ℝ (coeff1 α y₀ (L w)) (range J) (ψ u) (L v) -
    fderivWithin ℝ (coeff1 α y₀ (L v)) (range J) (ψ u) (L w)
  rw [e2, e2]
  unfold dCoeff
  rw [e1, e1, hS]
  ring

end

end MathlibExt.HelicityManifold
