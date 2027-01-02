import BraidKnotOctonion.StrandWalks
import Mathlib.Combinatorics.SimpleGraph.Clique

/-!
# One rule for the group of strands on which a bond is read

`BraidKnotOctonion/CupCapTrace.lean` gives the share of a bond once the group of strands is chosen.
Here the group is a largest set of nucleons around the bond that are all bonded to each other, with
one two-state strand for each nucleon and the lowest total spin.

* `BraidKnotOctonion/StrandWalks.lean` has the shares of a bond in a group of two, three, four and six
  strands: `1`, `1/2`, `1/2`, `2/5`, at every `q`.
* `share_of_group`: if at most four nucleons are all bonded to each other, a bond has share `1/2`
  when its two nucleons have a common neighbour and `1` when they have none. The answer does not
  depend on which largest set is used, and such a set exists (`exists_group`).
* `fcc_cliqueFree`, `fcc_triangle_extends`: in the face-centred cubic lattice at most four sites are
  all neighbours of each other, and every triangle lies in such a set of four. So in the full lattice
  the group is a tetrahedron, and never an octahedron.
* `bond_share_fcc`: the rule on any finite or infinite set of lattice sites. `bond_largest_group`:
  these statements together.

What is not derived: the rule itself. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondLargestGroup

open BraidKnotOctonion.CupCapTrace BraidKnotOctonion.StrandWalks

section Graph

variable {V : Type*} [DecidableEq V] (G : SimpleGraph V)

/-- A largest set around the bond `u v` in which all nucleons are bonded to each other: no further
nucleon is bonded to all of them. -/
structure IsGroup (u v : V) (S : Finset V) : Prop where
  clique : G.IsClique S
  left : u ∈ S
  right : v ∈ S
  largest : ∀ w, ¬ ∀ x ∈ S, G.Adj w x

variable {G}

/-- If at most four nucleons are all bonded to each other, every bond has a group. -/
theorem exists_group (h5 : G.CliqueFree 5) {u v : V} (huv : G.Adj u v) :
    ∃ S, IsGroup G u v S := by
  by_contra hno
  push Not at hno
  have step : ∀ n : ℕ, ∃ S : Finset V, G.IsClique S ∧ u ∈ S ∧ v ∈ S ∧ S.card = n + 2 := by
    intro n
    induction n with
    | zero =>
      refine ⟨{u, v}, ?_, by simp, by simp, Finset.card_pair huv.ne⟩
      rw [Finset.coe_pair]
      exact SimpleGraph.isClique_pair.mpr fun _ => huv
    | succ n ih =>
      obtain ⟨S, hc, hu, hv, hn⟩ := ih
      by_contra hS
      refine hno S ⟨hc, hu, hv, fun w hw => hS ⟨insert w S, ?_, by simp [hu], by simp [hv], ?_⟩⟩
      · rw [Finset.coe_insert]
        exact hc.insert fun x hx _ => hw x hx
      · rw [Finset.card_insert_of_notMem fun hm => (hw w hm).ne rfl, hn]
  obtain ⟨S, hc, -, -, hn⟩ := step 3
  exact h5 S ⟨hc, hn⟩

/-- A group has two members exactly when the two nucleons have no common neighbour. -/
theorem card_eq_two_iff {u v : V} (huv : G.Adj u v) {S : Finset V} (hS : IsGroup G u v S) :
    S.card = 2 ↔ ¬ ∃ w, G.Adj w u ∧ G.Adj w v := by
  have hsub : ({u, v} : Finset V) ⊆ S := by
    intro x hx
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact hS.left
    · rw [Finset.mem_singleton.mp hx]; exact hS.right
  constructor
  · rintro h2 ⟨w, hwu, hwv⟩
    have he := Finset.eq_of_subset_of_card_le hsub (by rw [h2, Finset.card_pair huv.ne])
    refine hS.largest w fun x hx => ?_
    rw [← he] at hx
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact hwu
    · rw [Finset.mem_singleton.mp hx]; exact hwv
  · intro hno
    have he : S = {u, v} := by
      refine Finset.Subset.antisymm (fun x hx => ?_) hsub
      by_contra hx'
      rw [Finset.mem_insert, Finset.mem_singleton, not_or] at hx'
      exact hno ⟨x, hS.clique hx hS.left hx'.1, hS.clique hx hS.right hx'.2⟩
    rw [he, Finset.card_pair huv.ne]

/-- **The share of a bond read on its largest group.** It is one half when the two nucleons have a
common neighbour and one when they have none. -/
theorem share_of_group {K : Type*} [CommRing K] (h5 : G.CliqueFree 5) {u v : V} (huv : G.Adj u v)
    {S : Finset V} (hS : IsGroup G u v S) {s : K} (hs : IsShare S.card (S.card % 2) s) :
    ((∃ w, G.Adj w u ∧ G.Adj w v) → 2 * s = 1) ∧ ((¬ ∃ w, G.Adj w u ∧ G.Adj w v) → s = 1) := by
  have hle : S.card ≤ 4 := by
    by_contra hlt
    obtain ⟨T, hT, hc⟩ := Finset.exists_subset_card_eq (show 5 ≤ S.card by omega)
    exact h5 T ⟨hS.clique.subset (by exact_mod_cast hT), hc⟩
  have hge : 2 ≤ S.card := by
    rw [← Finset.card_pair huv.ne]
    refine Finset.card_le_card fun x hx => ?_
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact hS.left
    · rw [Finset.mem_singleton.mp hx]; exact hS.right
  have h2 := card_eq_two_iff huv hS
  constructor
  · intro hw
    have hne : S.card ≠ 2 := fun h => h2.mp h hw
    have : S.card = 3 ∨ S.card = 4 := by omega
    rcases this with h | h <;> rw [h] at hs
    · exact share_three hs
    · exact share_four hs
  · intro hw
    rw [h2.mpr hw] at hs
    exact share_two hs

