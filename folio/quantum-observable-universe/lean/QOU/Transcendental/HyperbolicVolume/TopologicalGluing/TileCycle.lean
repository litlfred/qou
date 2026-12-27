import MathlibExt.CycleClass
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.SbdTile

/-!
# The relative cycles of a triangulated space

Let `M` be glued from ideal tetrahedra and let `A ⊆ M` contain the points near the ideal vertices. The small simplices of a
fine subdivision of the tetrahedra, without those at the ideal vertices, form a cycle relative to `A`. For fine subdivisions
its class does not depend on the subdivision. The coefficients are in any commutative ring.

Archimedean step: T3 tileCycle_spec
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.LabelledSubdivision MathlibExt.PuncturedChains MathlibExt.SingularAffine MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.SubdivisionDetection MathlibExt.CycleClass

/-- The small simplices of the `r`-th subdivision of the tetrahedra, without those at the ideal vertices. -/
def tileCycle (R : Type) [CommRing R] {n : ℕ} (G : Gluing n) (r : ℕ) : SC (singular (GluedSimplices G)) R 3 :=
  drop 3 ((sS 3 ^ r) (∑ i, single (tile G i) (1 : R)))

/-- **They are relative cycles, and their class does not depend on the subdivision.** -/
theorem tileCycle_spec (R : Type) [CommRing R] {n : ℕ} {G : Gluing n} (hG : G.WellFormed) {A : Set (GluedSimplices G)}
    {e : ℝ} (he : 0 < e) (hA : ∀ i v (x : IdealSimplex), 1 - e < x.1 v → (Quot.mk _ (i, x) : GluedSimplices G) ∈ A) :
    ∃ r₀, ∀ r ≥ r₀, tileCycle R G r ∈ relCyc (onSetCpx R (inS A)) 2 ∧
      ∀ r' ≥ r₀, ∃ b, tileCycle R G r - tileCycle R G r' - sbd 3 b ∈ (onSetCpx R (inS A)).N 3 := by
  have hz : ∑ i, single (tile G i) (1 : R) ∈ Csm (loc (near A)) R 3 :=
    Submodule.sum_mem _ fun i _ => single_mem_Csm (loc_tile he hA i)
  obtain ⟨r₁, h1⟩ := exists_sS_pow_mem (fun σ hσ => exists_leb σ hσ) hz
  obtain ⟨r₂, h2⟩ := exists_sS_pow_mem (fun σ hσ => exists_leb σ hσ) (sT_mem_Csm hz)
  have hperm := sbd_tile_mem R hG
  let r₀ := max 1 (max r₁ r₂)
  -- the class does not change from `r₀` on
  have key : ∀ m, ∃ b, tileCycle R G r₀ - tileCycle R G (r₀ + m) - sbd 3 b ∈ (onSetCpx R (inS A)).N 3 := fun m => by
    induction m with
    | zero => exact ⟨0, by rw [add_zero, sub_self, map_zero, sub_zero]; exact Submodule.zero_mem _⟩
    | succ m ih =>
      obtain ⟨b, hb⟩ := ih
      have hr : r₀ ≤ r₀ + m := Nat.le_add_right _ _
      obtain ⟨b', hb'⟩ := drop_succ (A := A) hperm (r := r₀ + m) ((le_max_left _ _).trans hr)
        (h2 _ (((le_max_right _ _).trans (le_max_right _ _)).trans hr))
      refine ⟨b + b', ?_⟩
      have := Submodule.add_mem _ hb hb'
      rw [map_add]
      convert this using 1
      simp only [tileCycle, add_assoc]
      abel
  refine ⟨r₀, fun r hr => ⟨?_, fun r' hr' => ?_⟩⟩
  · exact sbd_drop_mem hperm ((le_max_left _ _).trans hr) (h1 r (((le_max_left _ _).trans (le_max_right _ _)).trans hr))
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hr
    obtain ⟨m', rfl⟩ := Nat.exists_eq_add_of_le hr'
    obtain ⟨b, hb⟩ := key m
    obtain ⟨b', hb'⟩ := key m'
    refine ⟨b' - b, ?_⟩
    have := Submodule.sub_mem _ hb' hb
    rw [map_sub]
    convert this using 1
    abel

end QOU.HyperbolicVolume.TopologicalGluing

end
