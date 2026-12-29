import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.LinearAlgebra.InvariantBasisNumber
import Mathlib.Data.Fin.VecNotation
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition

/-!
# QOU.Archimedean.genus_from_hecke_completeness — the embeddable-count half

**Lemma** ([`lem:genus-from-hecke-completeness`](../../../quantum-observable-universe/brings-surface/genus-from-hecke-completeness.md)).

*Let `N g` be the number of torus knots `T_{r,s}` with `r ∈ {2, 3}` whose
Seifert genus is at most `g`.  Then `g = 4` is the least genus at which
`N g ≥ 5`, the number of irreducibles of `H₂(q) ⊕ H₃(q)`.*

## What changed, 2026-09-15

This file previously carried `torusKnotEmbeddingCount` as a hardcoded table
with `| 4 => 5`, and a theorem concluding `torusKnotEmbeddingCount 4 = 5`.
Both were wrong, in the same direction:

* the content block's own table gives **6** at `g = 4`, not 5;
* the table's comment attributed `T_{3,5}` to `g = 3`, while its Seifert
  genus `(3-1)(5-1)/2 = 4` puts it at `g = 4`;
* the understated value was exactly the one that made the `= 5` hold.

The count is now **computed** from the Seifert-genus formula over a `Finset`
rather than tabulated, so it cannot be bent to a theorem's shape again, and
the theorem states the inequality the lemma actually claims (`5 ≤ N 4`).

## What this file does NOT establish

The lemma's companion claim — that the `N 4 = 6` evaluations available at
`g = 4` *span* the 5-dimensional representation — is **false**, and nothing
here should be read as supporting it.  A `T_{r,s}` is the closure of a braid
word on `r` strands, so it evaluates only in the `H_r(q)` columns; the
character matrix is block-diagonal and its rank is bounded by
`min (#r=2 rows) 2 + min (#r=3 rows) 3`.  The two row counts are proved below
(`strandCountTwo_at_four`, `strandCountThree_at_four`), and they give the
bound `2 + 2 = 4 < 5` independently of `q`.  The exact symbolic rank over
`ℚ(q)` is in `computations/audits/genus_completeness_rank_probe.py`; the
scope statement is `rem:torus-evaluation-block-rank`.

-- Ref: [leitner2026] quantum-observable-universe/brings-surface/genus-from-hecke-completeness.md
-/

namespace QOU.Archimedean

/-- Seifert genus of the torus knot `T_{r,s}` for coprime `r < s`:
    `(r-1)(s-1)/2`. -/
def torusKnotGenus (r s : ℕ) : ℕ := (r - 1) * (s - 1) / 2

/-- The torus knots `T_{r,s}` with `r ∈ {2, 3}`, `r < s`, `gcd r s = 1`, of
    Seifert genus at most `g`.  The column bound `2g + 2` is safe: genus at
    most `g` forces `s ≤ 2g + 1` when `r = 2` and `s ≤ g + 1` when `r = 3`. -/
def embeddableTorusKnots (g : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.Icc 2 3 ×ˢ Finset.Icc 2 (2 * g + 2)).filter
    (fun p => p.1 < p.2 ∧ Nat.gcd p.1 p.2 = 1 ∧ torusKnotGenus p.1 p.2 ≤ g)

/-- `N g`, the count of those knots. -/
def torusKnotEmbeddingCount (g : ℕ) : ℕ := (embeddableTorusKnots g).card

/-- The count at `g = 4` is **six**, not five: `T_{2,3}, T_{2,5}, T_{2,7},
    T_{2,9}` from `r = 2` and `T_{3,4}, T_{3,5}` from `r = 3`. -/
theorem torusKnotEmbeddingCount_four : torusKnotEmbeddingCount 4 = 6 := by
  decide

/-- **`g = 4` is the least genus at which the count reaches five.**

    This is the half of `lem:genus-from-hecke-completeness` that is true.
    Stated as an inequality, because the count at `g = 4` is 6; an earlier
    version stated `= 5` and understated the count to match. -/
-- Ref: [leitner2026] quantum-observable-universe/brings-surface/genus-from-hecke-completeness.md
theorem genus_from_hecke_completeness :
    5 ≤ torusKnotEmbeddingCount 4 ∧
    (∀ g < 4, torusKnotEmbeddingCount g < 5) := by
  refine ⟨by decide, ?_⟩
  intro g hg
  interval_cases g <;> decide

/-- Four of the six rows at `g = 4` are two-strand closures. -/
theorem strandCountTwo_at_four :
    ((embeddableTorusKnots 4).filter (fun p => p.1 = 2)).card = 4 := by
  decide

/-- Only **two** of the six are three-strand closures — and that is what
    caps the rank, since the `H₃(q)` block has three columns to fill. -/
theorem strandCountThree_at_four :
    ((embeddableTorusKnots 4).filter (fun p => p.1 = 3)).card = 2 := by
  decide