end Graph

section Fcc

theorem fccNN_neg : ∀ v ∈ fccNN, -v ∈ fccNN := by decide +kernel

/-- The nearest-neighbour graph of the face-centred cubic lattice. -/
def fcc : SimpleGraph (ℤ × ℤ × ℤ) where
  Adj p r := r - p ∈ fccNN
  symm := ⟨fun p r h => by have := fccNN_neg _ h; rwa [neg_sub] at this⟩
  loopless := ⟨fun p h => by rw [sub_self] at h; exact absurd h (by decide)⟩

/-- No four nearest-neighbour vectors are all neighbours of each other. -/
theorem fcc_no_five : ∀ a ∈ fccNN, ∀ b ∈ fccNN, b - a ∈ fccNN → ∀ c ∈ fccNN, c - a ∈ fccNN →
    c - b ∈ fccNN → ∀ d ∈ fccNN, d - a ∈ fccNN → d - b ∈ fccNN → ¬ d - c ∈ fccNN := by
  decide +kernel

/-- **At most four sites are all neighbours of each other.** An octahedron is therefore not a group. -/
theorem fcc_cliqueFree : fcc.CliqueFree 5 := by
  rw [SimpleGraph.cliqueFree_iff_isEmpty_copy_top_fin]
  refine ⟨fun f => ?_⟩
  have h : ∀ i j : Fin 5, i ≠ j → f j - f i ∈ fccNN := fun i j hij => f.toHom.map_rel hij
  have e : ∀ i j : Fin 5, (f j - f 0) - (f i - f 0) = f j - f i := fun i j => by abel
  exact fcc_no_five (f 1 - f 0) (h 0 1 (by decide)) (f 2 - f 0) (h 0 2 (by decide))
    (by rw [e]; exact h 1 2 (by decide)) (f 3 - f 0) (h 0 3 (by decide))
    (by rw [e]; exact h 1 3 (by decide)) (by rw [e]; exact h 2 3 (by decide))
    (f 4 - f 0) (h 0 4 (by decide)) (by rw [e]; exact h 1 4 (by decide))
    (by rw [e]; exact h 2 4 (by decide)) (by rw [e]; exact h 3 4 (by decide))

/-- **Every triangle of the lattice lies in a tetrahedron**, and every edge lies in a triangle. So a
group in the full lattice has four members. -/
theorem fcc_triangle_extends : ∀ v ∈ fccNN, (∃ w ∈ fccNN, w - v ∈ fccNN) ∧
    ∀ w ∈ fccNN, w - v ∈ fccNN → ∃ x ∈ fccNN, x - v ∈ fccNN ∧ x - w ∈ fccNN := by
  decide +kernel

/-- **The rule on any set of lattice sites.** A bond has a largest group. Whichever is used, the share
is one half if some third occupied site is next to both ends, and one if there is none. -/
theorem bond_share_fcc {K : Type*} [CommRing K] (A : Set (ℤ × ℤ × ℤ)) {u v : A}
    (huv : (fcc.induce A).Adj u v) :
    (∃ S, IsGroup (fcc.induce A) u v S) ∧
      ∀ (S : Finset A) (s : K), IsGroup (fcc.induce A) u v S → IsShare S.card (S.card % 2) s →
        ((∃ w, (fcc.induce A).Adj w u ∧ (fcc.induce A).Adj w v) → 2 * s = 1) ∧
        ((¬ ∃ w, (fcc.induce A).Adj w u ∧ (fcc.induce A).Adj w v) → s = 1) := by
  have h5 : (fcc.induce A).CliqueFree 5 :=
    fcc_cliqueFree.comap ⟨(SimpleGraph.Embedding.induce A).toCopy⟩
  exact ⟨exists_group h5 huv, fun S s hS hs => share_of_group h5 huv hS hs⟩

/-- **The rule in one statement**: the share on any set of lattice sites, at most four sites that are
all neighbours of each other, and every triangle in a set of four. -/
theorem bond_largest_group {K : Type*} [CommRing K] (A : Set (ℤ × ℤ × ℤ)) :
    (∀ u v : A, (fcc.induce A).Adj u v → (∃ S, IsGroup (fcc.induce A) u v S) ∧
      ∀ (S : Finset A) (s : K), IsGroup (fcc.induce A) u v S → IsShare S.card (S.card % 2) s →
        ((∃ w, (fcc.induce A).Adj w u ∧ (fcc.induce A).Adj w v) → 2 * s = 1) ∧
        ((¬ ∃ w, (fcc.induce A).Adj w u ∧ (fcc.induce A).Adj w v) → s = 1)) ∧
      fcc.CliqueFree 5 ∧
      ∀ v ∈ fccNN, (∃ w ∈ fccNN, w - v ∈ fccNN) ∧
        ∀ w ∈ fccNN, w - v ∈ fccNN → ∃ x ∈ fccNN, x - v ∈ fccNN ∧ x - w ∈ fccNN :=
  ⟨fun _ _ h => bond_share_fcc A h, fcc_cliqueFree, fcc_triangle_extends⟩

end Fcc

end QOU.Nuclear.BondLargestGroup
