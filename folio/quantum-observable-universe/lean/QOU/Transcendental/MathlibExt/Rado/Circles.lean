/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Generic
import Mathlib.Geometry.Manifold.IsManifold.ExtChartAt
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# Chart circles on a Riemann surface meet finitely often, for generic radii

Bean `qou-0nr6`, issue #16026: Radó's theorem for compact Riemann surfaces, step S2.

A *chart circle* is the preimage, under a chart to `ℂ`, of a round circle inside the chart's
target. On a complex manifold the chart changes are holomorphic, so a chart circle of one chart
is a real-analytic curve in any other chart. By `MathlibExt.Rado.exists_generic_radius`, a new
chart circle can be given a radius, in any open interval, for which it meets each of finitely
many given chart circles in finitely many points.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Filter Topology Complex Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The chart circle of radius `ρ` about `c` in the chart at `x`. -/
def chartCircle (x : X) (c : ℂ) (ρ : ℝ) : Set X := (chartAt ℂ x).symm '' Metric.sphere c ρ

/-- The standard parametrisation of the circle of radius `ρ` about `c`. -/
noncomputable def circ (c : ℂ) (ρ : ℝ) (θ : ℝ) : ℂ := c + ρ * exp (θ * I)

theorem continuous_circ (c : ℂ) (ρ : ℝ) : Continuous (circ c ρ) := by
  unfold circ; fun_prop

theorem circ_mem_sphere (c : ℂ) {ρ : ℝ} (hρ : 0 ≤ ρ) (θ : ℝ) : circ c ρ θ ∈ Metric.sphere c ρ := by
  simp [circ, mem_sphere_iff_norm, norm_exp_ofReal_mul_I, abs_of_nonneg hρ]

theorem sphere_subset_circ_image (c : ℂ) (ρ : ℝ) :
    Metric.sphere c ρ ⊆ circ c ρ '' Icc (-Real.pi) Real.pi := by
  intro z hz
  refine ⟨arg (z - c), Ioc_subset_Icc_self (arg_mem_Ioc _), ?_⟩
  rw [mem_sphere_iff_norm] at hz
  have := norm_mul_exp_arg_mul_I (z - c)
  rw [hz] at this
  simp only [circ, this]
  ring

theorem analyticAt_circ (c : ℂ) (ρ : ℝ) (θ : ℝ) : AnalyticAt ℝ (circ c ρ) θ := by
  have h1 : AnalyticAt ℝ (fun t : ℝ => (t : ℂ) * I) θ :=
    (ofRealCLM.analyticAt θ).mul analyticAt_const
  have h2 : AnalyticAt ℝ (fun t : ℝ => exp ((t : ℂ) * I)) θ :=
    (analyticAt_cexp.restrictScalars (𝕜 := ℝ)).comp h1
  exact analyticAt_const.add (analyticAt_const.mul h2)

/-- `z ↦ ‖z - c‖ ^ 2` is real-analytic on `ℂ`. -/
theorem analyticAt_normSq_sub (c z : ℂ) : AnalyticAt ℝ (fun w : ℂ => ‖w - c‖ ^ 2) z := by
  have h : (fun w : ℂ => ‖w - c‖ ^ 2) =
      fun w => reCLM (w - c) * reCLM (w - c) + imCLM (w - c) * imCLM (w - c) := by
    funext w
    rw [← normSq_eq_norm_sq, normSq_apply]
    rfl
  rw [h]
  have hre : AnalyticAt ℝ (fun w : ℂ => reCLM (w - c)) z :=
    (reCLM.analyticAt _).comp (analyticAt_id.sub analyticAt_const)
  have him : AnalyticAt ℝ (fun w : ℂ => imCLM (w - c)) z :=
    (imCLM.analyticAt _).comp (analyticAt_id.sub analyticAt_const)
  exact (hre.mul hre).add (him.mul him)

