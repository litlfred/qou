import QOU.Transcendental.BringsSurface.QuotientChart
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Geometry.Manifold.IsManifold.Basic

/-!
# The quotient of a Riemann surface by a finite group is a Riemann surface

Let a finite group `G` act faithfully by holomorphic maps on a connected Hausdorff Riemann
surface `M`. The charts `π x ↦ ψ(x)ᵏ` of `QOU.BringsSurface.QuotientChart.exists_quotient_chart`,
one at the image of each point, form an atlas of `M / G` (`chartedSpace`) whose transition maps
are holomorphic, so `M / G` is a complex manifold with analytic transitions (`isManifold_quotient`).

Let `χ_a`, `χ_b` be the charts at `π a` and `π b`, with `ψ_a`, `ψ_b` the linearizing charts and
`k_a`, `k_b` the orders of the stabilisers, and let `w ≠ 0` be a point where the transition
`χ_b ∘ χ_a⁻¹` is defined. Choose `z₀` with `z₀^{k_a} = w`; near `w`, `z ↦ z^{k_a}` has a
holomorphic inverse `R` with `R w = z₀` (its derivative `k_a z₀^{k_a - 1}` is not `0`), and
`χ_a⁻¹ w' = π(ψ_a⁻¹(R w'))`. The point `x₀ = ψ_a⁻¹ z₀` is moved into the source of `ψ_b` by some
`g ∈ G`, and nearby points by the same `g`, so near `w` the transition is
`w' ↦ ψ_b(g • ψ_a⁻¹(R w'))^{k_b}`: a composite of holomorphic maps, read through the charts of
`M` at `a` and `b`. At `w = 0` the transition is continuous and, by the first case, holomorphic
on a punctured neighbourhood, so it is holomorphic there too (Riemann's removable singularity
theorem). A holomorphic function on an open set of `ℂ` is analytic, hence `C^ω`.

Archimedean step: T3 isManifold_quotient
-/

set_option autoImplicit false

noncomputable section

namespace QOU.BringsSurface.QuotientRiemannSurface

open Set Filter Function
open scoped Manifold Topology ContDiff

universe u v

variable {M : Type u} [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ) 1 M]
  [T2Space M] [ConnectedSpace M] {G : Type v} [Group G] [Finite G] [MulAction G M]
  [FaithfulSMul G M]

/-- The chart of `M / G` at the image of `p`. -/
def chartOf (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x)) (p : M) :
    OpenPartialHomeomorph (MulAction.orbitRel.Quotient G M) ℂ :=
  (QuotientChart.exists_quotient_chart hhol p).choose

/-- The atlas of `M / G`: at each point, the chart at the image of a representative. -/
def chartedSpace (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x)) :
    ChartedSpace ℂ (MulAction.orbitRel.Quotient G M) where
  atlas := range (chartOf hhol)
  chartAt q := chartOf hhol q.out
  mem_chart_source q := by
    obtain ⟨ψ, r, k, -, -, hp, -, -, -, hsrc, -⟩ :=
      (QuotientChart.exists_quotient_chart hhol q.out).choose_spec
    rw [chartOf, hsrc]
    exact ⟨q.out, hp, Quotient.out_eq q⟩
  chart_mem_atlas q := mem_range_self _

