import QOU.Transcendental.HyperbolicVolume.Smearing.GromovThurston
import QOU.Transcendental.MathlibExt.StraightDegree.QuotientMeasure
import MathlibExt.StraightDegree.Orientation

/-!
# Closed hyperbolic 3-manifolds: volume, orientation and simplicial volume

Let `M = Γ\H³` be a closed 3-manifold, `Γ ⊂ SL₂(ℂ)`. Then `M` has a measure that `H³ → M` preserves
locally, so the measure of `M` is the volume of any fundamental domain, and an orientation by small
positively oriented straight simplices. For these, `Vol(M) = v₃ ‖M‖`, where `v₃ = Cl₂(π/3)` is the volume
of the regular ideal tetrahedron.

Archimedean step: T3 exists_volume_eq_mul_simplicialVolume
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics MathlibExt.StraightDegree MathlibExt.LinearSimplices
  MathlibExt.CycleClass

/-- **The theorem of Gromov and Thurston.** A closed 3-manifold `M = Γ\H³`, `Γ ⊂ SL₂(ℂ)`, has a
measure `μ` that `p : H³ → M` preserves locally and an orientation `o` by positive straight simplices,
and `μ(M) = v₃ ‖z‖` for every real cycle `z` in the fundamental class of `o`. -/
theorem exists_volume_eq_mul_simplicialVolume {M : Type} [TopologicalSpace M] {p : C(H3, M)}
    [T2Space M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M] (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (Γ : Subgroup SL2)
    (hΓ : ∀ x y, p x = p y ↔ ∃ γ ∈ Γ, smulH γ x = y) :
    ∃ (μ : Measure M) (o : MathlibExt.FundamentalClass.Orientation ℝ M 2),
      (∀ S : Set H3, MeasurableSet S → InjOn p S → MeasurableSet (p '' S) →
        μ (p '' S) = H3.vol S) ∧
      (∀ (y : M) (τ : C(Δ 3, H3)) (x : H3) (H : Hyperbolic.geom.Marks p y τ x), o.μ y = H.cls) ∧
      ∀ z : absCyc (X := M) (k := ℝ) 2,
        absCls 2 z = (Hyperbolic.quot hc hs Γ hΓ).cover.fund Hyperbolic.full o →
        μ univ = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) *
          GromovNorm.gromovNorm (TopCat.of M) 3
            (MathlibExt.GromovSingularChains.toGromov ℝ M 3 z.1)) := by
  have h := Hyperbolic.quot hc hs Γ hΓ
  obtain ⟨μ, hμ, hS⟩ := h.exists_measure
  obtain ⟨o, ho, -⟩ := h.cover.exists_orientation (k := ℝ) Hyperbolic.full
  exact ⟨μ, o, hS, ho, fun z hz => volume_eq_mul_simplicialVolume hc hs Γ hΓ hμ ho hz⟩

end QOU.HyperbolicVolume
