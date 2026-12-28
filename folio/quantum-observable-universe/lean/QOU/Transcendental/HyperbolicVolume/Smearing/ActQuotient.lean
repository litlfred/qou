import QOU.Transcendental.HyperbolicVolume.Smearing.GromovThurston

/-!
# Quotients of `H³` by groups that act through `SL₂(ℂ)`

If a group `Γ` acts on `H³` through elements of `SL₂(ℂ)`, and a covering `p : H³ → M` has the orbits of `Γ` as fibres,
then `M` is a quotient of the geometry of `H³` with its volume: points of one fibre are exchanged by a symmetry over `M`.

Archimedean step: T3 quot_of_act
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics MathlibExt.StraightDegree

/-- **The quotient of the geometry of `H³` by a group that acts through `SL₂(ℂ)`.** -/
theorem quot_of_act {Γ M : Type} [Group Γ] [MulAction Γ H3] [TopologicalSpace M] {φ : Γ → SL2}
    (act : ∀ γ y, smulH (φ γ) y = γ • y) {p : C(H3, M)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') : Hyperbolic.geom.Quot H3.vol p where
  cov := hc
  surj := hs
  deck y y' he := by
    obtain ⟨γ, hγ⟩ := (hp y y').1 he
    exact ⟨Hyperbolic.act (φ γ), Hyperbolic.sym (φ γ),
      fun z => (congrArg p (act γ z)).trans ((hp z _).2 ⟨γ, rfl⟩).symm, (act γ y).trans hγ⟩

end QOU.HyperbolicVolume
