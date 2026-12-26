-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollAngular

set_option autoImplicit false

/-!
# Reading a braid word off an angular closed braid

An angular closed braid on `m + 1` strands has `M` half-planes and projective data
`D p k = (Y, Z)`: strand `p` meets half-plane `k` at the point `Y⁻¹ (d k, Z)`. A larger `Y` is a
smaller radius. On each half-plane the strands are ranked from the axis outwards: the **rank**
of `p` is the number of strands with a larger `Y`, so rank `0` is innermost.

In sector `k`, from half-plane `k` to the next, strand `p` **swaps outwards past** `q` when
`p` is inside `q` at the start and outside at the end. The data run straight across the sector,
so a pair swaps at most once. The braid is **generic** when `Y` is injective on every
half-plane and every sector has at most one swapping pair. That pair is then adjacent in rank,
and the sector reads one letter `σ_i^{±1}`, where `i` is the rank of the inner strand `p`. The
sign records which strand passes over. With differences `Yd, Zd` of `p` minus `q` at the two ends,
the `Y`s are equal at the parameter `t = Yd₀ / (Yd₀ - Yd₁)`, and there `Zd` has the sign of
`det2 (Yd₀, Zd₀) (Yd₁, Zd₁)`. The letter is positive when that is positive, so the inner strand
passes over. A sector without a swap reads nothing.

## What is a DEFINITION here

* `AngRead.rank M D k p` — the number of strands inside `p` on half-plane `k`.
* `AngRead.Swaps M σ D k p q` — `p` swaps outwards past `q` in sector `k`.
* `AngRead.Generic M σ D` — `Y` injective on each half-plane, at most one swap per sector.
* `AngRead.innerOver M σ D k p q` — the inner strand passes over.
* `AngRead.letter M σ D k` — the letter read in sector `k`, if any.
* `AngRead.word M σ D` — the letters of sectors `0, …, M - 1`.

## What is a THEOREM here

* `AngRead.rank_lt` — the inner strand of a swap has rank `< m`.
* `AngRead.Swaps.ne`, `AngRead.Swaps.unique` — a swapping pair is two strands, and the only one.
* `AngRead.Swaps.no_between`, `AngRead.Swaps.rank_outer` — **the swapping pair is adjacent in
  rank**: the outer strand has the next rank.
* `AngRead.letter_of_swaps`, `AngRead.letter_of_not` — the letter of a sector.

Ring arithmetic and the order of `𝕜`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace AngRead

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m : ℕ} (M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜)

/-- **The rank** of strand `p` on half-plane `k`: the number of strands strictly inside it. -/
noncomputable def rank (k : ℕ) (p : Fin (m + 1)) : ℕ :=
  (Finset.univ.filter fun q => (D p k).1 < (D q k).1).card

/-- **Strand `p` swaps outwards past `q` in sector `k`**: inside at the start, outside at the
end. -/
def Swaps (k : ℕ) (p q : Fin (m + 1)) : Prop :=
  (D q k).1 < (D p k).1 ∧ (angDataNext M σ D p k).1 < (angDataNext M σ D q k).1

noncomputable instance (k : ℕ) (p q : Fin (m + 1)) : Decidable (Swaps M σ D k p q) :=
  inferInstanceAs (Decidable (_ < _ ∧ _ < _))

/-- **A generic angular braid**: `Y` is injective on every half-plane, and every sector has at
most one swapping pair. -/
structure Generic : Prop where
  inj : ∀ k, k < M → ∀ p q, (D p k).1 = (D q k).1 → p = q
  one : ∀ k, k < M → ∀ p q p' q', Swaps M σ D k p q → Swaps M σ D k p' q' → p = p' ∧ q = q'

/-- **The inner strand passes over**: the height difference at the swap is positive. -/
noncomputable def innerOver (k : ℕ) (p q : Fin (m + 1)) : Bool :=
  decide (0 < det2 ((D p k).1 - (D q k).1, (D p k).2 - (D q k).2)
    ((angDataNext M σ D p k).1 - (angDataNext M σ D q k).1,
      (angDataNext M σ D p k).2 - (angDataNext M σ D q k).2))

variable {M σ D}

lemma Swaps.ne {k : ℕ} {p q : Fin (m + 1)} (h : Swaps M σ D k p q) : p ≠ q := by
  rintro rfl; exact lt_irrefl _ h.1

/-- **The inner strand of a swap has rank `< m`**: neither it nor the outer strand is inside
it. -/
lemma rank_lt {k : ℕ} {p q : Fin (m + 1)} (h : Swaps M σ D k p q) : rank D k p < m := by
  unfold rank
  have hsub : (Finset.univ.filter fun r => (D p k).1 < (D r k).1) ⊆
      (Finset.univ.erase p).erase q := by
    intro r hr
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hr
    simp only [Finset.mem_erase, Finset.mem_univ, and_true]
    refine ⟨?_, ?_⟩
    · rintro rfl; exact lt_asymm hr h.1
    · rintro rfl; exact lt_irrefl _ hr
  have := Finset.card_le_card hsub
  rw [Finset.card_erase_of_mem (by simp [h.ne.symm]), Finset.card_erase_of_mem (by simp),
    Finset.card_univ, Fintype.card_fin] at this
  have hm : 0 < m := by
    rcases Nat.eq_zero_or_pos m with rfl | hm
    · exact absurd (Fin.ext (by have := p.isLt; have := q.isLt; omega)) h.ne
    · exact hm
  exact lt_of_le_of_lt this (by omega)

