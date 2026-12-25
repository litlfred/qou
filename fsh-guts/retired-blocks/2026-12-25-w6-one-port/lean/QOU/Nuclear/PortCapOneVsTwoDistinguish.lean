import QOU.Nuclear.BondFundamentalPortConjecture

/-!
# Route 3 (W6): where one fundamental port per bond differs from the strand-pair rule

Owner card 2026-12-05 option A; beans `qou-h1e0`, `qou-brng`. Unconditional comparison of the
two bond rules `portCap 1` (W6) and `portCap 2` (production), no hypothesis on which is right.

* `portCap_one_eq_cap3Strand_of_le_three`: for `0 < d ≤ 3` the two rules agree (both give `1`).
  Every nucleus whose nucleons have at most 3 contacts (all alpha-quartet cliques, `A ≤ 4`) is
  unchanged by W6.
* `cap3Strand_lt_portCap_one_of_three_lt`: for `d > 3` W6 is strictly larger. So W6 and the
  production rule are distinguished only by nucleons with 4 or more contacts, and the
  difference is the part of the bond weight that the quartet cap (3 partners) removes.

What this does not do: it does not say which rule is right. That is the number of density-web
ports one bond draws (`3` or `6` shared per nucleon), which the corpus does not derive.
-/

namespace QOU.Nuclear.PortCapOneVsTwoDistinguish

open QOU.Nuclear.BondFundamentalPortConjecture QOU.Nuclear.CKMWebPortCapAndModeSum

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem portCap_one_eq_cap3Strand_of_le_three {d : K} (hu : IsUnit d) (h0 : 0 < d) (h3 : d ≤ 3) :
    portCap 1 d = cap3Strand d := by
  unfold portCap cap3Strand
  rw [if_neg (not_le.mpr h0), if_neg (not_le.mpr h0)]
  have h1 : 6 * Ring.inverse (((1 : ℕ) : K) * d) = 6 * Ring.inverse d := by simp
  rw [h1, min_eq_left (one_le_mul_inverse hu h0 (by linarith)),
    min_eq_left (one_le_mul_inverse hu h0 h3)]

theorem cap3Strand_lt_portCap_one_of_three_lt {d : K} (hu : IsUnit d) (h3 : 3 < d) :
    cap3Strand d < portCap 1 d := by
  have h0 : 0 < d := by linarith
  unfold portCap cap3Strand
  rw [if_neg (not_le.mpr h0), if_neg (not_le.mpr h0)]
  have h1 : 6 * Ring.inverse (((1 : ℕ) : K) * d) = 6 * Ring.inverse d := by simp
  have a : 3 * Ring.inverse d < 1 := mul_inverse_lt_one hu h0 h3
  have hi := ring_inverse_pos hu h0
  have c : 3 * Ring.inverse d < 6 * Ring.inverse d := by linarith
  rw [h1, min_eq_right a.le]
  exact lt_min a c

end QOU.Nuclear.PortCapOneVsTwoDistinguish
