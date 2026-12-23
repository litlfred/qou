import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Symmetry

/-!
# Quotients of hyperbolic 3-space

Archimedean step: T3 quot

If `p : H³ → M` is a surjective covering whose fibres are the orbits of a subgroup `Γ` of `SL₂(ℂ)`, then `M` is a
quotient of the geometry.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open Set Filter Topology MeasureTheory QOU.FluidDynamics QOU.HyperbolicVolume
  MathlibExt.OrderedConeCocycle

/-- `M = Γ\H³`: `p` is a surjective covering whose fibres are the orbits of the group `Γ`. -/
theorem quot {M : Type} [TopologicalSpace M] {p : C(H3, M)} (hc : IsCoveringMap p) (hs : Function.Surjective p) 
    (Γ : Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℂ))
    (hΓ : ∀ x y, p x = p y ↔ ∃ γ ∈ Γ, smulH γ x = y) : geom.Quot H3.vol p where
  cov := hc
  surj := hs
  deck x y h := by
    obtain ⟨γ, hγ, hxy⟩ := (hΓ x y).1 h
    exact ⟨act γ, sym γ, fun z => ((hΓ z _).2 ⟨γ, hγ, rfl⟩).symm, hxy⟩

end MathlibExt.StraightDegree.Hyperbolic
