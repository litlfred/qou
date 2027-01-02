import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Algebra.Module.Basic

/-!
# States of least cost do not see how the strands are joined

Let a group `G` (the braid group) act on a module. Take a set `S` of crossings that generates `G`, and
a state `v` on which each crossing of `S` acts by one number `u`. This says that the cap-cup of each
crossing in `S` is zero on `v`. Then every crossing conjugate to one in `S` acts on `v` by `u` too.

So the states of least cost are the same for every generating set of crossings: a row of neighbours
or a branched tree.

* `acts_by_scalar`: every element of `G` acts on `v` by a unit.
* `conjugate_same_scalar`: a conjugate of a crossing in `S` acts on `v` by the same `u`.
* `least_cost_eq`: two generating sets, each conjugate into the other, have the same such states.
-/

namespace QOU.StandardModel.LeastCostStates

variable {G R M : Type*} [Group G] [CommRing R] [AddCommGroup M] [Module R M]
  [DistribMulAction G M] [SMulCommClass G R M]

/-- Every element of `G` acts on `v` by a unit. -/
theorem acts_by_scalar {S : Set G} (hS : Subgroup.closure S = ⊤) {u : Rˣ} {v : M}
    (h : ∀ s ∈ S, s • v = (u : R) • v) (g : G) : ∃ c : Rˣ, g • v = (c : R) • v := by
  have hg : g ∈ Subgroup.closure S := by rw [hS]; exact Subgroup.mem_top g
  induction hg using Subgroup.closure_induction with
  | mem s hs => exact ⟨u, h s hs⟩
  | one => exact ⟨1, by simp⟩
  | mul a b _ _ ha hb =>
    obtain ⟨c, hc⟩ := ha
    obtain ⟨d, hd⟩ := hb
    exact ⟨d * c, by rw [mul_smul, hd, smul_comm, hc, smul_smul, Units.val_mul]⟩
  | inv a _ ha =>
    obtain ⟨c, hc⟩ := ha
    refine ⟨c⁻¹, ?_⟩
    rw [inv_smul_eq_iff, smul_comm, hc, smul_smul, Units.inv_mul, one_smul]

/-- A conjugate of a crossing in `S` acts on `v` by the same number. -/
theorem conjugate_same_scalar {S : Set G} (hS : Subgroup.closure S = ⊤) {u : Rˣ} {v : M}
    (h : ∀ s ∈ S, s • v = (u : R) • v) {s : G} (hs : s ∈ S) (g : G) :
    (g * s * g⁻¹) • v = (u : R) • v := by
  obtain ⟨c, hc⟩ := acts_by_scalar hS h g⁻¹
  rw [mul_smul, hc, smul_comm, mul_smul, h s hs, smul_comm g, smul_comm (c : R), ← smul_comm g, ← hc,
    smul_inv_smul]

/-- **Row or tree.** Two generating sets of crossings, each made of conjugates of the other, have the
same states of least cost. -/
theorem least_cost_eq {S T : Set G} (hS : Subgroup.closure S = ⊤) (hT : Subgroup.closure T = ⊤)
    (hST : ∀ t ∈ T, ∃ s ∈ S, ∃ g, t = g * s * g⁻¹) (hTS : ∀ s ∈ S, ∃ t ∈ T, ∃ g, s = g * t * g⁻¹)
    (u : Rˣ) (v : M) : (∀ s ∈ S, s • v = (u : R) • v) ↔ ∀ t ∈ T, t • v = (u : R) • v := by
  constructor
  · intro h t ht
    obtain ⟨s, hs, g, rfl⟩ := hST t ht
    exact conjugate_same_scalar hS h hs g
  · intro h s hs
    obtain ⟨t, ht, g, rfl⟩ := hTS s hs
    exact conjugate_same_scalar hT h ht g

end QOU.StandardModel.LeastCostStates
