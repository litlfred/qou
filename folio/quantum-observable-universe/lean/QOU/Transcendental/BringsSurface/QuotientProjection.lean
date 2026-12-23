import QOU.Transcendental.BringsSurface.QuotientRiemannSurface

/-!
# The projection onto the quotient Riemann surface is holomorphic

With the atlas `QOU.BringsSurface.QuotientRiemannSurface.chartedSpace` on `M / G`, the orbit map
`π : M → M / G` is holomorphic (`mdifferentiable_mk`). At `x`, let `χ` be the chart of `M / G` at
`π x`, built from the linearizing chart `ψ` at a representative `b`; some `g ∈ G` moves `x` into
the source of `ψ`, and so moves the points near `x`. Near `x` the projection then reads
`w ↦ ψ(g • φ⁻¹ w)ᵏ` in the chart `φ` of `M` at `x`, a composite of holomorphic maps.

Archimedean step: T3 mdifferentiable_mk
-/

set_option autoImplicit false

noncomputable section

namespace QOU.BringsSurface.QuotientProjection

open Set Filter Function
open scoped Manifold Topology
open QOU.BringsSurface.QuotientRiemannSurface

universe u v

variable {M : Type u} [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ) 1 M]
  [T2Space M] [ConnectedSpace M] {G : Type v} [Group G] [Finite G] [MulAction G M]
  [FaithfulSMul G M]