/-- **Chart changes of a complex manifold are holomorphic, hence analytic.** -/
theorem analyticOnNhd_chart_trans [IsManifold 𝓘(ℂ) 1 X] (x x' : X) :
    AnalyticOnNhd ℂ (chartAt ℂ x ∘ (chartAt ℂ x').symm)
      ((chartAt ℂ x').symm ≫ₕ chartAt ℂ x).source := by
  have h := contDiffOn_ext_coord_change (I := 𝓘(ℂ)) (n := 1) x x'
  have hs : ((extChartAt 𝓘(ℂ) x').symm ≫ extChartAt 𝓘(ℂ) x).source =
      ((chartAt ℂ x').symm ≫ₕ chartAt ℂ x).source := by
    rw [ext_coord_change_source]; simp
  rw [hs] at h
  simp only [extChartAt_coe, extChartAt_coe_symm, modelWithCornersSelf_coe,
    modelWithCornersSelf_coe_symm, Function.id_comp, Function.comp_id] at h
  exact (h.differentiableOn one_ne_zero).analyticOnNhd
    ((chartAt ℂ x').symm ≫ₕ chartAt ℂ x).open_source

/-- **A generic radius for a new chart circle.** Given finitely many chart circles, each lying in
its chart's target, and a closed disc of radius `b` about `c` inside the target of the chart at
`x`, there is a radius `ρ ∈ (a, b)` whose chart circle meets each given circle in finitely many
points. -/
theorem exists_generic_chartCircle [T2Space X] [IsManifold 𝓘(ℂ) 1 X] {ι : Type*} [Finite ι]
    (y : ι → X) (d : ι → ℂ) (σ : ι → ℝ) (hσ : ∀ i, 0 ≤ σ i)
    (hy : ∀ i, Metric.sphere (d i) (σ i) ⊆ (chartAt ℂ (y i)).target)
    (x : X) (c : ℂ) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b)
    (hb : Metric.closedBall c b ⊆ (chartAt ℂ x).target) :
    ∃ ρ ∈ Ioo a b, ∀ i, (chartCircle x c ρ ∩ chartCircle (y i) (d i) (σ i)).Finite := by
  have : Countable ι := Finite.to_countable
  set φ := chartAt ℂ x
  set ψ := fun i => chartAt ℂ (y i)
  -- the compact set where the new circle can lie
  set K : Set X := φ.symm '' Metric.closedBall c b
  have hKc : IsCompact K :=
    (isCompact_closedBall c b).image_of_continuousOn (φ.continuousOn_symm.mono hb)
  have hKsrc : K ⊆ φ.source := by
    rintro _ ⟨z, hz, rfl⟩; exact φ.map_target (hb hz)
  -- the analytic functions
  set h : ι → ℝ → ℝ := fun i θ => ‖φ ((ψ i).symm (circ (d i) (σ i) θ)) - c‖ ^ 2
  set O : ι → Set ℝ := fun i => circ (d i) (σ i) ⁻¹' ((ψ i).symm ≫ₕ φ).source
  set Z : ι → Set ℝ := fun i =>
    Icc (-Real.pi) Real.pi ∩ (fun θ => (ψ i).symm (circ (d i) (σ i) θ)) ⁻¹' K
  have hcircT : ∀ i θ, circ (d i) (σ i) θ ∈ (ψ i).target := fun i θ =>
    hy i (circ_mem_sphere _ (hσ i) θ)
  have hcont : ∀ i, Continuous fun θ => (ψ i).symm (circ (d i) (σ i) θ) := fun i =>
    (ψ i).continuousOn_symm.comp_continuous (continuous_circ _ _) (hcircT i)
  have hO : ∀ i, IsOpen (O i) := fun i =>
    ((ψ i).symm ≫ₕ φ).open_source.preimage (continuous_circ _ _)
  have hh : ∀ i, AnalyticOnNhd ℝ (h i) (O i) := by
    intro i θ hθ
    have hT := (analyticOnNhd_chart_trans (X := X) x (y i) _ hθ).restrictScalars (𝕜 := ℝ)
    exact (analyticAt_normSq_sub c _).comp (hT.comp (analyticAt_circ _ _ θ))
  have hZ : ∀ i, IsCompact (Z i) := fun i =>
    isCompact_Icc.inter_right (hKc.isClosed.preimage (hcont i))
  have hZO : ∀ i, Z i ⊆ O i := by
    intro i θ hθ
    refine ⟨?_, ?_⟩
    · simpa using hcircT i θ
    · simpa using hKsrc hθ.2
  obtain ⟨ρ, hρ, hfin⟩ := exists_generic_radius hO hh hZ hZO ha hab
  refine ⟨ρ, hρ, fun i => ?_⟩
  refine ((hfin i).image fun θ => (ψ i).symm (circ (d i) (σ i) θ)).subset ?_
  rintro p ⟨⟨z, hz, rfl⟩, ⟨w, hw, hwp⟩⟩
  obtain ⟨θ, hθ, rfl⟩ := sphere_subset_circ_image (d i) (σ i) hw
  have hzb : z ∈ Metric.closedBall c b :=
    Metric.sphere_subset_closedBall.trans (Metric.closedBall_subset_closedBall hρ.2.le) hz
  have hpK : φ.symm z ∈ K := ⟨z, hzb, rfl⟩
  refine ⟨θ, ⟨⟨hθ, ?_⟩, ?_⟩, hwp⟩
  · show (ψ i).symm (circ (d i) (σ i) θ) ∈ K
    rw [hwp]; exact hpK
  · show ‖φ ((ψ i).symm (circ (d i) (σ i) θ)) - c‖ ^ 2 = ρ ^ 2
    rw [hwp, φ.right_inv (hb hzb), ← dist_eq_norm, Metric.mem_sphere.1 hz]

end MathlibExt.Rado
