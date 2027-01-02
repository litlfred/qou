import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.GroupTheory.GroupAction.Defs

/-!
# States of least cost do not see how the strands are joined

Let a group `G` (the braid group) act on a set `M` of states, and let a commutative group `U` of
scales act on `M` too, so that both actions commute. Take a set `S` of crossings that generates `G`,
and a state `v` on which each crossing of `S` acts by one scale `u`. For the crossings of strands this
says that the cap-cup of each crossing in `S` is zero on `v`. Then every crossing conjugate to one in
`S` acts on `v` by `u` too.

So the states of least cost are the same for every generating set of crossings: a row of neighbours
or a branched tree of strands. No ring and no linear structure is used.

* `acts_by_scale`: every element of `G` acts on `v` by a scale.
* `conjugate_same_scale`: a conjugate of a crossing in `S` acts on `v` by the same `u`.
* `least_cost_iff`: two generating sets, each conjugate into the other, have the same such states.
-/

namespace QOU.StandardModel.LeastCostStates

variable {G U M : Type*} [Group G] [CommGroup U] [MulAction G M] [MulAction U M]
  [SMulCommClass G U M]

/-- Every element of `G` acts on `v` by a scale. -/
theorem acts_by_scale {S : Set G} (hS : Subgroup.closure S = ⊤) {u : U} {v : M}
    (h : ∀ s ∈ S, s • v = u • v) (g : G) : ∃ c : U, g • v = c • v := by
  have hg : g ∈ Subgroup.closure S := by rw [hS]; exact Subgroup.mem_top g
  induction hg using Subgroup.closure_induction with
  | mem s hs => exact ⟨u, h s hs⟩
  | one => exact ⟨1, by rw [one_smul, one_smul]⟩
  | mul a b _ _ ha hb =>
    obtain ⟨c, hc⟩ := ha
    obtain ⟨d, hd⟩ := hb
    exact ⟨d * c, by rw [mul_smul, hd, smul_comm, hc, mul_smul]⟩
  | inv a _ ha =>
    obtain ⟨c, hc⟩ := ha
    exact ⟨c⁻¹, by rw [inv_smul_eq_iff, smul_comm, hc, inv_smul_smul]⟩

/-- A conjugate of a crossing in `S` acts on `v` by the same scale. -/
theorem conjugate_same_scale {S : Set G} (hS : Subgroup.closure S = ⊤) {u : U} {v : M}
    (h : ∀ s ∈ S, s • v = u • v) {s : G} (hs : s ∈ S) (g : G) : (g * s * g⁻¹) • v = u • v := by
  obtain ⟨c, hc⟩ := acts_by_scale hS h g⁻¹
  have e : g • c • v = v := by rw [← hc, smul_inv_smul]
  rw [mul_smul, hc, mul_smul, smul_comm s, h s hs, smul_comm c, smul_comm g, e]

/-- **Row or tree.** Two generating sets of crossings, each made of conjugates of the other, have the
same states of least cost. -/
theorem least_cost_iff {S T : Set G} (hS : Subgroup.closure S = ⊤) (hT : Subgroup.closure T = ⊤)
    (hST : ∀ t ∈ T, ∃ s ∈ S, ∃ g, t = g * s * g⁻¹) (hTS : ∀ s ∈ S, ∃ t ∈ T, ∃ g, s = g * t * g⁻¹)
    (u : U) (v : M) : (∀ s ∈ S, s • v = u • v) ↔ ∀ t ∈ T, t • v = u • v := by
  constructor
  · intro h t ht
    obtain ⟨s, hs, g, rfl⟩ := hST t ht
    exact conjugate_same_scale hS h hs g
  · intro h s hs
    obtain ⟨t, ht, g, rfl⟩ := hTS s hs
    exact conjugate_same_scale hT h ht g

end QOU.StandardModel.LeastCostStates
