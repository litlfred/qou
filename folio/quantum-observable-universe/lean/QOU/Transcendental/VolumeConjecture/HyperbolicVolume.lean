import QOU.Transcendental.HyperbolicVolume.VolumeInvariant

/-!
# The hyperbolic volume of a space

`HasHyperbolicVolume X v`: the space `X` is the quotient of `ℍ³` by a subgroup `Γ` of `SL₂(ℂ)` that acts freely, by a covering whose fibres
are the orbits of `Γ`, and a measurable set that meets every orbit exactly once has the volume `v`.

The number `v` depends only on the topology of `X` (`HasHyperbolicVolume.eq_of_homeomorph`). So "the hyperbolic volume of `X`" is well defined
for every space that has such a structure.

Archimedean step: T3 `HasHyperbolicVolume.eq_of_homeomorph`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Set MeasureTheory QOU.FluidDynamics

/-- **`X` is a complete hyperbolic 3-manifold of the finite volume `v`**: the quotient of `ℍ³` by a subgroup of `SL₂(ℂ)` that acts freely. -/
def HasHyperbolicVolume (X : Type) [TopologicalSpace X] (v : ℝ) : Prop :=
  ∃ (Γ : Subgroup SL2) (p : C(H3, X)), (∀ γ ∈ Γ, ∀ y, smulH γ y = y → γ = 1) ∧ IsCoveringMap p ∧ Function.Surjective p ∧
    (∀ y y', p y = p y' ↔ ∃ γ ∈ Γ, smulH γ y = y') ∧
    ∃ T : Set H3, MeasurableSet T ∧ (∀ y, ∃! γ : Γ, smulH γ.1 y ∈ T) ∧ H3.vol T = ENNReal.ofReal v ∧ 0 ≤ v

/-- **The hyperbolic volume is a topological invariant.** In particular a space has at most one hyperbolic volume. -/
theorem HasHyperbolicVolume.eq_of_homeomorph {X X' : Type} [TopologicalSpace X] [T2Space X] [TopologicalSpace X'] {v v' : ℝ}
    (h : HasHyperbolicVolume X v) (h' : HasHyperbolicVolume X' v') (e : X ≃ₜ X') : v = v' := by
  obtain ⟨Γ, p, free, cov, surj, orb, T, mT, uT, vT, v0⟩ := h
  obtain ⟨Γ', p', free', cov', surj', orb', T', mT', uT', vT', v0'⟩ := h'
  letI act : ∀ G : Subgroup SL2, MulAction G H3 := fun G =>
    { smul := fun γ y => smulH γ.1 y, one_smul := smulH_one, mul_smul := fun γ δ y => smulH_mul γ.1 δ.1 y }
  have key := volume_eq_of_homeomorph (φ := Γ.subtype) (φ' := Γ'.subtype) (fun _ _ => rfl) (fun _ _ => rfl)
    (fun γ y hy => Subtype.ext (free γ.1 γ.2 y hy)) (fun γ y hy => Subtype.ext (free' γ.1 γ.2 y hy)) cov surj
    (fun y y' => (orb y y').trans ⟨fun ⟨γ, hγ, h⟩ => ⟨⟨γ, hγ⟩, h⟩, fun ⟨γ, h⟩ => ⟨γ.1, γ.2, h⟩⟩) cov' surj'
    (fun y y' => (orb' y y').trans ⟨fun ⟨γ, hγ, h⟩ => ⟨⟨γ, hγ⟩, h⟩, fun ⟨γ, h⟩ => ⟨γ.1, γ.2, h⟩⟩) e
    (IsFundamentalDomain.mk' mT.nullMeasurableSet uT) (IsFundamentalDomain.mk' mT'.nullMeasurableSet uT')
    (by rw [vT]; exact ENNReal.ofReal_ne_top) (by rw [vT']; exact ENNReal.ofReal_ne_top)
  rw [vT, vT'] at key
  exact (ENNReal.ofReal_eq_ofReal_iff v0 v0').1 key

end QOU.HyperbolicVolume
