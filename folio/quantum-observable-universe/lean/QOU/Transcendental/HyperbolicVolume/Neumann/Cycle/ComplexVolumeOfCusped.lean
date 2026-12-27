import QOU.Transcendental.HyperbolicVolume.Cusped.CycleOfKleinian
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ComplexVolumeOfCycle
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousCoordPt

/-!
# The complex volume of every hyperbolic manifold with cusps

For every hyperbolic 3-manifold of finite volume that is not compact, the complex volume is a value of the Rogers dilogarithm on the extended Bloch group.
No ideal triangulation is assumed.

**Why.** The manifold has cusps (`Kleinian.exists_cuspSystem`) and an integral cycle of ideal tetrahedra whose signed volume is the volume of the
manifold (`Kleinian.exists_integral_cycle`). So the degree of this cycle is `1`.

Archimedean step: T3 exists_rogers_eq_complexVolume
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set Finsupp ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open MathlibExt.StraightDegree MathlibExt.OrbitChains
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

set_option synthInstance.maxHeartbeats 100000 in
/-- **The complex volume of every hyperbolic manifold with cusps is a value of the Rogers dilogarithm** on the extended Bloch group, exactly, modulo `π²`.
The group `Γ` acts freely on `ℍ³` with a fundamental domain of finite volume, and no compact set meets every orbit. -/
theorem exists_rogers_eq_complexVolume {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hDU : D ⊆ upperHalfSpace)
    (hf : IsFundamentalDomain Γ D hypVolume) (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    (hnc : ∀ A ⊆ upperHalfSpace, IsCompact A → ∃ p ∈ upperHalfSpace, ∀ γ : Γ, γ • p ∉ A) {x : ℝ} (hx : IsChernSimons Γ x) :
    ∃ β ∈ extendedBloch, PreBloch.rogers β = cls (I * ((hypVolume D).toReal + x * I)) := by
  obtain ⟨φ, hφ, hK, -, hact⟩ := exists_kleinian hf hfree
  letI : MulAction Γ H3 :=
    { smul := fun γ y => smulH (φ γ) y
      one_smul := fun y => map_coordPt_vol.1.injective (by
        show coordPt (smulH (φ 1) y) = coordPt y
        rw [← hact, one_smul])
      mul_smul := fun γ δ y => map_coordPt_vol.1.injective (by
        show coordPt (smulH (φ (γ * δ)) y) = coordPt (smulH (φ γ) (smulH (φ δ) y))
        rw [← hact, ← hact, ← hact, mul_smul]) }
  have act : ∀ (γ : Γ) (y : H3), smulH (φ γ) y = γ • y := fun _ _ => rfl
  have hsm : ∀ (γ : Γ) (y : H3), γ • coordPt y = coordPt (γ • y) := hact
  obtain ⟨hF, hFv⟩ := isFundamentalDomain_coordPt hDU hf hsm
  obtain ⟨hv0, S, i, pt, κ, h, z, hz, hzv⟩ := hK.exists_integral_cycle act hF (hFv ▸ hvol) fun A hA => by
    obtain ⟨q, hq, hqA⟩ := hnc (coordPt '' A) (by rintro _ ⟨y, -, rfl⟩; exact coordPt_mem y) (hA.image continuous_coordPt)
    obtain ⟨y, rfl⟩ := exists_coordPt hq
    exact ⟨y, fun γ hγ => hqA γ (by rw [hsm]; exact mem_image_of_mem _ hγ)⟩
  -- the cycle has degree one
  obtain ⟨m, ⟨β, hβ, hβv⟩, hm⟩ := CuspSystem.exists_complexVolume_of_cycle hφ h hDU hf hvol hfree hx hz
  have h0 : (hypVolume D).toReal ≠ 0 := ENNReal.toReal_ne_zero.2 ⟨hFv ▸ hv0, hvol⟩
  have hm1 : (m : ℝ) = 1 := mul_right_cancel₀ h0 (by rw [← hm, hzv, hFv, one_mul])
  refine ⟨β, hβ, ?_⟩
  rw [hβv, show (m : ℂ) = 1 by exact_mod_cast hm1, one_mul]

end QOU.HyperbolicVolume.Neumann
