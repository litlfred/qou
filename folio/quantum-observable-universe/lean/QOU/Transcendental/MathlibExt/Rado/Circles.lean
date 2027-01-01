/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Circles.AnalyticOnNhdChartTrans

/-!
# Chart circles on a Riemann surface meet finitely often, for generic radii

Bean `qou-0nr6`, issue #16026: Radó's theorem for compact Riemann surfaces, step S2.

A *chart circle* is the preimage, under a chart to `ℂ`, of a round circle inside the chart's
target. On a complex manifold the chart changes are holomorphic, so a chart circle of one chart
is a real-analytic curve in any other chart. By `MathlibExt.Rado.exists_generic_radius`, a new
chart circle can be given a radius, in any open interval, for which it meets each of finitely
many given chart circles in finitely many points.

No axiom, no `sorry`.

The earlier results, one per module, are in `Circles/`.

Archimedean step: T3 `exists_generic_chartCircle`
-/

namespace MathlibExt.Rado

open Set Filter Topology Complex Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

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
