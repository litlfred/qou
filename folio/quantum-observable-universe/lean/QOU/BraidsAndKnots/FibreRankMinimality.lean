import QOU.BraidsAndKnots.FibreRankGrowth

set_option autoImplicit false

/-!
# Named choice N46 as a minimality principle

`FibreRankGrowth` proves that, for the Clebsch–Gordan rank recurrence
`d 0 = 1`, `d 1 = n`, `d (k + 2) = n d (k + 1) - d k` with non-negative ranks,
polynomial growth holds exactly when `n = 2` (`polyBounded_iff_eq_two`).

This file restates that as a minimality principle, in the same register as the
other minimality rules of the corpus (shortest pure word, least exponent of a
two-photon bound state):

* `admissible_iff_two_le` : the rank sequence of `n` is non-negative exactly
  when `2 ≤ n`, so the admissible fibre ranks are `2, 3, 4, …`;
* `isLeastRank_iff_eq_two` : the least admissible rank is `2`;
* `polyBounded_iff_isLeastRank` : polynomial growth of the simple fibres
  (named choice N46) holds exactly when the fibre rank is the least admissible
  rank.

So N46 can be read as "the fibre functor is the smallest one". This is a
restatement, not a derivation: every rank `n ≥ 2` occurs as a Temperley–Lieb
fibre functor (Bichon 2003), so the axioms do not choose the least one.

No parameter `q`, no classical limit, no real number, no measured value.

Ref: [bichon2003] fibre functors on the Temperley–Lieb category in every rank;
[leitner2026] `conj:fibre-polynomial-growth`, `prop:transcription-fibre-rank-two`.
-/

namespace QOU.BraidsAndKnots.FibreRankMinimality

open QOU.BraidsAndKnots.FibreRankGrowth

/-- A rank `n` is admissible when its Clebsch–Gordan rank sequence is
non-negative, so that it can be the rank sequence of a fibre functor. -/
def Admissible (n : ℤ) : Prop := ∀ k, 0 ≤ ranks n k

/-- `n` is the least admissible rank. -/
def IsLeastRank (n : ℤ) : Prop := Admissible n ∧ ∀ m, Admissible m → n ≤ m

/-- The admissible ranks are exactly `n ≥ 2`. -/
theorem admissible_iff_two_le (n : ℤ) : Admissible n ↔ 2 ≤ n :=
  ⟨fun h => two_le_of_nonneg (ranks_fibreRanks n) h,
   fun h k => ranks_nonneg_of_two_le h k⟩

/-- The least admissible rank is `2`. -/
theorem isLeastRank_iff_eq_two (n : ℤ) : IsLeastRank n ↔ n = 2 := by
  constructor
  · rintro ⟨hn, hmin⟩
    have h2 := (admissible_iff_two_le n).1 hn
    have h3 := hmin 2 ((admissible_iff_two_le 2).2 le_rfl)
    omega
  · rintro rfl
    exact ⟨(admissible_iff_two_le 2).2 le_rfl,
      fun m hm => (admissible_iff_two_le m).1 hm⟩

/-- Named choice N46 is the least-rank principle: for a non-negative
Clebsch–Gordan rank sequence, polynomial growth holds exactly when the
fibre rank is the least admissible rank. -/
theorem polyBounded_iff_isLeastRank {n : ℤ} {d : ℕ → ℤ}
    (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k) :
    PolyBounded d ↔ IsLeastRank n := by
  rw [polyBounded_iff_eq_two h hd, isLeastRank_iff_eq_two]

/-- The principle is not vacuous and not forced: rank three is admissible
but is not the least rank, and its rank sequence is not polynomially bounded. -/
theorem three_admissible_not_least :
    Admissible 3 ∧ ¬ IsLeastRank 3 ∧ ¬ PolyBounded (ranks 3) :=
  ⟨(admissible_iff_two_le 3).2 (by norm_num),
   fun h => by have := (isLeastRank_iff_eq_two 3).1 h; norm_num at this,
   rank_three_not_polyBounded⟩

end QOU.BraidsAndKnots.FibreRankMinimality
