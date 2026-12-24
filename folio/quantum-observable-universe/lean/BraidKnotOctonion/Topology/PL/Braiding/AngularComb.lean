-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularEvents

set_option autoImplicit false

/-!
# The word of a braid in general position is read from its combinatorics

Two angular closed braids in general position, with the same number of half-planes and the same
permutation, read the same word when, in every sector, the same pairs swap, the swaps are met in
the same order, and every swap has the same letter (the number of strands inside its inner strand
where it is met, and its sign). Each is read through any cut that separates its swaps.

This is the statement that the word is **locally constant**: along a motion of the data, these are
signs of functions of the motion, so they change only where one of them vanishes, at a wall.

## What is a THEOREM here

* `AngRead.word_cut_eq_of_comb` — the same swaps, order and letters give the same word.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.AngRead

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D D' : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

/-- **The same swaps, met in the same order, with the same letters, give the same word.** -/
theorem word_cut_eq_of_comb {N N' : ℕ} {c c' : ℕ → 𝕜} (hN : 1 ≤ N) (hc0 : c 0 = 0)
    (hcN : c N = 1) (hmono : ∀ a b, a < b → b ≤ N → c a < c b)
    (hG : Generic (M * N) σ (cutDat M N c σ D)) (hN' : 1 ≤ N') (hc0' : c' 0 = 0)
    (hcN' : c' N' = 1) (hmono' : ∀ a b, a < b → b ≤ N' → c' a < c' b)
    (hG' : Generic (M * N') σ (cutDat M N' c' σ D'))
    (hS : ∀ i, i < M → ∀ x : Fin (m + 1) × Fin (m + 1),
      Swaps M σ D i x.1 x.2 ↔ Swaps M σ D' i x.1 x.2)
    (hT : ∀ i, i < M → ∀ x y : Fin (m + 1) × Fin (m + 1), Swaps M σ D i x.1 x.2 →
      Swaps M σ D i y.1 y.2 →
        (meet M σ D i x.1 x.2 < meet M σ D i y.1 y.2 ↔
          meet M σ D' i x.1 x.2 < meet M σ D' i y.1 y.2))
    (hL : ∀ i, i < M → ∀ x : Fin (m + 1) × Fin (m + 1), Swaps M σ D i x.1 x.2 →
      evLetter M σ D i x = evLetter M σ D' i x) :
    word (M * N) σ (cutDat M N c σ D) = word (M * N') σ (cutDat M N' c' σ D') := by
  unfold word
  rw [filterMap_range_mul, filterMap_range_mul]
  refine List.flatMap_congr fun i hi => ?_
  have hi' := List.mem_range.1 hi
  rw [sector_word_cut hN hc0 hcN hmono hG hi', sector_word_cut hN' hc0' hcN' hmono' hG' hi']
  have hmem := mem_evList hN hc0 hcN hmono hG hi'
  have hmem' := mem_evList hN' hc0' hcN' hmono' hG' hi'
  have heq : evList M N c σ D i = evList M N' c' σ D' i := by
    refine eq_of_pairwise_key (fun x => meet M σ D' i x.1 x.2) ?_
      (evList_sorted hN' hc0' hcN' hmono' hG' hi') fun x => (hmem x).trans ((hS i hi' x).trans
        (hmem' x).symm)
    exact (evList_sorted hN hc0 hcN hmono hG hi').imp_of_mem fun hx hy h =>
      (hT i hi' _ _ ((hmem _).1 hx) ((hmem _).1 hy)).1 h
  rw [heq]
  exact List.filterMap_congr fun x hx => hL i hi' x ((hS i hi' x).2 ((hmem' x).1 hx))

end QOU.MathlibExt.PL.AngRead