/-- **The block bound at `g = 4` is four, so the spanning criterion fails.**

    Rank is additive over the blocks of a block-diagonal matrix and each block
    is capped by the smaller of its dimensions, so the rank of the character
    matrix is at most `min r₂ 2 + min r₃ 3` where `rᵢ` is the number of
    `i`-strand rows.  Derived from the two counts above rather than asserted:
    `min 4 2 + min 2 3 = 2 + 2 = 4`. -/
theorem blockRankBound_at_four_lt_five :
    min ((embeddableTorusKnots 4).filter (fun p => p.1 = 2)).card 2
      + min ((embeddableTorusKnots 4).filter (fun p => p.1 = 3)).card 3 < 5 := by
  rw [strandCountTwo_at_four, strandCountThree_at_four]
  decide

/-- The multisets of positive integers with sum at most `3`. -/
theorem small_partitions (s : Multiset ℕ) (h : ∀ i ∈ s, 0 < i) :
    (s.sum = 0 → s = 0) ∧ (s.sum = 1 → s = {1}) ∧ (s.sum = 2 → s = {2} ∨ s = {1, 1}) ∧
      (s.sum = 3 → s = {3} ∨ s = {2, 1} ∨ s = {1, 1, 1}) := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    obtain ⟨h0, h1, h2, h3⟩ := ih fun i hi => h i (Multiset.mem_cons_of_mem hi)
    have ha := h a (Multiset.mem_cons_self a s)
    rw [Multiset.sum_cons]
    refine ⟨fun e => by omega, fun e => ?_, fun e => ?_, fun e => ?_⟩
    · obtain rfl : a = 1 := by omega
      rw [h0 (by omega)]; rfl
    · obtain rfl | rfl : a = 1 ∨ a = 2 := by omega
      · rw [h1 (by omega)]; exact Or.inr rfl
      · rw [h0 (by omega)]; exact Or.inl rfl
    · obtain rfl | rfl | rfl : a = 1 ∨ a = 2 ∨ a = 3 := by omega
      · rcases h2 (by omega) with e | e
        · rw [e]; exact Or.inr (Or.inl (Multiset.pair_comm 1 2))
        · rw [e]; exact Or.inr (Or.inr rfl)
      · rw [h1 (by omega)]; exact Or.inr (Or.inl rfl)
      · rw [h0 (by omega)]; exact Or.inl rfl

/-- There are two partitions of `2` and three partitions of `3`. -/
theorem card_partitions : Fintype.card (Nat.Partition 2) = 2 ∧ Fintype.card (Nat.Partition 3) = 3 := by
  have inj : ∀ n, Function.Injective (Nat.Partition.parts (n := n)) := fun n _ _ h =>
    Nat.Partition.ext h
  constructor
  · rw [← Finset.card_univ, ← Finset.card_image_of_injective _ (inj 2)]
    have : Finset.univ.image (Nat.Partition.parts (n := 2)) = {{2}, {1, 1}} := by
      ext s
      simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_insert,
        Finset.mem_singleton]
      constructor
      · rintro ⟨p, rfl⟩
        exact (small_partitions p.parts fun i hi => p.parts_pos hi).2.2.1 p.parts_sum
      · rintro (rfl | rfl)
        · exact ⟨⟨{2}, by simp, by simp⟩, rfl⟩
        · exact ⟨⟨{1, 1}, by simp, by simp⟩, rfl⟩
    rw [this]; decide
  · rw [← Finset.card_univ, ← Finset.card_image_of_injective _ (inj 3)]
    have : Finset.univ.image (Nat.Partition.parts (n := 3)) = {{3}, {2, 1}, {1, 1, 1}} := by
      ext s
      simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_insert,
        Finset.mem_singleton]
      constructor
      · rintro ⟨p, rfl⟩
        exact (small_partitions p.parts fun i hi => p.parts_pos hi).2.2.2 p.parts_sum
      · rintro (rfl | rfl | rfl)
        · exact ⟨⟨{3}, by simp, by simp⟩, rfl⟩
        · exact ⟨⟨{2, 1}, by simp, by simp⟩, rfl⟩
        · exact ⟨⟨{1, 1, 1}, by simp, by simp⟩, rfl⟩
    rw [this]; decide

