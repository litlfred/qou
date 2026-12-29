import QOU.Core.AngledGluingPenner
import QOU.Core.GluingParity

/-!
# As many edges as tetrahedra

Let the four faces of `n` tetrahedra be glued in pairs and let the glued space have `n` different edges, as it does when the
links of the vertices are tori. Let every pair of opposite edges of a tetrahedron have a positive angle, with sum `π` in each
tetrahedron.

* If the angles around every edge add up to at least `2 π`, they add up to exactly `2 π` (`edgeSum_eq_of_le`).

## Why

A tetrahedron has six edges, with angles of sum `2 π`. So all angles together have the sum `2 π n`. There are `n` edges, and
each takes at least `2 π`. Nothing is left over.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic structures, § 2.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics

variable {n : ℕ} {G : Gluing n}

/-- **The flags `e a` lie on different edges** of the glued space, in either direction. -/
def OnDifferentEdges {ι : Type*} (G : Gluing n) (e : ι → Flag n) : Prop :=
  ∀ a b, a ≠ b → e b ∉ cycleFlags G (e a) ∧ flip (e b) ∉ cycleFlags G (e a)

/-- **No edge is glued to itself with its direction reversed**, because the faces are glued by maps that reverse the
orientation: a walk around an edge that ended at the edge reversed could be shortened by one step at each end. -/
theorem noReversedEdge_of_wellFormed (h : G.WellFormed) : NoReversedEdge G := by
  have key : ∀ (m : ℕ) (φ : Flag n), φ.2.1 ≠ φ.2.2 → G.next^[m] φ ≠ flip φ := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
      intro φ hφ e
      match m, ih, e with
      | 0, _, e => exact hφ (congrArg (fun x : Flag n => x.2.1) e)
      | 1, _, e =>
        exact h.1 φ.1 φ.2.1 (Prod.ext (congrArg (fun x : Flag n => x.1) e)
          ((h.2.2.1 _ _).symm.trans (congrArg (fun x : Flag n => x.2.2) e)))
      | m + 2, ih, e =>
        refine ih m (by omega) (G.next φ) (fun e' => hφ ?_) (Gluing.next_injective _ h ?_)
        · have := congrArg (G.perm (G.partner φ.1 φ.2.1).1 (G.partner φ.1 φ.2.1).2) e'
          simpa only [Gluing.next, h.2.2.2.1] using this.symm
        · rw [next_flip_next h, ← Function.iterate_succ_apply' G.next, ← Function.iterate_succ_apply G.next]
          exact e
  exact fun i k l hkl m => key m (i, k, l) hkl

theorem flip_mem_cycleFlags (h : G.WellFormed) {φ ψ : Flag n} (hψ : ψ ∈ cycleFlags G φ) :
    flip ψ ∈ cycleFlags G (flip φ) := by
  obtain ⟨m, rfl⟩ := (mem_cycleFlags h).1 hψ
  clear hψ
  induction m with
  | zero => exact (mem_cycleFlags h).2 ⟨0, rfl⟩
  | succ m ih =>
    rw [Function.iterate_succ_apply', ← next_mem_cycleFlags h, next_flip_next h]
    exact ih

variable {R : Type*} [CommRing R]

/-- All angles together, each counted at the four flags with this angle. -/
theorem sum_edgeKey {π : R} {p : Fin n × Fin 3 → R} (ht : ∀ i, ∑ c, p (i, c) = π) :
    ∑ φ ∈ Finset.univ.filter fun φ : Flag n => φ.2.1 ≠ φ.2.2, p (edgeKey φ) = n * (4 * π) := by
  have key : ∀ i : Fin n, ∑ x : Fin 4 × Fin 4, (if x.1 ≠ x.2 then p (i, edgeLabel x.1 x.2) else 0) = 4 * π := fun i => by
    rw [← ht i, Fintype.sum_prod_type]
    simp only [Fin.sum_univ_four, Fin.sum_univ_three]
    simp [edgeLabel]
    ring
  rw [Finset.sum_filter, Fintype.sum_prod_type]
  simp only [edgeKey]
  rw [Finset.sum_congr rfl fun i _ => key i]
  simp

/-- **As many edges as tetrahedra.** If the angles around every edge add up to at least `2 π`, they add up to `2 π`. -/
theorem edgeSum_eq_of_le [LinearOrder R] [IsStrictOrderedRing R] (h : G.WellFormed) {π : R}
    {p : Fin n × Fin 3 → R} (hp : ∀ i c, 0 < p (i, c)) (ht : ∀ i, ∑ c, p (i, c) = π)
    {e : Fin n → Flag n} (he : ∀ a, (e a).2.1 ≠ (e a).2.2) (hd : OnDifferentEdges G e)
    (hle : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → 2 * π ≤ edgeSum G p φ) (φ : Flag n) (hφ : φ.2.1 ≠ φ.2.2) :
    edgeSum G p φ = 2 * π := by
  -- the `2 n` directed edges
  let f : Fin n × Bool → Flag n := fun a => if a.2 then e a.1 else flip (e a.1)
  have hf : ∀ a, (f a).2.1 ≠ (f a).2.2 := by
    rintro ⟨a, b⟩
    cases b
    · exact (he a).symm
    · exact he a
  have hself : ∀ a, flip (e a) ∉ cycleFlags G (e a) := fun a hm => by
    obtain ⟨m, hm⟩ := (mem_cycleFlags h).1 hm
    exact noReversedEdge_of_wellFormed h _ _ _ (he a) m hm
  have hne : ∀ a b, a ≠ b → f b ∉ cycleFlags G (f a) := by
    rintro ⟨a, s⟩ ⟨b, t⟩ hab hm
    have h1 : ∀ x y, flip (e y) ∈ cycleFlags G (e x) → False := fun x y hm => by
      by_cases hxy : x = y
      · subst hxy; exact hself x hm
      · exact (hd x y hxy).2 hm
    cases s <;> cases t
    · have := flip_mem_cycleFlags h hm
      exact (hd a b fun e => hab (by rw [e])).1 this
    · exact h1 a b (flip_mem_cycleFlags h hm)
    · exact h1 a b hm
    · exact (hd a b fun e => hab (by rw [e])).1 hm
  have hdis : ∀ a ∈ (Finset.univ : Finset (Fin n × Bool)), ∀ b ∈ (Finset.univ : Finset (Fin n × Bool)), a ≠ b →
      Disjoint (cycleFlags G (f a)) (cycleFlags G (f b)) := fun a _ b _ hab => by
    refine Finset.disjoint_left.2 fun ψ h1 h2 => hne a b hab ?_
    rw [← cycleFlags_eq h h1]
    exact mem_cycleFlags_comm h h2
  -- the sum over them is at least the sum of all angles
  set U := Finset.univ.biUnion fun a => cycleFlags G (f a) with hU
  have hUs : U ⊆ Finset.univ.filter fun φ : Flag n => φ.2.1 ≠ φ.2.2 := fun ψ hψ => by
    obtain ⟨a, -, ha⟩ := Finset.mem_biUnion.1 hψ
    exact Finset.mem_filter.2 ⟨Finset.mem_univ _, ne_of_mem_cycleFlags h (hf a) ha⟩
  have hsum : ∑ ψ ∈ U, p (edgeKey ψ) = ∑ a, edgeSum G p (f a) := by
    rw [hU, Finset.sum_biUnion hdis]
    exact Finset.sum_congr rfl fun a _ => (edgeSum_eq_sum p _).symm
  have hcard : ∑ _a : Fin n × Bool, 2 * π = n * (4 * π) := by
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fin, Fintype.card_bool, nsmul_eq_mul]
    push_cast; ring
  have hge : ∑ _a : Fin n × Bool, 2 * π ≤ ∑ a, edgeSum G p (f a) := Finset.sum_le_sum fun a _ => hle _ (hf a)
  have hpos : ∀ ψ : Flag n, 0 < p (edgeKey ψ) := fun ψ => hp _ _
  -- so every flag is on one of them
  have hall : φ ∈ U := by
    by_contra hn
    have h1 : ∑ ψ ∈ insert φ U, p (edgeKey ψ) ≤ ∑ ψ ∈ Finset.univ.filter fun φ : Flag n => φ.2.1 ≠ φ.2.2, p (edgeKey ψ) :=
      Finset.sum_le_sum_of_subset_of_nonneg
        (Finset.insert_subset (Finset.mem_filter.2 ⟨Finset.mem_univ _, hφ⟩) hUs) fun ψ _ _ => (hpos ψ).le
    rw [Finset.sum_insert hn, sum_edgeKey ht, hsum, ← hcard] at h1
    exact absurd h1 (not_le.2 (lt_add_of_pos_of_le (hpos φ) hge))
  have hle' : ∑ a, edgeSum G p (f a) ≤ ∑ _a : Fin n × Bool, 2 * π := by
    rw [hcard, ← sum_edgeKey ht, ← hsum]
    exact Finset.sum_le_sum_of_subset_of_nonneg hUs fun ψ _ _ => (hpos ψ).le
  obtain ⟨a, -, ha⟩ := Finset.mem_biUnion.1 hall
  have heq := (Finset.sum_eq_sum_iff_of_le fun a _ => hle _ (hf a)).1 (le_antisymm hge hle') a (Finset.mem_univ a)
  rw [edgeSum_eq_sum, cycleFlags_eq h ha, ← edgeSum_eq_sum, heq]

end QOU.Core.AngledGluing
