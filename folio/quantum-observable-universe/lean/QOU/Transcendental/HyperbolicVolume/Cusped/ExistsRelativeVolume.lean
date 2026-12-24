import QOU.Transcendental.HyperbolicVolume.Cusped.RelativeVolume
import QOU.Transcendental.MathlibExt.StraightDegree.QuotientMeasure
import MathlibExt.StraightDegree.Orientation

/-!
# Hyperbolic 3-manifolds with cusps: volume, orientation and relative simplicial volume

Let `M = Γ\H³` be a hyperbolic 3-manifold with at least one cusp. Then `M` has a measure that `H³ → M` preserves
locally and an orientation by small positively oriented straight simplices. For these, `Vol(M)` is finite and the
relative simplicial volume of `M` is `Vol(M) / v₃`, where `v₃ = Cl₂(π/3)`.

Archimedean step: T3 CuspSystem.exists_relative_simplicialVolume
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics GromovNorm MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.StraightDegree
  MathlibExt.LocalHomology MathlibExt.MayerVietorisChains MathlibExt.AmenableCollapse
  MathlibExt.ManifoldLocalHomology MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.CycleClass MathlibExt.FundamentalClass

/-- **The theorem of Gromov and Thurston with cusps.** `M = Γ\H³` has a measure `μ` that `p : H³ → M` preserves
locally and an orientation `o` by positive straight simplices. Its volume is finite, it has relative fundamental
cycles, and the relative simplicial volume is `μ(M) / v₃`. -/
theorem CuspSystem.exists_relative_simplicialVolume {Γ S M : Type} [Group Γ] [MulAction Γ S] [Nonempty S]
    [MulAction Γ H3] [TopologicalSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {p : C(H3, M)} (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') :
    ∃ (μ : Measure M) (o : Orientation ℝ M 2),
      (∀ S : Set H3, MeasurableSet S → InjOn p S → MeasurableSet (p '' S) → μ (p '' S) = H3.vol S) ∧
      (∀ (y : M) (τ : C(Δ 3, H3)) (x : H3) (H : Hyperbolic.geom.Marks p y τ x), o.μ y = H.cls) ∧
      μ univ ≠ ⊤ ∧
      (∃ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2, ∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
        restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x) ∧
      ∀ u : relCyc (onSetCpx ℝ (inS (cuspCore p pt κ 0)ᶜ)) 2, (∀ (x : M) (hx : x ∈ cuspCore p pt κ 0),
        restrictHS ℝ (singleton_subset_iff.2 hx) 3 (relCls _ 2 u) = o.μ x) →
        IsGLB (l1 '' {v : SC (singular M) ℝ 3 | v - u.1 ∈ relBd (cuspCore p pt κ 0) 3})
          ((μ univ).toReal / ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  have hq : Hyperbolic.geom.Quot H3.vol p :=
    { cov := hc, surj := hs
      deck := fun y y' he => by
        obtain ⟨γ, hγ⟩ := (hp y y').1 he
        exact ⟨Hyperbolic.act (φ γ), Hyperbolic.sym (φ γ),
          fun z => (congrArg p (h.act γ z)).trans ((hp z _).2 ⟨γ, rfl⟩).symm, (h.act γ y).trans hγ⟩ }
  obtain ⟨μ, hμ, hS⟩ := hq.exists_measure
  obtain ⟨o, ho, -⟩ := hq.cover.exists_orientation (k := ℝ) Hyperbolic.full
  exact ⟨μ, o, hS, ho, h.relative_simplicialVolume hfree hc hs hp hμ ho⟩

end QOU.HyperbolicVolume
