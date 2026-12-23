-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularRead

set_option autoImplicit false

/-!
# The word sees only the order of the strands and the signs of the swaps

Two generic angular closed braids with the same number of half-planes and the same permutation
read the same word when, on every half-plane, their strands come in the same order of `Y`, and
every swap has the same sign. This is the combinatorial half of the openness of genericity: the
order of `Y` on the half-planes and the signs of `det2` at the swaps are strict inequalities,
so they survive every small enough move of the data.

## What is a THEOREM here

* `AngRead.word_of_order` — the same order on every half-plane and the same signs give the same
  word.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace AngRead

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D D' : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

section order

variable (hY : ∀ k, k < M → ∀ p q, (D p k).1 < (D q k).1 ↔ (D' p k).1 < (D' q k).1)
include hY

lemma next_order {k : ℕ} (hk : k < M) (p q : Fin (m + 1)) :
    (angDataNext M σ D p k).1 < (angDataNext M σ D q k).1 ↔
      (angDataNext M σ D' p k).1 < (angDataNext M σ D' q k).1 := by
  unfold angDataNext
  split_ifs with h
  · exact hY _ h p q
  · exact hY 0 (by omega) _ _

lemma swaps_order {k : ℕ} (hk : k < M) (p q : Fin (m + 1)) :
    Swaps M σ D k p q ↔ Swaps M σ D' k p q := by
  unfold Swaps; rw [hY k hk, next_order hY hk]

lemma rank_order {k : ℕ} (hk : k < M) (p : Fin (m + 1)) : rank D k p = rank D' k p := by
  unfold rank; congr 1; ext q; simp only [Finset.mem_filter, Finset.mem_univ, true_and, hY k hk]

/-- **The same order on every half-plane and the same signs give the same word.** -/
theorem word_of_order (hG : Generic M σ D) (hG' : Generic M σ D')
    (hO : ∀ k, k < M → ∀ p q, Swaps M σ D k p q → innerOver M σ D k p q = innerOver M σ D' k p q) :
    word M σ D' = word M σ D := by
  unfold word
  refine List.filterMap_congr fun k hk => ?_
  have hk' := List.mem_range.1 hk
  by_cases hs : ∃ p q, Swaps M σ D k p q
  · obtain ⟨p, q, hpq⟩ := hs
    rw [letter_of_swaps hG' hk' ((swaps_order hY hk' p q).1 hpq), letter_of_swaps hG hk' hpq,
      hO k hk' p q hpq]
    congr 3
    exact (rank_order hY hk' p).symm
  · rw [letter_of_not k fun p q h => hs ⟨p, q, (swaps_order hY hk' p q).2 h⟩,
      letter_of_not k fun p q h => hs ⟨p, q, h⟩]

end order

end AngRead

end QOU.MathlibExt.PL
