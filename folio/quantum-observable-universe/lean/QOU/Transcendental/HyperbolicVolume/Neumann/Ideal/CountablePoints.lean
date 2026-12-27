import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Separation.Basic

/-!
# A countable dense invariant set of points of the upper half space

Archimedean step: T1 exists_countable_points
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Countably many points** that are invariant and meet every open set in infinitely many points. -/
theorem exists_countable_points (Γ : Subgroup SL2C) [Countable Γ] : ∃ X : Set (Fin 3 → ℝ), X.Countable ∧ X ⊆ upperHalfSpace ∧
    (∀ γ : Γ, ∀ p ∈ X, γ • p ∈ X) ∧ ∀ B : Set (Fin 3 → ℝ), IsOpen B → B.Nonempty → B ⊆ upperHalfSpace → (X ∩ B).Infinite := by
  obtain ⟨Q, hQ, hQd⟩ := TopologicalSpace.exists_countable_dense (Fin 3 → ℝ)
  refine ⟨⋃ γ : Γ, (fun p => γ • p) '' (Q ∩ upperHalfSpace), countable_iUnion fun γ => (hQ.mono inter_subset_left).image _, ?_, ?_, ?_⟩
  · rintro p hp
    obtain ⟨γ, q, hq, rfl⟩ := mem_iUnion.1 hp
    exact (mobiusSMul_mem_iff (γ : SL2C) q).2 hq.2
  · rintro γ p hp
    obtain ⟨δ, q, hq, rfl⟩ := mem_iUnion.1 hp
    exact mem_iUnion.2 ⟨γ * δ, q, hq, mul_smul _ _ _⟩
  · intro B hB hne hBu
    refine Infinite.mono (s := Q ∩ B) (fun p hp => ⟨mem_iUnion.2 ⟨1, p, ⟨hp.1, hBu hp.2⟩, one_smul _ _⟩, hp.2⟩) fun hf => ?_
    have h1 : B ⊆ Q ∩ B := by
      have := hQd.open_subset_closure_inter hB
      rwa [inter_comm, hf.isClosed.closure_eq] at this
    obtain ⟨p, hp⟩ := hne
    exact infinite_of_mem_nhds p (hB.mem_nhds hp) (hf.subset h1)

end QOU.HyperbolicVolume.Neumann