lemma Swaps.unique (hG : Generic M σ D) {k : ℕ} (hk : k < M) {p q p' q' : Fin (m + 1)}
    (h : Swaps M σ D k p q) (h' : Swaps M σ D k p' q') : p = p' ∧ q = q' :=
  hG.one k hk p q p' q' h h'

/-- `Y` is injective on the half-plane after sector `k` too: it is half-plane `k + 1`, or, after
the last sector, half-plane `0` relabelled by `σ`. -/
lemma Generic.next_inj (hG : Generic M σ D) {k : ℕ} (hk : k < M) {p q : Fin (m + 1)}
    (h : (angDataNext M σ D p k).1 = (angDataNext M σ D q k).1) : p = q := by
  unfold angDataNext at h
  split_ifs at h with h1
  · exact hG.inj (k + 1) h1 p q h
  · exact σ.injective (hG.inj 0 (by omega) _ _ h)

/-- **The swapping pair is adjacent in rank**: no strand lies strictly between them at the start
of the sector. A strand between them would have to swap with one of them, for the two cross. -/
lemma Swaps.no_between (hG : Generic M σ D) {k : ℕ} (hk : k < M) {p q r : Fin (m + 1)}
    (h : Swaps M σ D k p q) (h1 : (D q k).1 < (D r k).1) (h2 : (D r k).1 < (D p k).1) : False := by
  have hrp : r ≠ p := by rintro rfl; exact lt_irrefl _ h2
  have hrq : r ≠ q := by rintro rfl; exact lt_irrefl _ h1
  -- `p` does not swap past `r`, so it stays inside `r`
  have e1 : (angDataNext M σ D r k).1 < (angDataNext M σ D p k).1 := by
    rcases lt_trichotomy (angDataNext M σ D r k).1 (angDataNext M σ D p k).1 with e | e | e
    · exact e
    · exact absurd (hG.next_inj hk e) hrp
    · exact absurd (h.unique hG hk ⟨h2, e⟩).2 hrq.symm
  -- `r` does not swap past `q`, so it stays inside `q`
  have e2 : (angDataNext M σ D q k).1 < (angDataNext M σ D r k).1 := by
    rcases lt_trichotomy (angDataNext M σ D q k).1 (angDataNext M σ D r k).1 with e | e | e
    · exact e
    · exact absurd (hG.next_inj hk e).symm hrq
    · exact absurd (h.unique hG hk ⟨h1, e⟩).1 hrp.symm
  linarith [e1, e2, h.2]

/-- **The outer strand of a swap has the next rank**: the strands inside it are those inside the
inner strand, and the inner strand. -/
lemma Swaps.rank_outer (hG : Generic M σ D) {k : ℕ} (hk : k < M) {p q : Fin (m + 1)}
    (h : Swaps M σ D k p q) : rank D k q = rank D k p + 1 := by
  unfold rank
  have e : (Finset.univ.filter fun r => (D q k).1 < (D r k).1) =
      insert p (Finset.univ.filter fun r => (D p k).1 < (D r k).1) := by
    ext r
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert]
    constructor
    · intro hr
      by_cases hrp : r = p
      · exact Or.inl hrp
      · right
        rcases lt_trichotomy (D p k).1 (D r k).1 with e | e | e
        · exact e
        · exact absurd (hG.inj k hk _ _ e).symm hrp
        · exact (h.no_between hG hk hr e).elim
    · rintro (rfl | hr)
      · exact h.1
      · exact h.1.trans hr
  rw [e, Finset.card_insert_of_notMem (by simp)]

/-- **The letter read in sector `k`**: `σ_i^{±1}` with `i` the rank of the inner strand of the
swap, positive when the inner strand passes over; nothing when no pair swaps. -/
noncomputable def letter (k : ℕ) : Option (Fin m × Bool) :=
  if h : ∃ p q, Swaps M σ D k p q then
    some (⟨rank D k h.choose, rank_lt h.choose_spec.choose_spec⟩,
      innerOver M σ D k h.choose h.choose_spec.choose)
  else none

variable (M σ D) in
/-- **The word read off the braid**: the letters of sectors `0, …, M - 1`, in order. -/
noncomputable def word : List (Fin m × Bool) := (List.range M).filterMap (letter (M := M) (σ := σ) (D := D))

/-- The letter of a sector with a given swap. -/
lemma letter_of_swaps (hG : Generic M σ D) {k : ℕ} (hk : k < M) {p q : Fin (m + 1)}
    (h : Swaps M σ D k p q) :
    letter (M := M) (σ := σ) (D := D) k = some (⟨rank D k p, rank_lt h⟩, innerOver M σ D k p q) := by
  have hex : ∃ p q, Swaps M σ D k p q := ⟨p, q, h⟩
  obtain ⟨e1, e2⟩ := hG.one k hk _ _ p q hex.choose_spec.choose_spec h
  unfold letter
  rw [dif_pos hex]
  congr 2
  · exact Fin.ext (congrArg (rank D k) e1)
  · exact congrArg₂ (innerOver M σ D k) e1 e2

/-- A sector without a swap reads nothing. -/
lemma letter_of_not (k : ℕ) (h : ∀ p q, ¬ Swaps M σ D k p q) :
    letter (M := M) (σ := σ) (D := D) k = none := by
  unfold letter
  rw [dif_neg (by push_neg; exact h)]

end AngRead

end QOU.MathlibExt.PL
