import QOU.Transcendental.MathlibExt.CechRealLiftRefinement.ExistsClosedShrinking
import QOU.Transcendental.MathlibExt.CechLocalLog
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.ShrinkingLemma

/-!
# `CechRealLiftRefinement`, step 4 of 6: `exists_good_nhd`

Split from `QOU.Transcendental.MathlibExt.CechRealLiftRefinement` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_good_nhd
-/

open CategoryTheory Opposite TopologicalSpace Filter Topology Set
namespace CentralExtension
namespace Cech
variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}
section Refinement
variable [ParacompactSpace X] [T2Space X] (hU : ∀ x : X, ∃ i, x ∈ U i)
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U)

variable {F : I → Set X} (Fc : ∀ i, IsClosed (F i)) (FU : ∀ i, F i ⊆ U i)
  (Flf : LocallyFinite F)

omit [ParacompactSpace X] [T2Space X] in
include Fc FU Flf in
/-- **Step 2.** For each point, an open neighbourhood satisfying (a), (b), (c). -/
theorem exists_good_nhd (x : X) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      (∀ i, x ∈ F i → W ⊆ U i) ∧
      (∀ j, x ∉ F j → ∀ z ∈ W, z ∉ F j) ∧
      (∀ i j (hi : x ∈ F i) (hj : x ∈ F j), ∀ z ∈ W, ∃ hz : z ∈ U i ⊓ U j,
        ‖(overlapFn γ i j ⟨z, hz⟩ : ℂ) - overlapFn γ i j ⟨x, FU i hi, FU j hj⟩‖ < 1 / 2) := by
  have hS : {i | x ∈ F i}.Finite := Flf.point_finite x
  obtain ⟨N, hN, hNfin⟩ := Flf x
  have h1 : ∀ᶠ z in 𝓝 x, ∀ i ∈ {i | x ∈ F i}, z ∈ U i :=
    (eventually_all_finite hS).2 fun i hi => (U i).isOpen.mem_nhds (FU i hi)
  have h2 : ∀ᶠ z in 𝓝 x, ∀ j ∈ {j | (F j ∩ N).Nonempty}, x ∉ F j → z ∉ F j := by
    refine (eventually_all_finite hNfin).2 fun j _ => ?_
    by_cases hj : x ∈ F j
    · exact Eventually.of_forall fun _ h => absurd hj h
    · exact Eventually.mono ((Fc j).isOpen_compl.mem_nhds hj) fun _ hz _ => hz
  have h3 : ∀ᶠ z in 𝓝 x, ∀ p ∈ {i | x ∈ F i} ×ˢ {i | x ∈ F i}, ∀ (hi : x ∈ F p.1)
      (hj : x ∈ F p.2), ∃ hz : z ∈ U p.1 ⊓ U p.2,
        ‖(overlapFn γ p.1 p.2 ⟨z, hz⟩ : ℂ) -
          overlapFn γ p.1 p.2 ⟨x, FU p.1 hi, FU p.2 hj⟩‖ < 1 / 2 := by
    refine (eventually_all_finite (hS.prod hS)).2 fun p hp => ?_
    have := nhds_close (U p.1 ⊓ U p.2) (overlapFn γ p.1 p.2) ⟨x, FU p.1 hp.1, FU p.2 hp.2⟩
    exact Eventually.mono this fun z hz _ _ => hz
  have hN' : ∀ᶠ z in 𝓝 x, z ∈ N := hN
  obtain ⟨W, hWsub, hWo, hxW⟩ := mem_nhds_iff.1 (((hN'.and h1).and h2).and h3)
  replace hWsub : ∀ z ∈ W, ((z ∈ N ∧ ∀ i ∈ {i | x ∈ F i}, z ∈ U i) ∧
      ∀ j ∈ {j | (F j ∩ N).Nonempty}, x ∉ F j → z ∉ F j) ∧
      ∀ p ∈ {i | x ∈ F i} ×ˢ {i | x ∈ F i}, ∀ (hi : x ∈ F p.1) (hj : x ∈ F p.2),
        ∃ hz : z ∈ U p.1 ⊓ U p.2, ‖(overlapFn γ p.1 p.2 ⟨z, hz⟩ : ℂ) -
          overlapFn γ p.1 p.2 ⟨x, FU p.1 hi, FU p.2 hj⟩‖ < 1 / 2 := fun z hz => hWsub hz
  refine ⟨W, hWo, hxW, fun i hi z hz => (hWsub z hz).1.1.2 i hi, fun j hj z hz hzF => ?_,
    fun i j hi hj z hz => (hWsub z hz).2 (i, j) ⟨hi, hj⟩ hi hj⟩
  exact (hWsub z hz).1.2 j ⟨z, hzF, (hWsub z hz).1.1.1⟩ hj hzF
end Refinement
end Cech
end CentralExtension
