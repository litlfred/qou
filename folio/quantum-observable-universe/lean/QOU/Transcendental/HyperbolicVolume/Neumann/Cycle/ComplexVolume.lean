import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ComplexVolumeOfCycle
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.ExistsKleinian
import QOU.Transcendental.HyperbolicVolume.Neumann.IdealOrbit.ExistsIdealCycle

/-!
# The complex volume of every hyperbolic manifold of finite volume

For every hyperbolic 3-manifold of finite volume, compact or not, the complex volume is a value of the Rogers dilogarithm on the extended Bloch group.
No ideal triangulation is assumed.

**Why.** The manifold has an integral cycle of ideal tetrahedra of degree one (`exists_idealCycle`). The ideal points are the cusps, or, for a compact
manifold, the orbit of a fixed point of an element of the group.

Archimedean step: T3 exists_rogers_eq_complexVolume
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

set_option synthInstance.maxHeartbeats 100000 in
/-- **The complex volume of every hyperbolic manifold of finite volume is a value of the Rogers dilogarithm** on the extended Bloch group, exactly, modulo
`π²`. The group `Γ` acts freely on `ℍ³` with a fundamental domain of finite volume. -/
theorem exists_rogers_eq_complexVolume {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hDU : D ⊆ upperHalfSpace)
    (hf : IsFundamentalDomain Γ D hypVolume) (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {x : ℝ} (hx : IsChernSimons Γ x) : ∃ β ∈ extendedBloch, PreBloch.rogers β = cls (I * ((hypVolume D).toReal + x * I)) := by
  obtain ⟨φ, hφ, hK, -, hact⟩ := exists_kleinian hf hfree
  obtain ⟨S, i, pt, z, h, hz, hdeg⟩ := exists_idealCycle hφ hK hact hDU hf hvol hfree
  obtain ⟨β, hβ, h1⟩ := h.exists_complexVolume_of_cycle hφ hDU hf hvol hfree hx hz (m := 1) fun hzc => by
    rw [Int.cast_one]
    exact hdeg hzc
  exact ⟨β, hβ, by rw [h1, Int.cast_one, one_mul]⟩

end QOU.HyperbolicVolume.Neumann
