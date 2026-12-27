import QOU.Transcendental.HyperbolicVolume.Cusped.RelativeNorm
import QOU.Transcendental.HyperbolicVolume.Cusped.SumVolume

/-!
# The theorem of Gromov and Thurston for hyperbolic 3-manifolds with cusps

Let `M = Γ\H³` be a hyperbolic 3-manifold with at least one cusp, let `K` be the compact complement of the open
horoball neighbourhoods of the cusps (`cuspCore`), and let `M` have its hyperbolic orientation. Then `M` has
finite volume, and there are real chains of `M` with boundary off `K` that restrict to the orientation at each
point of `K`: the relative fundamental cycles. For each of them the infimum of the `ℓ¹` norms in its class modulo
boundaries and chains off `K`, the relative simplicial volume of `M`, is `Vol(M) / v₃`, where `v₃ = Cl₂(π/3)` is the
volume of the regular ideal tetrahedron.

**Why.** The infimum is `|vol u| / v₃`, where `vol u` is the volume of the ideal tetrahedra on the cusps of the
vertices of `u` (`CuspSystem.isGLB_relative`). And `vol u` is the volume of `M` (`CuspSystem.exists_cuspMap_sum_iVol`).

Archimedean step: T3 CuspSystem.relative_simplicialVolume
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics GromovNorm MathlibExt.CuspChains MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.StraightDegree
  MathlibExt.LocalHomology MathlibExt.MayerVietorisChains MathlibExt.AmenableCollapse
  MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.CycleClass MathlibExt.FundamentalClass

/-- **The theorem of Gromov and Thurston with cusps:** the relative simplicial volume is `Vol(M) / v₃`. -/
theorem CuspSystem.relative_simplicialVolume {Γ S M : Type} [Group Γ] [MulAction Γ S] [Nonempty S]
    [MulAction Γ H3] [TopologicalSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {p : C(H3, M)} (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {μ : Measure M}
    (hμ : Descends p H3.vol μ) {o : Orientation ℝ M 2}
    (ho : ∀ (y : M) (τ : C(Δ 3, H3)) (x : H3) (H : Hyperbolic.geom.Marks p y τ x), o.μ y = H.cls) :
    μ univ ≠ ⊤ ∧
    (∃ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2, ∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
      restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x) ∧
    ∀ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2, (∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
      restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x) →
      IsGLB (l1 '' {v : SC (singular M) ℝ 3 | v - u.1 ∈ relBd (cuspCore p pt κ 0) 3})
        ((μ univ).toReal / ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  have hinv : ∀ (γ : Γ) y, p (γ • y) = p y := fun γ y => ((hp y _).2 ⟨γ, rfl⟩).symm
  have hinj : ∀ y, ∃ r > 0, InjOn p (Metric.ball y r) := fun y => by
    obtain ⟨e, hy, he⟩ := hc.isLocalHomeomorph y
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.1 e.open_source y hy
    exact ⟨r, hr, by rw [he]; exact e.injOn.mono hsub⟩
  have hd := MathlibExt.Smearing.finite_dist_le hinj hinv hfree basePt
  obtain ⟨k, hk, hkB, hv⟩ := h.exists_cuspMap_sum_iVol hfree hc hs hp hμ ho
  obtain ⟨c1, -⟩ := h.cuspCore_props hc hs hp
  choose l hl using fun σ : C(Δ 3, M) =>
    MathlibExt.LinearSimplices.exists_lift hc hs σ
  have hvol := hv l hl
  have hex : ∃ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2,
      ∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
        restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x := by
    obtain ⟨α, hα⟩ := MathlibExt.CompactExtends.extends_of_isCompact (k := ℝ)
      (E := EuclideanSpace ℝ (Fin 3)) (n := 2) (by simp)
      (Hyperbolic.full.exists_chart_quot hc.isLocalHomeomorph hs) (c1 0) fun x _ => o.locallyConsistent x
    obtain ⟨u, rfl⟩ := relCls_surjective (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2 α
    exact ⟨u, hα⟩
  obtain ⟨u₀, hu₀⟩ := hex
  refine ⟨(hvol u₀ hu₀).2, ⟨u₀, hu₀⟩, fun u hu => ?_⟩
  have := h.isGLB_relative hfree hd hc hs hp hk hkB hl u.2
  rwa [(hvol u hu).1, abs_of_nonneg ENNReal.toReal_nonneg] at this

end QOU.HyperbolicVolume
