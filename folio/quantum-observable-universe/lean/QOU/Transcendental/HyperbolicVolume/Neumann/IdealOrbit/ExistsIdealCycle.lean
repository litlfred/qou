import QOU.Transcendental.HyperbolicVolume.Cusped.CuspFree
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspStabilizer
import QOU.Transcendental.HyperbolicVolume.Cusped.CycleOfKleinian
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.DegreeOfCusps
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.DomainOfCoord
import QOU.Transcendental.HyperbolicVolume.Neumann.IdealOrbit
import QOU.Transcendental.HyperbolicVolume.Neumann.IdealOrbit.DegreeOfCompact

/-!
# Every hyperbolic manifold of finite volume has a cycle of ideal tetrahedra of degree one

**Why.** If no compact set meets every orbit, then the manifold has cusps, and the ideal points are the cusps. The signed volume of the cycle is the volume
of the manifold, so the degree is `1`. If a compact set meets every orbit, then the group is not trivial, and the ideal points are the orbit of a fixed
point of an element `γ ≠ 1`.

Archimedean step: T3 exists_idealCycle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Finsupp MathlibExt.StraightDegree MathlibExt.OrderedConeCocycle MathlibExt.OrbitChains MathlibExt.CuspChains
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **Every hyperbolic manifold of finite volume has a cycle of ideal tetrahedra of degree one.** For almost every point `y`, the signs of the tetrahedra
that contain a translate `γ y` add up to `1`. -/
theorem exists_idealCycle {Γ : Subgroup SL2C} [Countable Γ] {φ : Γ →* SL2} (hφ : ∀ γ, toSL2C (φ γ) = γ) (hK : Kleinian φ)
    (hact : ∀ (γ : Γ) y, γ • coordPt y = coordPt (smulH (φ γ) y)) {D : Set (Fin 3 → ℝ)} (hDU : D ⊆ upperHalfSpace)
    (hf : IsFundamentalDomain Γ D hypVolume) (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) :
    ∃ (S : Type) (_ : MulAction Γ S) (pt : S → Option ℂ) (z : C ℤ S 4), IdealOrbits φ pt ∧ d ℤ S 3 z ∈ rel ℤ Γ S 3 ∧
      ∀ {n : ℕ} {c : Fin n → Fin 4 → S}, z - ∑ i, single (c i) 1 ∈ rel ℤ Γ S 4 →
        ∀ᵐ y ∂H3.vol, HasSum (fun γ : Γ => ∑ i, (deg Hyperbolic.volForm (liftB ∘ pt ∘ c i) (liftH (smulH (φ γ) y)) : ℂ)) 1 := by
  letI : MulAction Γ H3 :=
    { smul := fun γ y => smulH (φ γ) y
      one_smul := fun y => by
        show smulH (φ 1) y = y
        rw [map_one, smulH_one]
      mul_smul := fun γ δ y => by
        show smulH (φ (γ * δ)) y = smulH (φ γ) (smulH (φ δ) y)
        rw [map_mul, smulH_mul] }
  have act : ∀ (γ : Γ) (y : H3), smulH (φ γ) y = γ • y := fun _ _ => rfl
  have hfree' : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1 := fun γ y e => hK.free γ y e
  obtain ⟨hF, hFv⟩ := isFundamentalDomain_coordPt hDU hf hact
  by_cases hnc : ∀ A : Set H3, IsCompact A → ∃ y, ∀ γ : Γ, γ • y ∉ A
  · -- the ideal points are the cusps
    obtain ⟨hv0, S, i, pt, κ, h, z, hz, hzv⟩ := hK.exists_integral_cycle act hF (hFv ▸ hvol) hnc
    obtain ⟨hinj, hperm⟩ := h.free_of_perm
    obtain ⟨-, hpt, hfree2⟩ := h.toHoro
    refine ⟨S, i, pt, z, ⟨hinj, hpt, hfree2 hfree', hperm hfree', fun c => (h.exists_stabilizer c).2⟩, hz, fun {n c} hzc => ?_⟩
    have hz' : d ℤ S 3 (∑ i, single (c i) 1) ∈ rel ℤ Γ S 3 := by
      have h1 := Submodule.sub_mem _ hz (d_mem_rel hzc)
      rwa [map_sub, sub_sub_cancel] at h1
    obtain ⟨m, h1, h2⟩ := CuspSystem.exists_degree h (fun r => hK.fin r) hF hz'
    -- the degree is one
    have h3 : linearCombination ℤ (fun s : Fin 4 → S => iVol (pt ∘ s)) (z - ∑ i, single (c i) 1) = 0 := by
      refine linearCombination_eq_zero_of_mem_rel (G := Γ) (fun s hs => (iVol_symmetry _).1 fun hi => hs hi.of_comp) (fun γ s => ?_) (fun s π => ?_) hzc
      · have e : pt ∘ (γ • s) = smulB (φ γ) ∘ (pt ∘ s) := funext fun a => hpt γ (s a)
        rw [e, (iVol_symmetry _).2.1]
      · rw [zsmul_eq_mul]
        exact (iVol_symmetry (pt ∘ s)).2.2.1 π
    have h4 : ∑ i, iVol (pt ∘ c i) = (H3.vol (coordPt ⁻¹' D)).toReal := by
      rw [map_sub, sub_eq_zero, map_sum, hzv] at h3
      rw [h3]
      exact Finset.sum_congr rfl fun i _ => by rw [linearCombination_single, one_smul]
    have h0 : (H3.vol (coordPt ⁻¹' D)).toReal ≠ 0 := ENNReal.toReal_ne_zero.2 ⟨hv0, hFv ▸ hvol⟩
    have hm : (m : ℝ) = 1 := mul_right_cancel₀ h0 (by rw [← h2, h4, one_mul])
    have hm' : (m : ℂ) = 1 := by exact_mod_cast hm
    rwa [hm'] at h1
  · -- the ideal points are the orbit of a fixed point
    push_neg at hnc
    obtain ⟨A, hA, hcov⟩ := hnc
    haveI : Nontrivial Γ := by
      by_contra hne
      haveI := not_nontrivial_iff_subsingleton.1 hne
      have hall : ∀ y : H3, y ∈ A := fun y => by
        obtain ⟨γ, hγ⟩ := hcov y
        rwa [Subsingleton.elim γ 1, one_smul] at hγ
      obtain ⟨C, hC⟩ := hA.isBounded.subset_closedBall basePt
      obtain ⟨y, -, hy⟩ := exists_horo_add (causal_liftB none) (liftB_ne_zero none) (Q_liftB none) basePt (|C| + 1)
      have h1 := horo_le (causal_liftB none) (liftB_ne_zero none) y basePt
      have h2 : dist y basePt ≤ C := hC (hall y)
      have h3 := le_abs_self C
      rw [hy] at h1
      linarith
    obtain ⟨S, i, hS, pt, h⟩ := exists_idealOrbit hf hfree hφ
    obtain ⟨z, hz, h1⟩ := Kleinian.exists_idealCycle_degree_one hK act hF (hFv ▸ hvol) hA hcov h.smul
    exact ⟨S, i, pt, z, h, hz, h1⟩

end QOU.HyperbolicVolume.Neumann
