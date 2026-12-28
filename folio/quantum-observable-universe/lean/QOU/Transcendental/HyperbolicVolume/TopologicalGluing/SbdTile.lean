import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.SbdMemGlue
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Tile

/-!
# The faces of a glued space cancel

The boundary of the sum of the tetrahedra of an oriented gluing is zero up to signed permutations of the vertices, over any
commutative ring.

Archimedean step: T1 sbd_tile_mem
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.LabelledSubdivision MathlibExt.PuncturedChains

theorem sbd_tile_mem (R : Type) [CommRing R] {n : ℕ} {G : Gluing n} (hG : G.WellFormed) :
    sbd 2 (∑ i, single (tile G i) (1 : R)) ∈ perms R (Option (GluedSimplices G)) 2 := by
  letI : MulAction Unit (Option (GluedSimplices G)) := { smul := fun _ x => x, one_smul := fun _ => rfl, mul_smul := fun _ _ _ => rfl }
  have hle : glue R Unit (Option (GluedSimplices G)) 2 ≤ perms R (Option (GluedSimplices G)) 2 := by
    refine Submodule.span_le.2 ?_
    rintro _ (⟨σ, π, rfl⟩ | ⟨σ, g, rfl⟩)
    · exact Submodule.subset_span ⟨σ, π, rfl⟩
    · have : (fun t => g • σ t) = σ := rfl
      rw [this, sub_self]; exact Submodule.zero_mem _
  refine hle (sbd_sum_mem_glue hG (tile G) fun i k => ⟨(), fun x y hx hxy => ?_⟩)
  show tile G i x = tile G _ y
  have hinv : ∀ m, G.perm i k (G.perm (G.partner i k).1 (G.partner i k).2 m) = m := fun m => by
    have h := hG.2.2.2.1 (G.partner i k).1 (G.partner i k).2 m
    rwa [hG.2.1 i k] at h
  by_cases h : ∀ m, (x.1 m : ℝ) ≠ 1
  · have h' : ∀ m, (y.1 m : ℝ) ≠ 1 := fun m => by rw [← hinv m, hxy]; exact h _
    have e1 : tile G i x = some (Quot.mk _ (i, toIdeal x h)) := dif_pos h
    have e2 : tile G (G.partner i k).1 y = some (Quot.mk _ ((G.partner i k).1, toIdeal y h')) := dif_pos h'
    rw [e1, e2]
    refine congrArg some (Quot.sound ⟨k, ?_, rfl, fun m => ?_⟩)
    · exact NNReal.coe_eq_zero.2 hx
    · exact congrArg NNReal.toReal (hxy m)
  · have h' : ¬ ∀ m, (y.1 m : ℝ) ≠ 1 := fun h' => h fun m => by rw [← hxy]; exact h' _
    have e1 : tile G i x = none := dif_neg h
    have e2 : tile G (G.partner i k).1 y = none := dif_neg h'
    rw [e1, e2]

end QOU.HyperbolicVolume.TopologicalGluing

end
