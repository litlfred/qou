import QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.ChartReebEq

/-!
# Beltrami, step 12 of 12: `exists_beltrami_of_contact`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.WedgeApply`.

Archimedean step: T3 exists_beltrami_of_contact
-/

set_option autoImplicit false

open Set Bundle Topology ContDiff

open scoped Manifold

noncomputable section

namespace ManifoldForms

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

namespace ManifoldForm

variable {g : ∀ x : M, TangentSpace I x →L[ℝ] TangentSpace I x →L[ℝ] ℝ} {μ : ManifoldForm I M ℝ 3}
  {X : ∀ x : M, TangentSpace I x} {f : M → ℝ} {α : ManifoldForm I M ℝ 1}

variable [I.Boundaryless] [IsManifold I ∞ M]

variable [FiniteDimensional ℝ E]

/-- **Every Reeb field is a rotational Beltrami field.** For a smooth contact form `α` on a σ-compact
Hausdorff 3-manifold there is a smooth Riemannian metric `g` with `g (R, ·) = α` for the Reeb field `R`, and
the curl of `R` for `g` and the volume form `α ∧ dα` is `R` itself. -/
theorem exists_beltrami_of_contact [SigmaCompactSpace M] [T2Space M] (hE : Module.finrank ℝ E = 3)
    (hs : α.IsSmoothForm ∞) (hα : α.IsContactForm) :
    ∃ g : ContMDiffRiemannianMetric I ∞ E (TangentSpace I : M → Type _),
      IsRotationalBeltrami (fun x => g.inner x) (ManifoldForm.wedge α α.extDeriv) (hα.reeb hE)
        (fun _ => 1) α := by
  have : IsManifold I 1 M := IsManifold.of_le (n := ∞) (by simp)
  have : IsManifold I (∞ + 1) M := by
    rw [show (∞ + 1 : WithTop ℕ∞) = ∞ from rfl]; infer_instance
  have : ContMDiffVectorBundle ∞ E (TangentSpace I : M → Type _) I :=
    TangentBundle.contMDiffVectorBundle (n := ∞)
  let b := Module.finBasisOfFinrankEq ℝ E hE
  have hA : ∀ x₀, ContDiffOn ℝ ∞ (fun z => lin (α.inChart x₀ z)) (extChartAt I x₀).target := fun x₀ =>
    contDiffOn_clm_apply.2 fun v => by simp only [lin_apply]; exact contDiffOn_apply (hs x₀) _
  have hB : α.extDeriv.IsSmoothForm ∞ := hs.extDeriv (r := ∞)
    (by rw [minSmoothness_of_isRCLikeNormedField]; exact WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)) (by simp) (by simp)
  have hraw : ∀ x₀, ContDiffOn ℝ ∞
      (fun z => ReebVector.reebRaw b (α.extDeriv.inChart x₀ z).toAlternatingMap) (extChartAt I x₀).target :=
    fun x₀ => (((contDiffOn_apply (hB x₀) _).smul contDiffOn_const).sub
      ((contDiffOn_apply (hB x₀) _).smul contDiffOn_const)).add
      ((contDiffOn_apply (hB x₀) _).smul contDiffOn_const)
  have hR : ∀ x₀, ContDiffOn ℝ ∞ (chartReeb b α x₀) (extChartAt I x₀).target := fun x₀ =>
    (((hA x₀).clm_apply (hraw x₀)).inv fun z hz => chart_ne_zero b hα x₀ hz).smul (hraw x₀)
  have base : ∀ x₀ : M, (trivializationAt E (TangentSpace I) x₀).baseSet = (extChartAt I x₀).source :=
    fun x₀ => by rw [TangentBundle.trivializationAt_baseSet, extChartAt_source]
  have go : ∀ {W : Type _} [NormedAddCommGroup W] [NormedSpace ℝ W] (x₀ : M) (u : M → W) (w : E → W),
      ContDiffOn ℝ ∞ w (extChartAt I x₀).target →
      (∀ z ∈ (extChartAt I x₀).target, u ((extChartAt I x₀).symm z) = w z) →
      ContMDiffOn I 𝓘(ℝ, W) ∞ u (trivializationAt E (TangentSpace I) x₀).baseSet := by
    intro W _ _ x₀ u w hw huw
    rw [base]
    have hφ : ContMDiffOn I 𝓘(ℝ, E) ∞ (extChartAt I x₀) (extChartAt I x₀).source := by
      rw [extChartAt_source]; exact contMDiffOn_extChartAt
    refine (hw.contMDiffOn.comp hφ fun y hy => (extChartAt I x₀).map_source hy).congr fun y hy => ?_
    have := huw _ ((extChartAt I x₀).map_source hy)
    rwa [(extChartAt I x₀).left_inv hy] at this
  obtain ⟨g, hg⟩ := MathlibExt.AdaptedMetric.exists_metric (I := I) (F := E)
    (V := (TangentSpace I : M → Type _)) (fun x => (lin (E := E) (α x) : TangentSpace I x →L[ℝ] ℝ)) (fun x => hα.reeb hE x)
    (fun x => (lin_apply (E := E) _ _).trans (hα.form_reeb hE x))
    (fun x₀ => go x₀ _ _ (hA x₀) fun z hz => by
      ext v
      rw [lin_apply, inChart_apply α x₀ hz]
      refine (lin_apply (E := E) _ _).trans ?_
      congr 1; funext i; fin_cases i; rfl)
    (fun x₀ => go x₀ _ _ (hR x₀) fun z hz => chartReeb_eq hE b hα x₀ hz)
  refine ⟨g, fun x v => ((hg x v).trans (lin_apply (E := E) _ _)).symm, fun x v w => ?_, fun _ => one_ne_zero, hα,
    fun x h0 => ?_⟩
  · rw [one_mul, wedge_apply, hα.form_reeb hE, hα.extDeriv_reeb hE,
      show α.extDeriv x ![v, hα.reeb hE x] = 0 from
        (ReebVector.two_antisymm (α.extDeriv x).toAlternatingMap _ _).trans
          ((congrArg Neg.neg (hα.extDeriv_reeb hE x v)).trans neg_zero)]
    ring
  · have h1 : lin (E := E) (α x) (hα.reeb hE x) = 1 := (lin_apply (E := E) _ _).trans (hα.form_reeb hE x)
    exact zero_ne_one ((map_zero (lin (E := E) (α x))).symm.trans
      ((congrArg (lin (E := E) (α x)) h0).symm.trans h1))

end ManifoldForm

end ManifoldForms

end
