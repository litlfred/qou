import MathlibExt.OrbitChainsSum
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.DevelopedOfCycle
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ExtendedClass

/-!
# The complex volume and the cycles of ideal tetrahedra

If an integral cycle of ideal tetrahedra covers the manifold `m` times, then `m` times the complex volume is a value of the Rogers dilogarithm on the extended
Bloch group. The tetrahedra can be flat or degenerate, or can have the opposite orientation.

Archimedean step: T3 IdealOrbits.exists_complexVolume_of_cycle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set Finsupp QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open MathlibExt.OrderedConeCocycle MathlibExt.OrbitChains MathlibExt.StraightDegree
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

set_option synthInstance.maxHeartbeats 100000 in
/-- **The complex volume of a cycle of ideal tetrahedra** of degree `m`. -/
theorem IdealOrbits.exists_complexVolume_of_cycle {S : Type} {Γ : Subgroup SL2C} [Countable Γ] [MulAction Γ S] {ψ : Γ →* SL2}
    (hψ : ∀ γ, toSL2C (ψ γ) = γ) {pt : S → Option ℂ} (h : IdealOrbits ψ pt) {D : Set (Fin 3 → ℝ)} (hDU : D ⊆ upperHalfSpace)
    (hf : IsFundamentalDomain Γ D hypVolume) (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {x : ℝ} (hx : IsChernSimons Γ x) {z : C ℤ S 4} (hz : d ℤ S 3 z ∈ rel ℤ Γ S 3) {m : ℤ}
    (hdeg : ∀ {n : ℕ} {c : Fin n → Fin 4 → S}, z - ∑ i, single (c i) 1 ∈ rel ℤ Γ S 4 →
      ∀ᵐ y ∂H3.vol, HasSum (fun γ : Γ => ∑ i, (deg Hyperbolic.volForm (liftB ∘ pt ∘ c i) (liftH (smulH (ψ γ) y)) : ℂ)) m) :
    ∃ β ∈ extendedBloch, PreBloch.rogers β = cls (I * (m * ((hypVolume D).toReal + x * I))) := by
  -- the cycle is a sum of tetrahedra with four different vertices
  obtain ⟨n, c, hc, hzc⟩ := exists_sum_sub_mem_rel Γ z
  have hz' : d ℤ S 3 (∑ i, single (c i) 1) ∈ rel ℤ Γ S 3 := by
    have h1 := Submodule.sub_mem _ hz (d_mem_rel hzc)
    rwa [map_sub, sub_sub_cancel] at h1
  obtain ⟨G, T, hG, hT⟩ := h.exists_developed hψ hc hz'
  refine (T.exists_extendedClass hG hDU hf hvol hfree (d := m) ⟨ψ, hψ, ?_⟩ hx).1
  filter_upwards [hdeg hzc] with y hy
  convert hy using 6 with γ i
  funext a
  exact hT i a

end QOU.HyperbolicVolume.Neumann
