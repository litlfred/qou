import QOU.Transcendental.HyperbolicVolume.ThickThin.ExistsCuspSystem
import QOU.Transcendental.HyperbolicVolume.Cusped.ExistsRelativeVolume
import QOU.Transcendental.MathlibExt.Smearing.FiniteDisplacement

/-!
# Hyperbolic 3-manifolds of finite volume: relative simplicial volume

Let `M = Γ\H³` be a hyperbolic 3-manifold of finite volume that is not compact. Then `M` has a system of cusps, and
the relative simplicial volume of `M` modulo its cusps is `Vol(M) / v₃`, where `v₃ = Cl₂(π/3)`.

Archimedean step: T3 exists_relative_simplicialVolume_of_finite
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics GromovNorm MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.StraightDegree
  MathlibExt.LocalHomology MathlibExt.MayerVietorisChains MathlibExt.AmenableCollapse
  MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.CycleClass MathlibExt.FundamentalClass

/-- **The theorem of Gromov and Thurston for finite volume.** Let `p : H³ → M` be a covering whose fibres are the
orbits of a group `Γ` that acts freely through `SL₂(ℂ)`. Let a set of finite volume meet every orbit, and let `M` not
be compact. Then `M` has a system of cusps, a measure `μ` that `p` preserves locally, and an orientation `o` by
positive straight simplices. Its volume is finite, it has fundamental cycles relative to the cusps, and the relative
simplicial volume is `μ(M) / v₃`. -/
theorem exists_relative_simplicialVolume_of_finite {Γ M : Type} [Group Γ] [MulAction Γ H3] [TopologicalSpace M]
    [T2Space M] [NoncompactSpace M] [MeasurableSpace M] [BorelSpace M] {φ : Γ →* SL2}
    (act : ∀ γ y, smulH (φ γ) y = γ • y) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {p : C(H3, M)}
    (hc : IsCoveringMap p) (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    {F : Set H3} (hF : MeasurableSet F) (hFt : H3.vol F ≠ ⊤) (hcov : ∀ y, ∃ γ : Γ, γ • y ∈ F) :
    ∃ (S : Type) (_ : MulAction Γ S) (pt : S → Option ℂ) (κ : S → ℝ) (μ : Measure M) (o : Orientation ℝ M 2),
      Nonempty S ∧ CuspSystem φ pt κ ∧
      (∀ S : Set H3, MeasurableSet S → InjOn p S → MeasurableSet (p '' S) → μ (p '' S) = H3.vol S) ∧
      (∀ (y : M) (τ : C(Δ 3, H3)) (x : H3) (H : Hyperbolic.geom.Marks p y τ x), o.μ y = H.cls) ∧
      μ univ ≠ ⊤ ∧
      (∃ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2, ∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
        restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x) ∧
      ∀ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2, (∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
        restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x) →
        IsGLB (l1 '' {v : SC (singular M) ℝ 3 | v - u.1 ∈ relBd (cuspCore p pt κ 0) 3})
          ((μ univ).toReal / ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  have hK : Kleinian φ :=
    { free := fun γ y e => hfree γ y ((act γ y).symm.trans e)
      fin := fun r => by
        have := MathlibExt.Smearing.finite_dist_le (fun y => by
          obtain ⟨e, he, hpe⟩ := hc.isLocalHomeomorph y
          obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 e.open_source y he
          exact ⟨r, hr, hpe ▸ e.injOn.mono hb⟩) (fun γ y => ((hp y _).2 ⟨γ, rfl⟩).symm) hfree basePt r
        simpa only [act] using this }
  obtain ⟨S, i, pt, κ, h⟩ := hK.exists_cuspSystem act hF hFt hcov
  have hne : Nonempty S := by
    by_contra hS
    obtain ⟨A, hA, hy⟩ := h.thick
    refine noncompact_univ M ((hA.image p.continuous).of_isClosed_subset isClosed_univ fun x _ => ?_)
    obtain ⟨y, rfl⟩ := hs x
    obtain ⟨γ, hγ⟩ := hy y fun c => (hS ⟨c⟩).elim
    exact ⟨γ • y, hγ, ((hp y _).2 ⟨γ, rfl⟩).symm⟩
  obtain ⟨μ, o, H⟩ := h.exists_relative_simplicialVolume hfree hc hs hp
  exact ⟨S, i, pt, κ, μ, o, hne, h, H⟩

end QOU.HyperbolicVolume
