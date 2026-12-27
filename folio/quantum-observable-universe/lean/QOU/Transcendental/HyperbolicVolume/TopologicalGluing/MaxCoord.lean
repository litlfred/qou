import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Defs
import Mathlib.Topology.Order.Lattice

/-!
# The largest barycentric coordinate on a glued space

The gluing maps permute the barycentric coordinates, so the largest coordinate is a continuous function on the
space glued from ideal tetrahedra. It is less than `1`. So on a compact set all coordinates stay at a positive
distance from `1`: a compact set does not reach the ideal vertices.

Archimedean step: T3 exists_maxCoord
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TopologicalGluing

open QOU.Core.IdealGluingCombinatorics

/-- **The largest coordinate** is a continuous function on the glued space, with values less than `1`. -/
theorem exists_maxCoord {n : ℕ} {G : Gluing n} (hG : G.WellFormed) :
    ∃ f : C(GluedSimplices G, ℝ), (∀ (a : Fin n × IdealSimplex) v, a.2.1 v ≤ f (Quot.mk _ a)) ∧ (∀ y, f y < 1) ∧
      ∀ a : Fin n × IdealSimplex, ∃ v, f (Quot.mk _ a) = a.2.1 v := by
  obtain ⟨-, hpp, -, hinv, -⟩ := hG
  let m : Fin n × IdealSimplex → ℝ := fun a => Finset.univ.sup' Finset.univ_nonempty a.2.1
  have hm : Continuous m := Continuous.finset_sup'_apply _ fun v _ =>
    (continuous_apply v).comp (continuous_subtype_val.comp continuous_snd)
  have hglue : ∀ a b, (∃ k, FaceGlue G k a b) → m a = m b := by
    rintro a b ⟨k, -, -, h⟩
    refine le_antisymm (Finset.sup'_le _ _ fun v _ => ?_) (Finset.sup'_le _ _ fun v _ => ?_)
    · rw [← h v]; exact Finset.le_sup' b.2.1 (Finset.mem_univ _)
    · have h2 := hinv (G.partner a.1 k).1 (G.partner a.1 k).2 v
      rw [hpp a.1 k] at h2
      rw [← h2, h]; exact Finset.le_sup' a.2.1 (Finset.mem_univ _)
  refine ⟨⟨Quot.lift m hglue, continuous_quot_lift hglue hm⟩, fun a v => Finset.le_sup' a.2.1 (Finset.mem_univ v), ?_, fun a => ?_⟩
  swap
  · obtain ⟨v, -, hv⟩ := Finset.exists_mem_eq_sup' (Finset.univ_nonempty (α := Fin 4)) a.2.1
    exact ⟨v, hv⟩
  rintro ⟨a⟩
  show Finset.univ.sup' Finset.univ_nonempty a.2.1 < 1
  refine (Finset.sup'_lt_iff _).2 fun v _ => lt_of_le_of_ne ?_ (a.2.2.2 v)
  exact (Finset.single_le_sum (fun j _ => a.2.2.1.1 j) (Finset.mem_univ v)).trans_eq a.2.2.1.2

end QOU.HyperbolicVolume.TopologicalGluing
