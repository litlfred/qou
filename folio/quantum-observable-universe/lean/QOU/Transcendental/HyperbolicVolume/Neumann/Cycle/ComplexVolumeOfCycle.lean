import MathlibExt.OrbitChainsSum
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.DegreeOfCusps
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.DevelopedOfCusps
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.DomainOfCoord
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ExtendedClass
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.ExistsKleinian

/-!
# The complex volume and the cycles of ideal tetrahedra at the cusps

Every integral cycle of ideal tetrahedra at the cusps has a degree `m`, and `m` times the complex volume is a value of the Rogers dilogarithm on the extended
Bloch group. The tetrahedra can be flat or degenerate, or can have the opposite orientation.

Archimedean step: T3 CuspSystem.exists_complexVolume_of_cycle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set Finsupp QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open MathlibExt.StraightDegree MathlibExt.OrbitChains
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

set_option synthInstance.maxHeartbeats 100000 in
/-- **The complex volume of a cycle of ideal tetrahedra.** -/
theorem CuspSystem.exists_complexVolume_of_cycle {S : Type} {Γ : Subgroup SL2C} [Countable Γ] [MulAction Γ S] [MulAction Γ H3] {ψ : Γ →* SL2}
    (hψ : ∀ γ, toSL2C (ψ γ) = γ) {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem ψ pt κ) {D : Set (Fin 3 → ℝ)} (hDU : D ⊆ upperHalfSpace)
    (hf : IsFundamentalDomain Γ D hypVolume) (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {x : ℝ} (hx : IsChernSimons Γ x) {z : C ℤ S 4} (hz : d ℤ S 3 z ∈ rel ℤ Γ S 3) :
    ∃ m : ℤ, (∃ β ∈ extendedBloch, PreBloch.rogers β = cls (I * (m * ((hypVolume D).toReal + x * I)))) ∧
      linearCombination ℤ (fun s : Fin 4 → S => iVol (pt ∘ s)) z = m * (hypVolume D).toReal := by
  obtain ⟨φ, hφ, hK, hact, -⟩ := exists_kleinian hf hfree
  have hsm : ∀ (γ : Γ) (y : H3), γ • coordPt y = coordPt (γ • y) := fun γ y => by
    rw [← h.act, ← hact, hψ]; rfl
  have hfree' : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1 := fun γ y e => hfree γ _ (coordPt_mem y) (by rw [hsm, e])
  obtain ⟨hF, hFv⟩ := isFundamentalDomain_coordPt hDU hf hsm
  have hd : ∀ r : ℝ, {γ : Γ | dist basePt (γ • basePt) ≤ r}.Finite := fun r => by
    refine (hK.fin r).subset fun γ hγ => ?_
    have e : smulH (φ γ) basePt = γ • basePt := map_coordPt_vol.1.injective (by rw [← hact, hφ, ← hsm]; rfl)
    show dist _ _ ≤ r
    rw [e]; exact hγ
  -- the cycle is a sum of tetrahedra with four different vertices
  obtain ⟨n, c, hc, hzc⟩ := exists_sum_sub_mem_rel Γ z
  have hz' : d ℤ S 3 (∑ i, single (c i) 1) ∈ rel ℤ Γ S 3 := by
    have h1 := Submodule.sub_mem _ hz (d_mem_rel hzc)
    rwa [map_sub, sub_sub_cancel] at h1
  obtain ⟨G, T, hG, hT⟩ := CuspSystem.exists_developed hψ h hfree' hc hz'
  obtain ⟨m, h1, h2⟩ := CuspSystem.exists_degree h hd hF hz'
  have hdeg : T.HasDegree m := ⟨ψ, hψ, by
    filter_upwards [h1] with y hy
    convert hy using 6 with γ i
    · funext a; exact hT i a
    · exact h.act _ _⟩
  refine ⟨m, (T.exists_extendedClass hG hDU hf hvol hfree hdeg hx).1, ?_⟩
  -- the volume of the cycle
  have h3 : linearCombination ℤ (fun s : Fin 4 → S => iVol (pt ∘ s)) (z - ∑ i, single (c i) 1) = 0 := by
    refine linearCombination_eq_zero_of_mem_rel (G := Γ) (fun s hs => (iVol_symmetry _).1 fun hi => hs hi.of_comp) (fun γ s => ?_) (fun s π => ?_) hzc
    · have e : pt ∘ (γ • s) = smulB (ψ γ) ∘ (pt ∘ s) := funext fun a => h.toHoro.2.1 γ (s a)
      rw [e, (iVol_symmetry _).2.1]
    · rw [zsmul_eq_mul]
      exact (iVol_symmetry (pt ∘ s)).2.2.1 π
  rw [map_sub, sub_eq_zero, map_sum] at h3
  rw [h3, ← hFv, ← h2]
  exact Finset.sum_congr rfl fun i _ => by rw [linearCombination_single, one_smul]

end QOU.HyperbolicVolume.Neumann