/-- **The quotient is a Riemann surface.** With the atlas `chartedSpace`, `M / G` is a complex
manifold whose transition maps are analytic. -/
theorem isManifold_quotient (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x)) :
    @IsManifold ℂ _ ℂ _ _ ℂ _ 𝓘(ℂ) ω (MulAction.orbitRel.Quotient G M) _
      (chartedSpace hhol) := by
  classical
  letI := chartedSpace hhol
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
  -- transitions are holomorphic on their (open) domain
  have key : ∀ a b : M, ∀ w ∈ (chartOf hhol a).target,
      (chartOf hhol a).symm w ∈ (chartOf hhol b).source →
      DifferentiableAt ℂ (chartOf hhol b ∘ (chartOf hhol a).symm) w := by
    intro a b
    obtain ⟨ψa, ra, ka, hra, hka, hpa, hψpa, hψta, hψsa, hsrca, htgta, hχa, hχsa, hhola1,
      hhola2⟩ := spec a
    obtain ⟨ψb, rb, kb, hrb, hkb, hpb, hψpb, hψtb, hψsb, hsrcb, htgtb, hχb, hχsb, hholb1,
      hholb2⟩ := spec b
    set χa := chartOf hhol a with hχadef
    set χb := chartOf hhol b with hχbdef
    -- the case `w ≠ 0`
    have hne : ∀ w ∈ χa.target, χa.symm w ∈ χb.source → w ≠ 0 →
        DifferentiableAt ℂ (χb ∘ χa.symm) w := by
      intro w hw hwb hw0
      -- a `k_a`-th root of `w` in the disc
      have hw' : w ∈ Metric.ball (0 : ℂ) (ra ^ ka) := htgta ▸ hw
      obtain ⟨x₀, hx₀, hxw⟩ :
          ∃ x₀ ∈ ψa.source, Quotient.mk (MulAction.orbitRel G M) x₀ = χa.symm w := by
        have := χa.map_target hw; rw [hsrca] at this; exact this
      set z₀ := ψa x₀ with hz₀
      have hz₀t : z₀ ∈ ψa.target := ψa.map_source hx₀
      have hz₀w : z₀ ^ ka = w := by
        have h1 := hχa x₀ hx₀
        rw [hxw, χa.right_inv hw] at h1
        exact h1.symm
      have hz₀0 : z₀ ≠ 0 := fun h => hw0 (by rw [← hz₀w, h, zero_pow hka.ne'])
      -- a holomorphic local `k_a`-th root `R` near `w`
      have hder : (ka : ℂ) * z₀ ^ (ka - 1) ≠ 0 :=
        mul_ne_zero (Nat.cast_ne_zero.2 hka.ne') (pow_ne_zero _ hz₀0)
      have hsd := hasStrictDerivAt_pow ka z₀
      set P := (hsd.hasStrictFDerivAt_equiv hder).toOpenPartialHomeomorph
        (fun z : ℂ => z ^ ka) with hP
      have hPapp : ∀ z, P z = z ^ ka := fun _ => rfl
      have hz₀P : z₀ ∈ P.source :=
        (hsd.hasStrictFDerivAt_equiv hder).mem_toOpenPartialHomeomorph_source
      have hwP : w ∈ P.target := by rw [← hz₀w]; exact P.map_source hz₀P
      have hPw : P.symm w = z₀ := by rw [← hz₀w, ← hPapp, P.left_inv hz₀P]
      have hR : HasDerivAt P.symm ((ka : ℂ) * z₀ ^ (ka - 1))⁻¹ w :=
        P.hasDerivAt_symm hwP hder (by rw [hPw]; exact hsd.hasDerivAt)
      have hRc : Tendsto P.symm (𝓝 w) (𝓝 z₀) := by
        have := P.continuousAt_symm hwP; rwa [ContinuousAt, hPw] at this
      -- the element of `G` moving `x₀` into the source of `ψ_b`
      obtain ⟨y₀, hy₀, hyx⟩ :
          ∃ y₀ ∈ ψb.source,
            Quotient.mk (MulAction.orbitRel G M) y₀ = Quotient.mk (MulAction.orbitRel G M) x₀ := by
        have h := hwb; rw [hsrcb, ← hxw] at h; exact h
      obtain ⟨g, hg⟩ := (hπeq y₀ x₀).1 hyx
      have hφa : x₀ ∈ (chartAt ℂ a).source := hψsa hx₀
      have hφb : g • x₀ ∈ (chartAt ℂ b).source := hg ▸ hψsb hy₀
      -- the middle factor, `g` read in the charts at `a` and `b`
      have hmid : DifferentiableAt ℂ
          (fun t => chartAt ℂ b (g • (chartAt ℂ a).symm t)) (chartAt ℂ a x₀) := by
        have h := (hhol g x₀)
        rw [mdifferentiableAt_iff_of_mem_source hφa hφb] at h
        have h2 := h.2
        simp only [modelWithCornersSelf_coe, range_id, differentiableWithinAt_univ,
          extChartAt, OpenPartialHomeomorph.extend, modelWithCornersSelf_partialEquiv,
          PartialEquiv.coe_trans, PartialEquiv.refl_coe, PartialEquiv.coe_trans_symm,
          PartialEquiv.refl_symm, OpenPartialHomeomorph.toFun_eq_coe,
          OpenPartialHomeomorph.coe_coe_symm, CompTriple.comp_eq, comp_def] at h2
        exact h2
      -- the composite `z ↦ ψ_b (g • ψ_a⁻¹ z)` is holomorphic at `z₀`
      have hcomp : DifferentiableAt ℂ (fun z => ψb (g • ψa.symm z)) z₀ := by
        have h1 := hhola2 z₀ hz₀t
        have h3 := hholb1 (g • x₀) (hg ▸ hy₀)
        have hx₀' : ψa.symm z₀ = x₀ := ψa.left_inv hx₀
        have hc1 : DifferentiableAt ℂ
            (fun t => chartAt ℂ b (g • (chartAt ℂ a).symm t)) (chartAt ℂ a (ψa.symm z₀)) := by
          rw [hx₀']; exact hmid
        have hc2 : DifferentiableAt ℂ (fun w => ψb ((chartAt ℂ b).symm w))
            (chartAt ℂ b (g • (chartAt ℂ a).symm (chartAt ℂ a (ψa.symm z₀)))) := by
          rw [hx₀', (chartAt ℂ a).left_inv hφa]; exact h3
        have hall := hc2.comp z₀ (hc1.comp z₀ h1)
        refine hall.congr_of_eventuallyEq ?_
        have hev1 : ∀ᶠ z in 𝓝 z₀, ψa.symm z ∈ (chartAt ℂ a).source := by
          have := ψa.continuousAt_symm hz₀t
          rw [ContinuousAt, hx₀'] at this
          exact this ((chartAt ℂ a).open_source.mem_nhds hφa)
        have hev2 : ∀ᶠ z in 𝓝 z₀, g • ψa.symm z ∈ (chartAt ℂ b).source := by
          have hc : ContinuousAt (fun z => g • ψa.symm z) z₀ :=
            (hhol g).continuous.continuousAt.comp (ψa.continuousAt_symm hz₀t)
          rw [ContinuousAt, hx₀'] at hc
          exact hc ((chartAt ℂ b).open_source.mem_nhds hφb)
        filter_upwards [hev1, hev2] with z h1z h2z
        simp only [comp_apply, (chartAt ℂ a).left_inv h1z, (chartAt ℂ b).left_inv h2z]
      -- near `w`, the transition is `w' ↦ ψ_b (g • ψ_a⁻¹ (R w'))^{k_b}`
      have hev : (χb ∘ χa.symm) =ᶠ[𝓝 w] fun w' => ψb (g • ψa.symm (P.symm w')) ^ kb := by
        have hRt : ∀ᶠ w' in 𝓝 w, P.symm w' ∈ ψa.target :=
          hRc (ψa.open_target.mem_nhds hz₀t)
        have hRb : ∀ᶠ w' in 𝓝 w, g • ψa.symm (P.symm w') ∈ ψb.source := by
          have hc : ContinuousAt (fun z => g • ψa.symm z) z₀ :=
            (hhol g).continuous.continuousAt.comp (ψa.continuousAt_symm hz₀t)
          rw [ContinuousAt, ψa.left_inv hx₀] at hc
          exact hRc (hc (ψb.open_source.mem_nhds (hg ▸ hy₀)))
        filter_upwards [hRt, hRb, P.open_target.mem_nhds hwP] with w' h1 h2 h3
        have hpow : P.symm w' ^ ka = w' := by rw [← hPapp, P.right_inv h3]
        have h4 : χa.symm w' = Quotient.mk (MulAction.orbitRel G M) (ψa.symm (P.symm w')) := by
          rw [← hχsa _ h1, hpow]
        have h5 : Quotient.mk (MulAction.orbitRel G M) (ψa.symm (P.symm w')) =
            Quotient.mk (MulAction.orbitRel G M) (g • ψa.symm (P.symm w')) :=
          ((hπeq _ _).2 ⟨g, rfl⟩).symm
        show χb (χa.symm w') = _
        rw [h4, h5, hχb _ h2]
      refine DifferentiableAt.congr_of_eventuallyEq ?_ hev
      have hRd : DifferentiableAt ℂ P.symm w := hR.differentiableAt
      have hcomp' : DifferentiableAt ℂ (fun z => ψb (g • ψa.symm z)) (P.symm w) := by
        rw [hPw]; exact hcomp
      exact (hcomp'.comp w hRd).pow kb
    -- the domain of the transition is open
    set s := χa.target ∩ χa.symm ⁻¹' χb.source with hs
    have hso : IsOpen s := χa.continuousOn_symm.isOpen_inter_preimage χa.open_target χb.open_source
    intro w hw hwb
    by_cases hw0 : w ≠ 0
    · exact hne w hw hwb hw0
    · push_neg at hw0
      subst hw0
      have hsn : s ∈ 𝓝 (0 : ℂ) := hso.mem_nhds ⟨hw, hwb⟩
      have hdiff : DifferentiableOn ℂ (χb ∘ χa.symm) (s \ {0}) := fun w hw' =>
        (hne w hw'.1.1 hw'.1.2 hw'.2).differentiableWithinAt
      have hcont : ContinuousAt (χb ∘ χa.symm) 0 :=
        (χb.continuousAt hwb).comp (χa.continuousAt_symm hw)
      exact ((Complex.differentiableOn_compl_singleton_and_continuousAt_iff hsn).1
        ⟨hdiff, hcont⟩).differentiableAt hsn
  refine isManifold_of_contDiffOn 𝓘(ℂ) ω _ fun e e' he he' => ?_
  obtain ⟨a, rfl⟩ := he
  obtain ⟨b, rfl⟩ := he'
  simp only [modelWithCornersSelf_coe, range_id, inter_univ, preimage_id_eq, id_comp,
    comp_id, modelWithCornersSelf_coe_symm, OpenPartialHomeomorph.trans_source,
    OpenPartialHomeomorph.symm_source, OpenPartialHomeomorph.coe_trans]
  have hopen : IsOpen ((chartOf hhol a).target ∩
      (chartOf hhol a).symm ⁻¹' (chartOf hhol b).source) :=
    (chartOf hhol a).continuousOn_symm.isOpen_inter_preimage (chartOf hhol a).open_target
      (chartOf hhol b).open_source
  exact DifferentiableOn.contDiffOn (fun w hw => (key a b w hw.1 hw.2).differentiableWithinAt)
    hopen

end QOU.BringsSurface.QuotientRiemannSurface
