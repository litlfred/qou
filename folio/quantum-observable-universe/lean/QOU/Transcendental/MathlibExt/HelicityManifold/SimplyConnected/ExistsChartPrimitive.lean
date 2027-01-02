import QOU.Transcendental.MathlibExt.HelicityManifold.SimplyConnected.LocPathConnectedSpaceModel

/-!
# Closed one-forms on a simply connected manifold are exact: `exists_chart_primitive`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `exists_chart_primitive`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable [IsManifold I ∞ M]

/-- A closed one-form has a primitive in a small ball of each chart. -/
lemma exists_chart_primitive {β : OneForm I M} (hβ : IsClosedForm β) {x₀ : M} {r : ℝ}
    (hr : Metric.ball (extChartAt I x₀ x₀) r ∩ range I ⊆ (extChartAt I x₀).target) :
    ∃ g : M → ℝ, ∀ y ∈ chartBall I x₀ r, HasMFDerivAt I 𝓘(ℝ, ℝ) g y (β y) := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  let e := extChartAt I x₀
  let B := Metric.ball (e x₀) r
  let V : Set E3 := B ∩ range I
  let γ : E3 → E3 →L[ℝ] ℝ := fun u => rowForm (coeffVec β x₀ u)
  have hVU : UniqueDiffOn ℝ V := uniqueDiffOn_box Metric.isOpen_ball
  have hγ : ContDiffOn ℝ 1 γ V := (contDiffOn_rowForm hβ.1 x₀).mono hr
  have hd : ∀ u ∈ V, HasFDerivWithinAt γ (fderivWithin ℝ γ V u) V u := fun u hu =>
    ((hγ u hu).differentiableWithinAt one_ne_zero).hasFDerivWithinAt
  have hsym : ∀ u ∈ V, ∀ v w, fderivWithin ℝ γ V u v w = fderivWithin ℝ γ V u w v :=
    fun u hu v w => by
    have h1 : ∀ v w, fderivWithin ℝ (coeff1 β x₀ w) (range I) u v = fderivWithin ℝ γ V u v w :=
      fun v w => by
      have h2 : HasFDerivWithinAt (coeff1 β x₀ w) _ V u :=
        ((hd u hu).clm_apply (hasFDerivWithinAt_const w u V)).congr
          (fun z _ => (rowForm_coeffVec β x₀ z w).symm) (rowForm_coeffVec β x₀ u w).symm
      have h3 := h2.fderivWithin (hVU u hu)
      have h4 : fderivWithin ℝ (coeff1 β x₀ w) V u =
          fderivWithin ℝ (coeff1 β x₀ w) (range I) u := by
        rw [show V = range I ∩ B from inter_comm _ _]
        exact fderivWithin_inter (Metric.isOpen_ball.mem_nhds hu.1)
      rw [← h4, h3]
      simp
    have h5 := hβ.2 x₀ u (hr hu) v w
    unfold dCoeff at h5
    rw [h1, h1] at h5
    exact sub_eq_zero.1 h5
  obtain ⟨f, hf⟩ := exists_primitive_of_convex ((convex_ball _ _).inter I.convex_range) hd
    (hγ.continuousOn_fderivWithin hVU le_rfl) hsym
  refine ⟨fun y => f (e y), fun y hy => ?_⟩
  have hey : e y ∈ V := ⟨hy.2, extChartAt_target_subset_range x₀ (e.map_source hy.1)⟩
  have h1 : HasMFDerivWithinAt 𝓘(ℝ, E3) 𝓘(ℝ, ℝ) f V (e y) (γ (e y)) :=
    (hf _ hey).hasMFDerivWithinAt
  have h2 : HasMFDerivAt I 𝓘(ℝ, E3) e y (mfderiv I 𝓘(ℝ, E3) e y) :=
    (mdifferentiableAt_extChartAt (by have := hy.1; rwa [extChartAt_source] at this)).hasMFDerivAt
  have h3 := (h1.comp y h2.hasMFDerivWithinAt (s := chartBall I x₀ r) fun z hz =>
    ⟨hz.2, extChartAt_target_subset_range x₀ (e.map_source hz.1)⟩).hasMFDerivAt
      ((isOpen_chartBall x₀ r).mem_nhds hy)
  refine h3.congr_mfderiv (Eq.symm ?_)
  ext v
  change β y v = rowForm (coeffVec β x₀ (e y)) (mfderiv I 𝓘(ℝ, E3) e y v)
  refine Eq.trans ?_ (rowForm_coeffVec β x₀ (e y) _).symm
  have h4 : ∀ z, z = y → ∀ v : E3, β y v = β z v := by rintro z rfl v; rfl
  refine (congrArg (fun z : E3 => β y z) (chartVec_mfderiv_source hy.1 v).symm).trans ?_
  exact h4 _ (e.left_inv hy.1) _

end

end MathlibExt.HelicityManifold