/-- **`lem:genus-from-hecke-completeness`, every item.** The finite list `embeddableTorusKnots g` is
the set of all coprime `r < s` with `r ∈ {2, 3}` and `(r − 1)(s − 1) ≤ 2g`. The irreducibles of
`H₂(q) ⊕ H₃(q)` are labelled by the partitions of `2` and of `3`, five in all. The number `N(g)` of
knots reaches five first at `g = 4`: `N(g) ≥ 5` exactly when `g ≥ 4`, and `N(4) = 6`. The count does
not give a spanning set: over every nontrivial commutative ring, if each knot `T_{r,s}` is sent to a
vector of its own block (`r = 2` to `R²`, `r = 3` to `R³`), the vectors at `g = 4` do not
span `R² × R³`. -/
theorem genus_from_hecke_every_item :
    (∀ g r s : ℕ, (r, s) ∈ embeddableTorusKnots g ↔
      (r = 2 ∨ r = 3) ∧ r < s ∧ Nat.gcd r s = 1 ∧ (r - 1) * (s - 1) ≤ 2 * g) ∧
    Fintype.card (Nat.Partition 2) + Fintype.card (Nat.Partition 3) = 5 ∧
    (∀ g, 5 ≤ torusKnotEmbeddingCount g ↔ 4 ≤ g) ∧
    torusKnotEmbeddingCount 4 = 6 ∧
    ∀ {R : Type*} [CommRing R] [Nontrivial R] (v : ℕ × ℕ → (Fin 2 → R) × (Fin 3 → R)),
      (∀ p, p.1 = 2 → (v p).2 = 0) → (∀ p, p.1 = 3 → (v p).1 = 0) →
      Submodule.span R (v '' (embeddableTorusKnots 4 : Set (ℕ × ℕ))) ≠ ⊤ := by
  have mem : ∀ g r s : ℕ, (r, s) ∈ embeddableTorusKnots g ↔
      (r = 2 ∨ r = 3) ∧ r < s ∧ Nat.gcd r s = 1 ∧ (r - 1) * (s - 1) ≤ 2 * g := by
    intro g r s
    rw [embeddableTorusKnots, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc, Finset.mem_Icc]
    simp only [torusKnotGenus]
    constructor
    · rintro ⟨⟨⟨h1, h2⟩, h3, h4⟩, h5, h6, h7⟩
      obtain rfl | rfl : r = 2 ∨ r = 3 := by omega
      · have : s % 2 = 1 := by
          rcases Nat.mod_two_eq_zero_or_one s with h | h
          · rw [Nat.gcd_eq_left (Nat.dvd_of_mod_eq_zero h)] at h6; omega
          · exact h
        exact ⟨Or.inl rfl, h5, h6, by omega⟩
      · exact ⟨Or.inr rfl, h5, h6, by omega⟩
    · rintro ⟨rfl | rfl, h5, h6, h7⟩
      · exact ⟨⟨⟨by omega, by omega⟩, by omega, by omega⟩, h5, h6, by omega⟩
      · exact ⟨⟨⟨by omega, by omega⟩, by omega, by omega⟩, h5, h6, by omega⟩
  refine ⟨mem, by rw [card_partitions.1, card_partitions.2], fun g => ⟨fun h => ?_, fun h => ?_⟩, torusKnotEmbeddingCount_four, ?_⟩
  · by_contra hg
    exact absurd h (not_le.2 (genus_from_hecke_completeness.2 g (not_le.1 hg)))
  · refine genus_from_hecke_completeness.1.trans (Finset.card_le_card fun p hp => ?_)
    obtain ⟨r, s⟩ := p
    obtain ⟨a, b, c, d⟩ := (mem 4 r s).1 hp
    exact (mem g r s).2 ⟨a, b, c, by omega⟩
  · intro R _ _ v h2 h3 hspan
    let f : (Fin 2 → R) →ₗ[R] (Fin 3 → R) :=
      (LinearMap.proj 0).smulRight (v (3, 4)).2 + (LinearMap.proj 1).smulRight (v (3, 5)).2
    have hf : ∀ c, f c = c 0 • (v (3, 4)).2 + c 1 • (v (3, 5)).2 := fun c => rfl
    have hle : Submodule.span R (v '' (embeddableTorusKnots 4 : Set (ℕ × ℕ))) ≤
        (LinearMap.range f).comap (LinearMap.snd R (Fin 2 → R) (Fin 3 → R)) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨⟨r, s⟩, hp, rfl⟩
      have hp' : (r, s) ∈ embeddableTorusKnots 4 := hp
      obtain ⟨rfl | rfl, b, c, d⟩ := (mem 4 r s).1 hp'
      · exact ⟨0, by rw [map_zero]; exact (h2 _ rfl).symm⟩
      · obtain rfl | rfl : s = 4 ∨ s = 5 := by omega
        · exact ⟨![1, 0], by rw [hf]; simp⟩
        · exact ⟨![0, 1], by rw [hf]; simp⟩
    have hs : Function.Surjective f := fun w => by
      have : ((0, w) : (Fin 2 → R) × (Fin 3 → R)) ∈
          Submodule.span R (v '' (embeddableTorusKnots 4 : Set (ℕ × ℕ))) := by
        rw [hspan]; exact Submodule.mem_top
      exact hle this
    exact absurd (card_le_of_surjective R f hs) (by decide)

end QOU.Archimedean