/-- **The projection `M → M / G` is holomorphic.** -/
theorem mdifferentiable_mk (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x)) :
    letI := chartedSpace hhol
    MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (Quotient.mk (MulAction.orbitRel G M)) := by
  classical
  letI := chartedSpace hhol
  haveI : IsManifold 𝓘(ℂ) 1 (MulAction.orbitRel.Quotient G M) :=
    (isManifold_quotient hhol).of_le le_top
  have spec : ∀ p : M, ∃ (ψ : OpenPartialHomeomorph M ℂ) (r : ℝ) (k : ℕ),
      0 < r ∧ 0 < k ∧ p ∈ ψ.source ∧ ψ p = 0 ∧ ψ.target = Metric.ball 0 r ∧
      ψ.source ⊆ (chartAt ℂ p).source ∧
      (chartOf hhol p).source = Quotient.mk (MulAction.orbitRel G M) '' ψ.source ∧
      (chartOf hhol p).target = Metric.ball 0 (r ^ k) ∧
      (∀ x ∈ ψ.source, chartOf hhol p (Quotient.mk (MulAction.orbitRel G M) x) = ψ x ^ k) ∧
      (∀ z ∈ ψ.target,
        (chartOf hhol p).symm (z ^ k) = Quotient.mk (MulAction.orbitRel G M) (ψ.symm z)) ∧
      (∀ x ∈ ψ.source,
        DifferentiableAt ℂ (fun w => ψ ((chartAt ℂ p).symm w)) (chartAt ℂ p x)) ∧
      (∀ z ∈ ψ.target, DifferentiableAt ℂ (fun w => chartAt ℂ p (ψ.symm w)) z) :=
    fun p => by
      obtain ⟨ψ, r, k, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, -⟩ :=
        (QuotientChart.exists_quotient_chart hhol p).choose_spec
      exact ⟨ψ, r, k, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12⟩
  have hπeq : ∀ a b : M,
      Quotient.mk (MulAction.orbitRel G M) a = Quotient.mk (MulAction.orbitRel G M) b ↔
      ∃ g : G, g • b = a := fun a b =>
    Quotient.eq.trans (MulAction.orbitRel_apply.trans MulAction.mem_orbit_iff)
  intro x
  set q := Quotient.mk (MulAction.orbitRel G M) x with hq
  set b := q.out with hb
  obtain ⟨ψ, r, k, hr, hk, hpb, hψp, hψt, hψs, hsrc, htgt, hχ, hχs, hhol1, hhol2⟩ := spec b
  have hchart : chartAt ℂ q = chartOf hhol b := rfl
  have hqs : q ∈ (chartAt ℂ q).source := mem_chart_source ℂ q
  obtain ⟨y, hy, hyx⟩ : ∃ y ∈ ψ.source, Quotient.mk (MulAction.orbitRel G M) y = q := by
    have h := hqs; rw [hchart, hsrc] at h; exact h
  obtain ⟨g, hg⟩ := (hπeq y x).1 hyx
  have hφx : x ∈ (chartAt ℂ x).source := mem_chart_source ℂ x
  have hφb : g • x ∈ (chartAt ℂ b).source := hg ▸ hψs hy
  rw [mdifferentiableAt_iff_of_mem_source (f := Quotient.mk (MulAction.orbitRel G M)) hφx hqs]
  refine ⟨continuous_quot_mk.continuousAt, ?_⟩
  simp only [modelWithCornersSelf_coe, range_id, differentiableWithinAt_univ, extChartAt,
    OpenPartialHomeomorph.extend, modelWithCornersSelf_partialEquiv, PartialEquiv.coe_trans,
    PartialEquiv.refl_coe, PartialEquiv.coe_trans_symm, PartialEquiv.refl_symm,
    OpenPartialHomeomorph.toFun_eq_coe, OpenPartialHomeomorph.coe_coe_symm, CompTriple.comp_eq,
    comp_def]
  -- the middle factor, `g` read in the charts at `x` and `b`
  have hmid : DifferentiableAt ℂ
      (fun t => chartAt ℂ b (g • (chartAt ℂ x).symm t)) (chartAt ℂ x x) := by
    have h := (hhol g x)
    rw [mdifferentiableAt_iff_of_mem_source hφx hφb] at h
    have h2 := h.2
    simp only [modelWithCornersSelf_coe, range_id, differentiableWithinAt_univ,
      extChartAt, OpenPartialHomeomorph.extend, modelWithCornersSelf_partialEquiv,
      PartialEquiv.coe_trans, PartialEquiv.refl_coe, PartialEquiv.coe_trans_symm,
      PartialEquiv.refl_symm, OpenPartialHomeomorph.toFun_eq_coe,
      OpenPartialHomeomorph.coe_coe_symm, CompTriple.comp_eq, comp_def] at h2
    exact h2
  have h3 : DifferentiableAt ℂ (fun w => ψ ((chartAt ℂ b).symm w))
      (chartAt ℂ b (g • (chartAt ℂ x).symm (chartAt ℂ x x))) := by
    rw [(chartAt ℂ x).left_inv hφx]; exact hhol1 (g • x) (hg ▸ hy)
  have hall := (h3.comp (chartAt ℂ x x) hmid).pow k
  refine hall.congr_of_eventuallyEq ?_
  have hev : ∀ᶠ w in 𝓝 (chartAt ℂ x x), (chartAt ℂ x).symm w ∈ (chartAt ℂ x).source ∧
      g • (chartAt ℂ x).symm w ∈ ψ.source := by
    have hc : ContinuousAt (fun w => g • (chartAt ℂ x).symm w) (chartAt ℂ x x) :=
      (hhol g).continuous.continuousAt.comp
        ((chartAt ℂ x).continuousAt_symm ((chartAt ℂ x).map_source hφx))
    have hc' := (chartAt ℂ x).continuousAt_symm ((chartAt ℂ x).map_source hφx)
    rw [ContinuousAt, (chartAt ℂ x).left_inv hφx] at hc hc'
    exact Filter.Eventually.and (hc' ((chartAt ℂ x).open_source.mem_nhds hφx))
      (hc (ψ.open_source.mem_nhds (hg ▸ hy)))
  filter_upwards [hev] with w ⟨h1, h2⟩
  have h4 : Quotient.mk (MulAction.orbitRel G M) ((chartAt ℂ x).symm w) =
      Quotient.mk (MulAction.orbitRel G M) (g • (chartAt ℂ x).symm w) :=
    ((hπeq _ _).2 ⟨g, rfl⟩).symm
  have h5 : g • (chartAt ℂ x).symm w ∈ (chartAt ℂ b).source := hψs h2
  show chartAt ℂ q (Quotient.mk (MulAction.orbitRel G M) ((chartAt ℂ x).symm w)) =
    (ψ ((chartAt ℂ b).symm (chartAt ℂ b (g • (chartAt ℂ x).symm w)))) ^ k
  rw [(chartAt ℂ b).left_inv h5, hchart, h4, hχ _ h2]

end QOU.BringsSurface.QuotientProjection
