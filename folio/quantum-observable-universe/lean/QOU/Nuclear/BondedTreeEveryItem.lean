import QOU.Nuclear.BondedNucleusElement

/-!
# The trace of a tree of nucleons: every item in one theorem

`bonded_tree_every_item` states together, for a Markov trace on a braided tower with the quadratic
relation at the unit `q`: the square and the trace of a bond, the trace of `n + 1` nucleons tied by
`n` bonds for every choice of the transports, and the same trace when `(q² + 1) z = q³`.
-/

namespace QOU.Nuclear.BondedNucleusElement

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **The trace of a bonded tree.** -/
theorem bonded_tree_every_item (T : MarkovTrace R A) [BraidedTower T] {q qi : R} (hq : q * qi = 1)
    (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (t : ∀ k, Transport T k) :
    (∀ k, bondAt T q (t k) * bondAt T q (t k) = (q + qi) • bondAt T q (t k) ∧
      T.tr (bondAt T q (t k)) = q - T.z) ∧
    (∀ n, T.tr (bondedTree T q (nucleon T) t n) =
      (q - T.z) ^ n * T.tr (nucleon T 0) ^ (n + 1)) ∧
    ((q ^ 2 + 1) * T.z = q ^ 3 → ∀ n, (q ^ 2 + 1) ^ n * T.tr (bondedTree T q (nucleon T) t n) =
      q ^ n * T.tr (nucleon T 0) ^ (n + 1)) := by
  have hb : ∀ n, T.tr (bondedTree T q (nucleon T) t n) =
      (q - T.z) ^ n * T.tr (nucleon T 0) ^ (n + 1) := fun n => by
    rw [tr_bondedTree T q (nucleon T) t (nucleon_low T hquad) (nucleon_up T hquad),
      Finset.prod_congr rfl fun k _ => tr_nucleon T hquad k, Finset.prod_const, Finset.card_range]
  refine ⟨fun k => ⟨bondAt_sq T hq (t k) (hquad _), tr_bondAt T q (t k)⟩, hb, fun hz n => ?_⟩
  rw [hb, ← mul_assoc, ← mul_pow]
  congr 2
  linear_combination -hz

end QOU.Nuclear.BondedNucleusElement
