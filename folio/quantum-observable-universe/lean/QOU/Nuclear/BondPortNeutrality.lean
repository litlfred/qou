import QOU.Nuclear.BondFundamentalPortConjecture

/-!
# Bond port count from the density-web valence rule

Premise (corpus, `prop:ckm-web-port-cap-and-mode-sum` item 1): a density node is a `(3,3)`-web with
`6` ports, `3` outgoing and `3` incoming, and is colour-neutral: `out - in ≡ 0 (mod 3)`. Here that is
`Neutral out in := out % 3 = in % 3`.

Results (no data, no instance of `BondUsesOneFundamentalPort`):

* `bond_one_strand_not_neutral`: a two-node connected web with a single strand violates the rule at
  both ends; `bond_two_strands_are_a_pair`: with two strands the only neutral split is one each way.
* `single_strand_degree_*`: if every bond is one oriented strand, a node of degree `1` or `5` cannot
  be neutral, a node of degree `3` is a pure source or sink, and degree `≥ 7` exceeds the six ports.
* `k4_no_single_strand_orientation`: `K₄` (the corpus's `⁴He`) has no neutral single-strand
  orientation.
* `circulant_k3/k5/k7_neutral`: `K₃`, `K₅`, `K₇` do have one (cyclic tournaments).

Scope: this excludes W6 as a model of the two-body (edge) term (scope b; invariant = triality of the
port multiset). It does not exclude single strands inside oriented cycles (faces), and it does not
say the missing per-contact binding is absent.
-/

namespace QOU.Nuclear.BondPortNeutrality

/-- Colour neutrality of a node's port multiset: outgoing minus incoming `≡ 0 (mod 3)`. -/
def Neutral (o i : ℕ) : Prop := o % 3 = i % 3

instance (o i : ℕ) : Decidable (Neutral o i) := inferInstanceAs (Decidable (o % 3 = i % 3))

/-- One strand between two nodes cannot be neutral at its ends. -/
theorem bond_one_strand_not_neutral :
    ∀ a b : ℕ, a + b = 1 → ¬ Neutral a b := by
  intro a b h hn; unfold Neutral at hn; omega

/-- Two strands: the only neutral split is one in each direction (a conjugate pair). -/
theorem bond_two_strands_are_a_pair :
    ∀ a b : ℕ, a + b = 2 → Neutral a b → a = 1 ∧ b = 1 := by
  intro a b h hn; unfold Neutral at hn; omega

/-- Degree `1` and degree `5` single-strand nodes are never neutral on `3 + 3` ports. -/
theorem single_strand_degree_one_five (o i : ℕ) (ho : o ≤ 3) (hi : i ≤ 3)
    (h : o + i = 1 ∨ o + i = 5) : ¬ Neutral o i := by
  unfold Neutral; omega

/-- A neutral degree-`3` single-strand node is a pure source or a pure sink. -/
theorem single_strand_degree_three (o i : ℕ) (ho : o ≤ 3) (_hi : i ≤ 3)
    (h : o + i = 3) (hn : Neutral o i) : (o = 3 ∧ i = 0) ∨ (o = 0 ∧ i = 3) := by
  unfold Neutral at hn; omega

/-- Degree at most `6`: more than six single strands do not fit the ports. -/
theorem single_strand_degree_le_six (o i : ℕ) (ho : o ≤ 3) (hi : i ≤ 3) : o + i ≤ 6 := by omega

/-- `K₄` with one oriented strand per edge (`true` = lower index to higher, edges
`01 02 03 12 13 23`): no orientation makes every node neutral. -/
def k4Out (a b c d e f : Bool) : Fin 4 → ℕ
  | 0 => a.toNat + b.toNat + c.toNat
  | 1 => (!a).toNat + d.toNat + e.toNat
  | 2 => (!b).toNat + (!d).toNat + f.toNat
  | 3 => (!c).toNat + (!e).toNat + (!f).toNat

theorem k4_no_single_strand_orientation :
    ∀ a b c d e f : Bool, ¬ (∀ v : Fin 4, Neutral (k4Out a b c d e f v) (3 - k4Out a b c d e f v)) := by
  decide

/-- Cyclic tournament on `n` nodes: `u → v` when `v - u ∈ {1,…,(n-1)/2}`. -/
def circ (n : ℕ) [NeZero n] (u v : Fin n) : Bool := decide (1 ≤ (v - u).val ∧ (v - u).val ≤ (n - 1) / 2)

theorem circulant_k3_neutral :
    (∀ u v : Fin 3, u ≠ v → circ 3 u v = !circ 3 v u) ∧
    ∀ u : Fin 3, Neutral ((Finset.univ.filter fun v => v ≠ u ∧ circ 3 u v = true).card)
      ((Finset.univ.filter fun v => v ≠ u ∧ circ 3 v u = true).card) := by decide

theorem circulant_k5_neutral :
    (∀ u v : Fin 5, u ≠ v → circ 5 u v = !circ 5 v u) ∧
    ∀ u : Fin 5, Neutral ((Finset.univ.filter fun v => v ≠ u ∧ circ 5 u v = true).card)
      ((Finset.univ.filter fun v => v ≠ u ∧ circ 5 v u = true).card) := by decide

theorem circulant_k7_neutral :
    (∀ u v : Fin 7, u ≠ v → circ 7 u v = !circ 7 v u) ∧
    ∀ u : Fin 7, Neutral ((Finset.univ.filter fun v => v ≠ u ∧ circ 7 u v = true).card)
      ((Finset.univ.filter fun v => v ≠ u ∧ circ 7 v u = true).card) := by decide

end QOU.Nuclear.BondPortNeutrality
