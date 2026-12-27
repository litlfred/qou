import QOU.Nuclear.BondWordB10Threshold

/-!
# Signs of the remaining `B10` characters on the passing window

Bean `qou-qfnb`. The numerators, in `t = q²`, of the characters of the deuteron with bond word `B10`
or its reverse, for the shapes that `BondWordB10Characters` does not cover, and their signs.

* Every numerator is positive on an interval that contains the passing window (`nb*_pos`,
  `nc*_pos`). Each proof is the Bernstein form of the polynomial on that interval, whose
  coefficients are all positive.
* The numerator `nc31` of the `(3,1)` character of the reverse word changes sign once on
  `1 ≤ t ≤ 13/5` (`nc31_nonneg_iff`), at a root whose `q` is between 1.426743 and 1.426744
  (`nc31_root_bracket`).

`BondWordB10Levels` and `BondWordB10Modules` prove that these are the numerators. No measured value
enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondWordB10Characters

section Defs
variable {R : Type*} [CommRing R]

/-- Numerator of the `(1)` character of `B10`. -/
def nb1 (t : R) : R :=
  t ^ 11 - 3 * t ^ 10 + 9 * t ^ 9 - 13 * t ^ 8 + 21 * t ^ 7 - 19 * t ^ 6 + 22 * t ^ 5 -
      17 * t ^ 4 + 13 * t ^ 3 - 7 * t ^ 2 + 2 * t - 1

/-- Numerator of the `(2)` character of `B10`. -/
def nb2 (t : R) : R :=
  t ^ 9 - 4 * t ^ 8 + 12 * t ^ 7 - 19 * t ^ 6 + 26 * t ^ 5 - 22 * t ^ 4 + 16 * t ^ 3 - 8 * t ^ 2 +
      3 * t - 1

/-- Numerator of the `(1,1)` character of `B10`. -/
def nb11 (t : R) : R :=
  t ^ 11 - 3 * t ^ 10 + 7 * t ^ 9 - 11 * t ^ 8 + 17 * t ^ 7 - 17 * t ^ 6 + 19 * t ^ 5 -
      15 * t ^ 4 + 12 * t ^ 3 - 7 * t ^ 2 + 2 * t - 1

/-- Numerator of the `(3)` character of `B10`. -/
def nb3 (t : R) : R :=
  t ^ 7 - 3 * t ^ 6 + 5 * t ^ 5 - 3 * t ^ 4 + 3 * t ^ 3 + t

/-- Numerator of the `(2,1)` character of `B10`. -/
def nb21 (t : R) : R :=
  3 * t ^ 9 - 7 * t ^ 8 + 13 * t ^ 7 - 16 * t ^ 6 + 18 * t ^ 5 - 17 * t ^ 4 + 12 * t ^ 3 -
      7 * t ^ 2 + 2 * t - 1

/-- Numerator of the `(4)` character of `B10`. -/
def nb4 (t : R) : R :=
  t ^ 7 - 3 * t ^ 6 + 3 * t ^ 5 + t ^ 4 - 4 * t ^ 3 + 6 * t ^ 2 - 3 * t + 1

/-- Numerator of the `(3,1)` character of `B10`. -/
def nb31 (t : R) : R :=
  5 * t ^ 9 - 14 * t ^ 8 + 26 * t ^ 7 - 27 * t ^ 6 + 18 * t ^ 5 - 3 * t ^ 4 - 7 * t ^ 3 +
      8 * t ^ 2 - 5 * t + 1

/-- Numerator of the `(2,2)` character of `B10`. -/
def nb22 (t : R) : R :=
  3 * t ^ 10 - 7 * t ^ 9 + 14 * t ^ 8 - 17 * t ^ 7 + 16 * t ^ 6 - 12 * t ^ 5 + 4 * t ^ 4 + t ^ 3 -
      4 * t ^ 2 + 3 * t - 1

/-- Numerator of the `(4,1)` character of `B10`. -/
def nb41 (t : R) : R :=
  t ^ 8 - 4 * t ^ 7 + 11 * t ^ 6 - 16 * t ^ 5 + 17 * t ^ 4 - 9 * t ^ 3 + 2 * t ^ 2 + 2 * t - 2

/-- Numerator of the `(5,1)` character of `B10`. -/
def nb51 (t : R) : R :=
  t ^ 7 - 3 * t ^ 6 + 4 * t ^ 5 - 3 * t ^ 3 + 4 * t ^ 2 - 1

/-- Numerator of the `(4,2)` character of `B10`. -/
def nb42 (t : R) : R :=
  4 * t ^ 8 - 12 * t ^ 7 + 22 * t ^ 6 - 23 * t ^ 5 + 14 * t ^ 4 - 2 * t ^ 3 - 5 * t ^ 2 + 3 * t - 1

/-- Numerator of the `(1)` character of the reverse word. -/
def nc1 (t : R) : R :=
  t ^ 18 - 8 * t ^ 17 + 29 * t ^ 16 - 70 * t ^ 15 + 128 * t ^ 14 - 187 * t ^ 13 + 235 * t ^ 12 -
      245 * t ^ 11 + 224 * t ^ 10 - 162 * t ^ 9 + 86 * t ^ 8 - 11 * t ^ 7 - 41 * t ^ 6 +
      63 * t ^ 5 - 60 * t ^ 4 + 41 * t ^ 3 - 21 * t ^ 2 + 7 * t - 1

/-- Numerator of the `(2)` character of the reverse word. -/
def nc2 (t : R) : R :=
  t ^ 15 - 8 * t ^ 14 + 29 * t ^ 13 - 68 * t ^ 12 + 115 * t ^ 11 - 145 * t ^ 10 + 140 * t ^ 9 -
      88 * t ^ 8 + 17 * t ^ 7 + 50 * t ^ 6 - 85 * t ^ 5 + 84 * t ^ 4 - 60 * t ^ 3 + 31 * t ^ 2 -
      11 * t + 2

/-- Numerator of the `(1,1)` character of the reverse word. -/
def nc11 (t : R) : R :=
  -t ^ 17 + 6 * t ^ 16 - 18 * t ^ 15 + 39 * t ^ 14 - 62 * t ^ 13 + 83 * t ^ 12 - 90 * t ^ 11 +
      83 * t ^ 10 - 58 * t ^ 9 + 26 * t ^ 8 + 9 * t ^ 7 - 33 * t ^ 6 + 43 * t ^ 5 - 41 * t ^ 4 +
      29 * t ^ 3 - 16 * t ^ 2 + 6 * t - 1

/-- Numerator of the `(3)` character of the reverse word. -/
def nc3 (t : R) : R :=
  -t ^ 12 + 6 * t ^ 11 - 17 * t ^ 10 + 33 * t ^ 9 - 46 * t ^ 8 + 51 * t ^ 7 - 42 * t ^ 6 +
      26 * t ^ 5 - 8 * t ^ 4 - 3 * t ^ 3 + 6 * t ^ 2 - 4 * t + 1

/-- Numerator of the `(2,1)` character of the reverse word. -/
def nc21 (t : R) : R :=
  t ^ 18 - 8 * t ^ 17 + 30 * t ^ 16 - 76 * t ^ 15 + 146 * t ^ 14 - 226 * t ^ 13 + 298 * t ^ 12 -
      329 * t ^ 11 + 312 * t ^ 10 - 239 * t ^ 9 + 136 * t ^ 8 - 34 * t ^ 7 - 39 * t ^ 6 +
      70 * t ^ 5 - 67 * t ^ 4 + 45 * t ^ 3 - 22 * t ^ 2 + 7 * t - 1

/-- Numerator of the `(4)` character of the reverse word. -/
def nc4 (t : R) : R :=
  2 * t ^ 8 - 10 * t ^ 7 + 25 * t ^ 6 - 37 * t ^ 5 + 40 * t ^ 4 - 30 * t ^ 3 + 17 * t ^ 2 - 6 * t +
      1

/-- Numerator of the `(3,1)` character of the reverse word. -/
def nc31 (t : R) : R :=
  t ^ 17 - 8 * t ^ 16 + 28 * t ^ 15 - 60 * t ^ 14 + 82 * t ^ 13 - 53 * t ^ 12 - 47 * t ^ 11 +
      198 * t ^ 10 - 323 * t ^ 9 + 358 * t ^ 8 - 288 * t ^ 7 + 161 * t ^ 6 - 46 * t ^ 5 -
      18 * t ^ 4 + 31 * t ^ 3 - 20 * t ^ 2 + 7 * t - 1

/-- Numerator of the `(2,2)` character of the reverse word. -/
def nc22 (t : R) : R :=
  -t ^ 13 + 6 * t ^ 12 - 20 * t ^ 11 + 49 * t ^ 10 - 88 * t ^ 9 + 131 * t ^ 8 - 159 * t ^ 7 +
      162 * t ^ 6 - 140 * t ^ 5 + 99 * t ^ 4 - 57 * t ^ 3 + 24 * t ^ 2 - 7 * t + 1

/-- Numerator of the `(4,1)` character of the reverse word. -/
def nc41 (t : R) : R :=
  t ^ 14 - 8 * t ^ 13 + 28 * t ^ 12 - 60 * t ^ 11 + 88 * t ^ 10 - 90 * t ^ 9 + 70 * t ^ 8 -
      50 * t ^ 7 + 56 * t ^ 6 - 76 * t ^ 5 + 86 * t ^ 4 - 71 * t ^ 3 + 41 * t ^ 2 - 16 * t + 3

/-- Numerator of the `(5,1)` character of the reverse word. -/
def nc51 (t : R) : R :=
  -2 * t ^ 11 + 10 * t ^ 10 - 22 * t ^ 9 + 28 * t ^ 8 - 18 * t ^ 7 + 2 * t ^ 6 + 6 * t ^ 5 +
      4 * t ^ 4 - 15 * t ^ 3 + 16 * t ^ 2 - 9 * t + 2

/-- Numerator of the `(4,2)` character of the reverse word. -/
def nc42 (t : R) : R :=
  t ^ 17 - 8 * t ^ 16 + 30 * t ^ 15 - 70 * t ^ 14 + 105 * t ^ 13 - 81 * t ^ 12 - 44 * t ^ 11 +
      255 * t ^ 10 - 450 * t ^ 9 + 517 * t ^ 8 - 424 * t ^ 7 + 239 * t ^ 6 - 73 * t ^ 5 -
      16 * t ^ 4 + 34 * t ^ 3 - 21 * t ^ 2 + 7 * t - 1

end Defs

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {t q r : K}

/-! ## 1. Positivity by Bernstein forms -/

theorem nb1_pos (h1 : 6 ≤ 5 * t) (h2 : 5 * t ≤ 13) : 0 < nb1 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 5 * t - 6 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 13 - 5 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 96549157373046875 * nb1 t =
        1522666891 * W ^ 11 +
        30159615103 * S * W ^ 10 +
        271138709320 * S ^ 2 * W ^ 9 +
        1465756157455 * S ^ 3 * W ^ 8 +
        5308837543405 * S ^ 4 * W ^ 7 +
        13558335728581 * S ^ 5 * W ^ 6 +
        24967859289618 * S ^ 6 * W ^ 5 +
        33221818931935 * S ^ 7 * W ^ 4 +
        31366737767815 * S ^ 8 * W ^ 3 +
        20057491674090 * S ^ 9 * W ^ 2 +
        7835954820724 * S ^ 10 * W +
        1420466017352 * S ^ 11 := by
    subst hS hW; unfold nb1; ring
  have hpos : 0 < 96549157373046875 * nb1 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nb2_pos (h1 : 6 ≤ 5 * t) (h2 : 5 * t ≤ 13) : 0 < nb2 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 5 * t - 6 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 13 - 5 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 78815638671875 * nb2 t =
        23496301 * W ^ 9 +
        379944522 * S * W ^ 8 +
        2727502004 * S ^ 2 * W ^ 7 +
        11459495208 * S ^ 3 * W ^ 6 +
        31163460496 * S ^ 4 * W ^ 5 +
        57078371168 * S ^ 5 * W ^ 4 +
        70675198321 * S ^ 6 * W ^ 3 +
        57306280447 * S ^ 7 * W ^ 2 +
        27771698044 * S ^ 8 * W +
        6177617428 * S ^ 9 := by
    subst hS hW; unfold nb2; ring
  have hpos : 0 < 78815638671875 * nb2 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nb11_pos (h1 : 6 ≤ 5 * t) (h2 : 5 * t ≤ 13) : 0 < nb11 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 5 * t - 6 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 13 - 5 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 96549157373046875 * nb11 t =
        784071091 * W ^ 11 +
        15512652403 * S * W ^ 10 +
        138902212870 * S ^ 2 * W ^ 9 +
        748729362930 * S ^ 3 * W ^ 8 +
        2715793945605 * S ^ 4 * W ^ 7 +
        6995373087556 * S ^ 5 * W ^ 6 +
        13113792252218 * S ^ 6 * W ^ 5 +
        17956058126460 * S ^ 7 * W ^ 4 +
        17646112251365 * S ^ 8 * W ^ 3 +
        11872742891815 * S ^ 9 * W ^ 2 +
        4924724147724 * S ^ 10 * W +
        953670086452 * S ^ 11 := by
    subst hS hW; unfold nb11; ring
  have hpos : 0 < 96549157373046875 * nb11 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nb3_pos (h1 : 6 ≤ 5 * t) (h2 : 5 * t ≤ 13) : 0 < nb3 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 5 * t - 6 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 13 - 5 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 64339296875 * nb3 t =
        564846 * W ^ 7 +
        6270061 * S * W ^ 6 +
        30386454 * S ^ 2 * W ^ 5 +
        83974170 * S ^ 3 * W ^ 4 +
        144470585 * S ^ 4 * W ^ 3 +
        156973313 * S ^ 5 * W ^ 2 +
        101342248 * S ^ 6 * W +
        30370132 * S ^ 7 := by
    subst hS hW; unfold nb3; ring
  have hpos : 0 < 64339296875 * nb3 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nb21_pos (h1 : 6 ≤ 5 * t) (h2 : 5 * t ≤ 13) : 0 < nb21 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 5 * t - 6 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 13 - 5 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 78815638671875 * nb21 t =
        11290603 * W ^ 9 +
        250482341 * S * W ^ 8 +
        2300769137 * S ^ 2 * W ^ 7 +
        11954521299 * S ^ 3 * W ^ 6 +
        39438003738 * S ^ 4 * W ^ 5 +
        86514561854 * S ^ 5 * W ^ 4 +
        126944141163 * S ^ 6 * W ^ 3 +
        120602412716 * S ^ 7 * W ^ 2 +
        67496747532 * S ^ 8 * W +
        16990034784 * S ^ 9 := by
    subst hS hW; unfold nb21; ring
  have hpos : 0 < 78815638671875 * nb21 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nb4_pos (h1 : 6 ≤ 5 * t) (h2 : 5 * t ≤ 13) : 0 < nb4 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 5 * t - 6 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 13 - 5 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 64339296875 * nb4 t =
        257171 * W ^ 7 +
        2702336 * S * W ^ 6 +
        12501279 * S ^ 2 * W ^ 5 +
        33736920 * S ^ 3 * W ^ 4 +
        59386460 * S ^ 4 * W ^ 3 +
        70507038 * S ^ 5 * W ^ 2 +
        52886323 * S ^ 6 * W +
        18908482 * S ^ 7 := by
    subst hS hW; unfold nb4; ring
  have hpos : 0 < 64339296875 * nb4 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nb31_pos (h1 : 6 ≤ 5 * t) (h2 : 5 * t ≤ 13) : 0 < nb31 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 5 * t - 6 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 13 - 5 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 15763127734375 * nb31 t =
        4349827 * W ^ 9 +
        84191672 * S * W ^ 8 +
        716922030 * S ^ 2 * W ^ 7 +
        3556972097 * S ^ 3 * W ^ 6 +
        11398209403 * S ^ 4 * W ^ 5 +
        24562946646 * S ^ 5 * W ^ 4 +
        35703522841 * S ^ 6 * W ^ 3 +
        33835942230 * S ^ 7 * W ^ 2 +
        19010410851 * S ^ 8 * W +
        4833715914 * S ^ 9 := by
    subst hS hW; unfold nb31; ring
  have hpos : 0 < 15763127734375 * nb31 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nb22_pos (h1 : 6 ≤ 5 * t) (h2 : 5 * t ≤ 13) : 0 < nb22 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 5 * t - 6 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 13 - 5 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 2758547353515625 * nb22 t =
        63656393 * W ^ 10 +
        1589764535 * S * W ^ 9 +
        16882213280 * S ^ 2 * W ^ 8 +
        102925723575 * S ^ 3 * W ^ 7 +
        404267085215 * S ^ 4 * W ^ 6 +
        1077615782593 * S ^ 5 * W ^ 5 +
        1985189637655 * S ^ 6 * W ^ 4 +
        2505812880490 * S ^ 7 * W ^ 3 +
        2080696711375 * S ^ 8 * W ^ 2 +
        1028994527570 * S ^ 9 * W +
        230686800592 * S ^ 10 := by
    subst hS hW; unfold nb22; ring
  have hpos : 0 < 2758547353515625 * nb22 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nb41_pos (h1 : 6 ≤ 5 * t) (h2 : 5 * t ≤ 13) : 0 < nb41 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 5 * t - 6 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 13 - 5 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 2251875390625 * nb41 t =
        2335546 * W ^ 8 +
        34446954 * S * W ^ 7 +
        219169342 * S ^ 2 * W ^ 6 +
        798954527 * S ^ 3 * W ^ 5 +
        1842174320 * S ^ 4 * W ^ 4 +
        2769636968 * S ^ 5 * W ^ 3 +
        2667979377 * S ^ 6 * W ^ 2 +
        1516603441 * S ^ 7 * W +
        393748106 * S ^ 8 := by
    subst hS hW; unfold nb41; ring
  have hpos : 0 < 2251875390625 * nb41 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nb51_pos (h1 : 6 ≤ 5 * t) (h2 : 5 * t ≤ 13) : 0 < nb51 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 5 * t - 6 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 13 - 5 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 64339296875 * nb51 t =
        324571 * W ^ 7 +
        3827761 * S * W ^ 6 +
        19406429 * S ^ 2 * W ^ 5 +
        56012670 * S ^ 3 * W ^ 4 +
        101088085 * S ^ 4 * W ^ 3 +
        115963113 * S ^ 5 * W ^ 2 +
        79551598 * S ^ 6 * W +
        25390682 * S ^ 7 := by
    subst hS hW; unfold nb51; ring
  have hpos : 0 < 64339296875 * nb51 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nb42_pos (h1 : 6 ≤ 5 * t) (h2 : 5 * t ≤ 13) : 0 < nb42 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 5 * t - 6 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 13 - 5 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 2251875390625 * nb42 t =
        1420229 * W ^ 8 +
        29387581 * S * W ^ 7 +
        244791918 * S ^ 2 * W ^ 6 +
        1124931213 * S ^ 3 * W ^ 5 +
        3191127380 * S ^ 4 * W ^ 4 +
        5797286082 * S ^ 5 * W ^ 3 +
        6642492353 * S ^ 6 * W ^ 2 +
        4416087864 * S ^ 7 * W +
        1310920064 * S ^ 8 := by
    subst hS hW; unfold nb42; ring
  have hpos : 0 < 2251875390625 * nb42 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc1_pos (h1 : 18 ≤ 15 * t) (h2 : 15 * t ≤ 31) : 0 < nc1 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 15 * t - 18 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 31 - 15 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 166196932800374346745309524845123291015625 * nc1 t =
        94182656065437373590789 * W ^ 18 +
        2465106475675567945258719 * S * W ^ 17 +
        30353764600395443589395103 * S ^ 2 * W ^ 16 +
        233602548519362649072060627 * S ^ 3 * W ^ 15 +
        1258883074567315443475956915 * S ^ 4 * W ^ 14 +
        5042957618915716764082562064 * S ^ 5 * W ^ 13 +
        15555530227416968443784486409 * S ^ 6 * W ^ 12 +
        37755069400824461715373987968 * S ^ 7 * W ^ 11 +
        73036274425465854362428588032 * S ^ 8 * W ^ 10 +
        113334498152217854158020432435 * S ^ 9 * W ^ 9 +
        141220398141313879409019175788 * S ^ 10 * W ^ 8 +
        140722624770796225568438506908 * S ^ 11 * W ^ 7 +
        111056733094689579556246642911 * S ^ 12 * W ^ 6 +
        68267262258090364670479621404 * S ^ 13 * W ^ 5 +
        31839175278701888550499945710 * S ^ 14 * W ^ 4 +
        10811600935514430345106973757 * S ^ 15 * W ^ 3 +
        2497763654906135642170171182 * S ^ 16 * W ^ 2 +
        346511081593569795974446524 * S ^ 17 * W +
        21386141084985897863290696 * S ^ 18 := by
    subst hS hW; unfold nc1; ring
  have hpos : 0 < 166196932800374346745309524845123291015625 * nc1 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc2_pos (h1 : 18 ≤ 15 * t) (h2 : 15 * t ≤ 31) : 0 < nc2 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 15 * t - 18 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 31 - 15 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 22413989824558653617938201904296875 * nc2 t =
        8745040935862452252 * W ^ 15 +
        185869052536843393065 * S * W ^ 14 +
        1831092311807191328355 * S ^ 2 * W ^ 13 +
        11085685402717273994100 * S ^ 3 * W ^ 12 +
        46089404628960522108240 * S ^ 4 * W ^ 11 +
        139234533310274723944272 * S ^ 5 * W ^ 10 +
        315250202602566276903585 * S ^ 6 * W ^ 9 +
        543588421178231190445320 * S ^ 7 * W ^ 8 +
        717567605796654634741200 * S ^ 8 * W ^ 7 +
        722121883802840661017085 * S ^ 9 * W ^ 6 +
        546142060912387447063764 * S ^ 10 * W ^ 5 +
        302052000367457565641910 * S ^ 11 * W ^ 4 +
        116531013406735178744220 * S ^ 12 * W ^ 3 +
        28865098545857883734625 * S ^ 13 * W ^ 2 +
        3905950713848835354960 * S ^ 14 * W +
        192634939872820616956 * S ^ 15 := by
    subst hS hW; unfold nc2; ring
  have hpos : 0 < 22413989824558653617938201904296875 * nc2 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc11_pos (h1 : 18 ≤ 15 * t) (h2 : 15 * t ≤ 31) : 0 < nc11 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 15 * t - 18 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 31 - 15 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 852291963078842803822100127410888671875 * nc11 t =
        3499904744812073105397 * W ^ 17 +
        90097111742052752934543 * S * W ^ 16 +
        1090552872626565275452158 * S ^ 2 * W ^ 15 +
        8245654421231821113079155 * S ^ 3 * W ^ 14 +
        43625438249143712982704235 * S ^ 4 * W ^ 13 +
        171405283320500446111931127 * S ^ 5 * W ^ 12 +
        517849114764318116090741703 * S ^ 6 * W ^ 11 +
        1228574632277160064981427733 * S ^ 7 * W ^ 10 +
        2316450600651355149872294820 * S ^ 8 * W ^ 9 +
        3489168769288437612862232865 * S ^ 9 * W ^ 8 +
        4195546548351607051815988269 * S ^ 10 * W ^ 7 +
        4000591292875230170276585946 * S ^ 11 * W ^ 6 +
        2984016550181131414278650061 * S ^ 12 * W ^ 5 +
        1701450924750056877877970145 * S ^ 13 * W ^ 4 +
        714359891573794076478040665 * S ^ 14 * W ^ 3 +
        207338874415888693782082581 * S ^ 15 * W ^ 2 +
        36937232896710740316258924 * S ^ 16 * W +
        3013892334767980043654204 * S ^ 17 := by
    subst hS hW; unfold nc11; ring
  have hpos : 0 < 852291963078842803822100127410888671875 * nc11 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc3_pos (h1 : 18 ≤ 15 * t) (h2 : 15 * t ≤ 31) : 0 < nc3 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 15 * t - 18 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 31 - 15 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 3022841224505963164306640625 * nc3 t =
        1035436350809529 * W ^ 12 +
        18206992290321036 * S * W ^ 11 +
        146514011381673786 * S ^ 2 * W ^ 10 +
        713685950067434715 * S ^ 3 * W ^ 9 +
        2343692120359508730 * S ^ 4 * W ^ 8 +
        5463975314670076926 * S ^ 5 * W ^ 7 +
        9264174849435539754 * S ^ 6 * W ^ 6 +
        11490526042606573749 * S ^ 7 * W ^ 5 +
        10318533763018402980 * S ^ 8 * W ^ 4 +
        6512979548328170535 * S ^ 9 * W ^ 3 +
        2722066820082391086 * S ^ 10 * W ^ 2 +
        667347763036143339 * S ^ 11 * W +
        70681312285271954 * S ^ 12 := by
    subst hS hW; unfold nc3; ring
  have hpos : 0 < 3022841224505963164306640625 * nc3 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc21_pos (h1 : 18 ≤ 15 * t) (h2 : 15 * t ≤ 31) : 0 < nc21 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 15 * t - 18 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 31 - 15 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 166196932800374346745309524845123291015625 * nc21 t =
        52742318889703322999889 * W ^ 18 +
        1392597932601473615387619 * S * W ^ 17 +
        17261235220584380243120478 * S ^ 2 * W ^ 16 +
        133428432474670262510085327 * S ^ 3 * W ^ 15 +
        720545193309246246149002290 * S ^ 4 * W ^ 14 +
        2885247284592803835841575039 * S ^ 5 * W ^ 13 +
        8871755039858866621488484059 * S ^ 6 * W ^ 12 +
        21398039890023517944451444593 * S ^ 7 * W ^ 11 +
        40986074258440694717740186482 * S ^ 8 * W ^ 10 +
        62700386566661822996752928310 * S ^ 9 * W ^ 9 +
        76608540303562490888689749738 * S ^ 10 * W ^ 8 +
        74338629321633354244492669458 * S ^ 11 * W ^ 7 +
        56605497325564918909326019911 * S ^ 12 * W ^ 6 +
        33142176988210284437059492554 * S ^ 13 * W ^ 5 +
        14443766732675070778913805960 * S ^ 14 * W ^ 4 +
        4445652997941538333638170682 * S ^ 15 * W ^ 3 +
        882341519564192562989024382 * S ^ 16 * W ^ 2 +
        94140582509765073497708274 * S ^ 17 * W +
        3260423920810744954461796 * S ^ 18 := by
    subst hS hW; unfold nc21; ring
  have hpos : 0 < 166196932800374346745309524845123291015625 * nc21 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc4_pos (h1 : 18 ≤ 15 * t) (h2 : 15 * t ≤ 31) : 0 < nc4 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 15 * t - 18 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 31 - 15 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 2090628617375390625 * nc4 t =
        12131662977 * W ^ 8 +
        140641609122 * S * W ^ 7 +
        717008001759 * S ^ 2 * W ^ 6 +
        2104911256806 * S ^ 3 * W ^ 5 +
        3905578629315 * S ^ 4 * W ^ 4 +
        4713055087059 * S ^ 5 * W ^ 3 +
        3636974988189 * S ^ 6 * W ^ 2 +
        1655812294293 * S ^ 7 * W +
        344358426482 * S ^ 8 := by
    subst hS hW; unfold nc4; ring
  have hpos : 0 < 2090628617375390625 * nc4 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc22_pos (h1 : 18 ≤ 15 * t) (h2 : 15 * t ≤ 31) : 0 < nc22 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 15 * t - 18 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 31 - 15 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 589454038778662817039794921875 * nc22 t =
        12446509680810297 * W ^ 13 +
        275252860782779022 * S * W ^ 12 +
        2718269036616403764 * S ^ 2 * W ^ 11 +
        16007286189525571161 * S ^ 3 * W ^ 10 +
        63019702198771348680 * S ^ 4 * W ^ 9 +
        175638057545798528148 * S ^ 5 * W ^ 8 +
        356953530545774531928 * S ^ 6 * W ^ 7 +
        535593080351285733231 * S ^ 7 * W ^ 6 +
        592518640282104785184 * S ^ 8 * W ^ 5 +
        475883425187224064010 * S ^ 9 * W ^ 4 +
        268202795047968754233 * S ^ 10 * W ^ 3 +
        99428381734498769043 * S ^ 11 * W ^ 2 +
        21309563799962815806 * S ^ 12 * W +
        1909160676657413024 * S ^ 13 := by
    subst hS hW; unfold nc22; ring
  have hpos : 0 < 589454038778662817039794921875 * nc22 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc41_pos (h1 : 18 ≤ 15 * t) (h2 : 15 * t ≤ 31) : 0 < nc41 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 15 * t - 18 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 31 - 15 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 114943537561839249322760009765625 * nc41 t =
        291798334995999039 * W ^ 14 +
        5854682705046344442 * S * W ^ 13 +
        54043356853744980696 * S ^ 2 * W ^ 12 +
        304273155117506805243 * S ^ 3 * W ^ 11 +
        1166974395830256472524 * S ^ 4 * W ^ 10 +
        3222389970589390211871 * S ^ 5 * W ^ 9 +
        6596444571756932779263 * S ^ 6 * W ^ 8 +
        10145531475139485371544 * S ^ 7 * W ^ 7 +
        11740867909232647036527 * S ^ 8 * W ^ 6 +
        10123530273979800772536 * S ^ 9 * W ^ 5 +
        6356867307461324375436 * S ^ 10 * W ^ 4 +
        2789677653254240421933 * S ^ 11 * W ^ 3 +
        796470383967126647454 * S ^ 12 * W ^ 2 +
        129533451581601935907 * S ^ 13 * W +
        8834876306429271826 * S ^ 14 := by
    subst hS hW; unfold nc41; ring
  have hpos : 0 < 114943537561839249322760009765625 * nc41 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc51_pos (h1 : 18 ≤ 15 * t) (h2 : 15 * t ≤ 31) : 0 < nc51 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 15 * t - 18 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 31 - 15 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 15501749869261349560546875 * nc51 t =
        60167161548036 * W ^ 11 +
        955028366309907 * S * W ^ 10 +
        6840997215792120 * S ^ 2 * W ^ 9 +
        29183667105088170 * S ^ 3 * W ^ 8 +
        82267948965466080 * S ^ 4 * W ^ 7 +
        160402656158306424 * S ^ 5 * W ^ 6 +
        219398661277592958 * S ^ 6 * W ^ 5 +
        208153249709983290 * S ^ 7 * W ^ 4 +
        131255741957365440 * S ^ 8 * W ^ 3 +
        49743449369082135 * S ^ 9 * W ^ 2 +
        8634553105264404 * S ^ 10 * W +
        16434653471038 * S ^ 11 := by
    subst hS hW; unfold nc51; ring
  have hpos : 0 < 15501749869261349560546875 * nc51 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc42_pos (h1 : 18 ≤ 15 * t) (h2 : 15 * t ≤ 31) : 0 < nc42 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 15 * t - 18 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 31 - 15 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 852291963078842803822100127410888671875 * nc42 t =
        740208799177141236723 * W ^ 17 +
        20373627195926964098442 * S * W ^ 16 +
        257818253759628207801057 * S ^ 2 * W ^ 15 +
        2000718641000743966219545 * S ^ 3 * W ^ 14 +
        10693104630907592954158515 * S ^ 4 * W ^ 13 +
        41845548912976696504927518 * S ^ 5 * W ^ 12 +
        124295417145310437606065382 * S ^ 6 * W ^ 11 +
        286416960548918228973513882 * S ^ 7 * W ^ 10 +
        518495998884137684922015855 * S ^ 8 * W ^ 9 +
        741618232517986560998589510 * S ^ 9 * W ^ 8 +
        838056062725536114783055746 * S ^ 10 * W ^ 7 +
        744008306159935016333847324 * S ^ 11 * W ^ 6 +
        512881024863328744966405569 * S ^ 12 * W ^ 5 +
        269305704805210884944023905 * S ^ 13 * W ^ 4 +
        104521545681161860584664335 * S ^ 14 * W ^ 3 +
        28541667675533049487727829 * S ^ 15 * W ^ 2 +
        4988210344634196607345656 * S ^ 16 * W +
        432418499234248981138816 * S ^ 17 := by
    subst hS hW; unfold nc42; ring
  have hpos : 0 < 852291963078842803822100127410888671875 * nc42 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem r33_pos (h1 : 17 ≤ 14 * t) (h2 : 14 * t ≤ 29) : 0 < r33 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = 14 * t - 17 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 29 - 14 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 14266910741526944359910498893824 * r33 t =
        1309682497861253 * W ^ 14 +
        231729025758266134 * S * W ^ 13 +
        4037651653644751079 * S ^ 2 * W ^ 12 +
        33527643291717807932 * S ^ 3 * W ^ 11 +
        170661952799057271181 * S ^ 4 * W ^ 10 +
        589859247630683336138 * S ^ 5 * W ^ 9 +
        1456101554194094795463 * S ^ 6 * W ^ 8 +
        2631363575668854324936 * S ^ 7 * W ^ 7 +
        3507801836186180533287 * S ^ 8 * W ^ 6 +
        3424927214132594958410 * S ^ 9 * W ^ 5 +
        2390391772481818736365 * S ^ 10 * W ^ 4 +
        1133632850075884580156 * S ^ 11 * W ^ 3 +
        329131615408305078215 * S ^ 12 * W ^ 2 +
        44899042961741198230 * S ^ 13 * W +
        312326463170896229 * S ^ 14 := by
    subst hS hW; unfold r33; ring
  have hpos : 0 < 14266910741526944359910498893824 * r33 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc31_pos_low (h1 : 1 ≤ t) (h2 : t ≤ 2) : 0 < nc31 t := by
  obtain ⟨S, hS⟩ : ∃ S, S = t - 1 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 2 - t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 1 * nc31 t =
        2 * W ^ 17 +
        61 * S * W ^ 16 +
        851 * S ^ 2 * W ^ 15 +
        7257 * S ^ 3 * W ^ 14 +
        42537 * S ^ 4 * W ^ 13 +
        182325 * S ^ 5 * W ^ 12 +
        592558 * S ^ 6 * W ^ 11 +
        1492096 * S ^ 7 * W ^ 10 +
        2945549 * S ^ 8 * W ^ 9 +
        4577751 * S ^ 9 * W ^ 8 +
        5585358 * S ^ 10 * W ^ 7 +
        5295695 * S ^ 11 * W ^ 6 +
        3826165 * S ^ 12 * W ^ 5 +
        2037774 * S ^ 13 * W ^ 4 +
        756347 * S ^ 14 * W ^ 3 +
        176638 * S ^ 15 * W ^ 2 +
        20762 * S ^ 16 * W +
        533 * S ^ 17 := by
    subst hS hW; unfold nc31; ring
  have hpos : 0 < 1 * nc31 t := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

theorem nc31_neg_high (h1 : 21 ≤ 10 * t) (h2 : 10 * t ≤ 26) : nc31 t < 0 := by
  obtain ⟨S, hS⟩ : ∃ S, S = 10 * t - 21 := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 26 - 10 * t := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 76293945312500000000000000000 * (-nc31 t) =
        174249325528891068139 * W ^ 17 +
        4810824639640472867478 * S * W ^ 16 +
        57730091716989193379344 * S ^ 2 * W ^ 15 +
        412221325444046387392320 * S ^ 3 * W ^ 14 +
        1991782503865955188790720 * S ^ 4 * W ^ 13 +
        6971215885278632322926432 * S ^ 5 * W ^ 12 +
        18398921893578659566171584 * S ^ 6 * W ^ 11 +
        37530516078900003817124992 * S ^ 7 * W ^ 10 +
        60034838241779263449341440 * S ^ 8 * W ^ 9 +
        75847674329316156049072640 * S ^ 9 * W ^ 8 +
        75746562344163276894543872 * S ^ 10 * W ^ 7 +
        59476189200927567583709184 * S ^ 11 * W ^ 6 +
        36265559379914582818250752 * S ^ 12 * W ^ 5 +
        16802572485138731205509120 * S ^ 13 * W ^ 4 +
        5706606899277729925201920 * S ^ 14 * W ^ 3 +
        1336431717639179847368704 * S ^ 15 * W ^ 2 +
        192181202206279697891328 * S ^ 16 * W +
        12724958543544999215104 * S ^ 17 := by
    subst hS hW; unfold nc31; ring
  have hpos : 0 < 76293945312500000000000000000 * (-nc31 t) := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  have := pos_of_mul_pos_right hpos (by positivity)
  linarith

/-! ## 2. The `(3,1)` character of the reverse word -/

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `nc31 (2 + v)`, expanded. -/
theorem nc31_shift (v : K) : nc31 (2 + v) =
    533 + (-11701) * v ^ 1 + (-83066) * v ^ 2 + (-235777) * v ^ 3 + (-362274) * v ^ 4 +
      (-281026) * v ^ 5 + 36641 * v ^ 6 + 388016 * v ^ 7 + 545952 * v ^ 8 + 472017 * v ^ 9 +
      291764 * v ^ 10 + 134921 * v ^ 11 + 47215 * v ^ 12 + 12402 * v ^ 13 + 2380 * v ^ 14 +
      316 * v ^ 15 + 26 * v ^ 16 + 1 * v ^ 17 := by
  unfold nc31; ring

/-- Differences of consecutive powers shrink by a factor of five per step below `1/10`. -/
theorem pow_diff_fifth {v w : K} (hv : 0 ≤ v) (h : v < w) (hw : 10 * w ≤ 1) (k : ℕ) :
    5 * (w ^ (k + 2) - v ^ (k + 2)) ≤ w ^ (k + 1) - v ^ (k + 1) := by
  have hd : 0 ≤ w - v := sub_nonneg.2 h.le
  have hw0 : 0 ≤ w := hv.trans h.le
  have hk : v ^ k ≤ w ^ k := pow_le_pow_left₀ hv h.le k
  have a : 0 ≤ w * (w ^ k - v ^ k) := mul_nonneg hw0 (sub_nonneg.2 hk)
  have b : 0 ≤ (1 - 10 * w) * (w ^ (k + 1) - v ^ (k + 1)) :=
    mul_nonneg (by linarith) (sub_nonneg.2 (pow_le_pow_left₀ hv h.le (k + 1)))
  have c : 0 ≤ (1 - 10 * v) * (v ^ k * (w - v)) :=
    mul_nonneg (by linarith) (mul_nonneg (pow_nonneg hv k) hd)
  linarith [show 2 * (w ^ (k + 1) - v ^ (k + 1) - 5 * (w ^ (k + 2) - v ^ (k + 2))) =
    (1 - 10 * w) * (w ^ (k + 1) - v ^ (k + 1)) + w * (w ^ k - v ^ k) +
      (1 - 10 * v) * (v ^ k * (w - v)) by ring]

/-- `nc31` decreases on `2 ≤ t ≤ 21/10`. -/
theorem nc31_strictAnti {s : K} (h1 : 2 ≤ t) (h : t < s) (h2 : 10 * s ≤ 21) :
    nc31 s < nc31 t := by
  obtain ⟨v, rfl⟩ : ∃ v, t = 2 + v := ⟨t - 2, by ring⟩
  obtain ⟨w, rfl⟩ : ∃ w, s = 2 + w := ⟨s - 2, by ring⟩
  have hv : 0 ≤ v := by linarith
  have hvw : v < w := by linarith
  have hw : 10 * w ≤ 1 := by linarith
  rw [nc31_shift, nc31_shift]
  have d2 := pow_diff_fifth hv hvw hw 0
  have d3 := pow_diff_fifth hv hvw hw 1
  have d4 := pow_diff_fifth hv hvw hw 2
  have d5 := pow_diff_fifth hv hvw hw 3
  have d6 := pow_diff_fifth hv hvw hw 4
  have d7 := pow_diff_fifth hv hvw hw 5
  have d8 := pow_diff_fifth hv hvw hw 6
  have d9 := pow_diff_fifth hv hvw hw 7
  have d10 := pow_diff_fifth hv hvw hw 8
  have d11 := pow_diff_fifth hv hvw hw 9
  have d12 := pow_diff_fifth hv hvw hw 10
  have d13 := pow_diff_fifth hv hvw hw 11
  have d14 := pow_diff_fifth hv hvw hw 12
  have d15 := pow_diff_fifth hv hvw hw 13
  have d16 := pow_diff_fifth hv hvw hw 14
  have d17 := pow_diff_fifth hv hvw hw 15
  have m2 := pow_le_pow_left₀ hv hvw.le 2
  have m3 := pow_le_pow_left₀ hv hvw.le 3
  have m4 := pow_le_pow_left₀ hv hvw.le 4
  have m5 := pow_le_pow_left₀ hv hvw.le 5
  have m6 := pow_le_pow_left₀ hv hvw.le 6
  have m7 := pow_le_pow_left₀ hv hvw.le 7
  have m8 := pow_le_pow_left₀ hv hvw.le 8
  have m9 := pow_le_pow_left₀ hv hvw.le 9
  have m10 := pow_le_pow_left₀ hv hvw.le 10
  have m11 := pow_le_pow_left₀ hv hvw.le 11
  have m12 := pow_le_pow_left₀ hv hvw.le 12
  have m13 := pow_le_pow_left₀ hv hvw.le 13
  have m14 := pow_le_pow_left₀ hv hvw.le 14
  have m15 := pow_le_pow_left₀ hv hvw.le 15
  have m16 := pow_le_pow_left₀ hv hvw.le 16
  have m17 := pow_le_pow_left₀ hv hvw.le 17
  simp only [Nat.reduceAdd, pow_one] at *
  linarith

/-- **One sign change on `1 ≤ t ≤ 13/5`**: the `(3,1)` numerator is non-negative exactly up to its
root. -/
theorem nc31_nonneg_iff {ρ : K} (h1 : 1 ≤ t) (h2 : 5 * t ≤ 13) (g1 : 1 ≤ ρ) (g2 : 5 * ρ ≤ 13)
    (h0 : nc31 ρ = 0) : 0 ≤ nc31 t ↔ t ≤ ρ := by
  have r1 : 2 < ρ := by
    by_contra hn
    exact (nc31_pos_low (by linarith) (not_lt.1 hn)).ne' h0
  have r2 : 10 * ρ < 21 := by
    by_contra hn
    exact (nc31_neg_high (not_lt.1 hn) (by linarith)).ne h0
  constructor
  · intro h
    by_contra hn
    rw [not_le] at hn
    rcases le_total (10 * t) 21 with hc | hc
    · have := nc31_strictAnti r1.le hn hc
      linarith
    · have := nc31_neg_high hc (by linarith)
      linarith
  · intro h
    rcases le_total t 2 with hc | hc
    · exact (nc31_pos_low (by linarith) hc).le
    · rcases h.eq_or_lt with rfl | h
      · exact h0.ge
      · have := nc31_strictAnti hc h r2.le
        linarith

/-- Lower bound on `2 ≤ t`. -/
theorem nc31_lower {v : K} (hv : 0 ≤ v) :
    533 - 11701 * v - 83066 * v ^ 2 - 235777 * v ^ 3 - 362274 * v ^ 4 - 281026 * v ^ 5 ≤ nc31 (2 +
      v) := by
  rw [nc31_shift]
  have p : ∀ k, 0 ≤ v ^ k := pow_nonneg hv
  linarith [p 6, p 7, p 8, p 9, p 10, p 11, p 12, p 13, p 14, p 15, p 16, p 17]

/-- Upper bound on `2 ≤ t ≤ 21/10`. -/
theorem nc31_upper {v : K} (hv : 0 ≤ v) (h : 10 * v ≤ 1) :
    nc31 (2 + v) ≤ 533 - 11701 * v - 83066 * v ^ 2 - 235777 * v ^ 3 - 362274 * v ^ 4 -
      272885 * v ^ 5 := by
  rw [nc31_shift]
  have p : ∀ k, 10 * v ^ (k + 1) ≤ v ^ k := fun k => by
    have := mul_nonneg (pow_nonneg hv k) (sub_nonneg.2 h)
    linarith [show v ^ k * (1 - 10 * v) = v ^ k - 10 * v ^ (k + 1) by ring]
  have p5 := pow_nonneg hv 5
  have p5_ := p 5
  have p6_ := p 6
  have p7_ := p 7
  have p8_ := p 8
  have p9_ := p 9
  have p10_ := p 10
  have p11_ := p 11
  have p12_ := p 12
  have p13_ := p 13
  have p14_ := p 14
  have p15_ := p 15
  have p16_ := p 16
  simp only [Nat.reduceAdd] at *
  linarith

/-- Below the bracket, the `(3,1)` character of the reverse word is positive. -/
theorem nc31_pos (h1 : 1 ≤ q) (h : 10 ^ 6 * q ≤ 1426743) : 0 < nc31 (q ^ 2) := by
  have h' := sq_le_of_le h1 (n := 1426743) (by rw [Nat.cast_ofNat]; exact h)
  rcases le_total (q ^ 2) 2 with hc | hc
  · exact nc31_pos_low (by linarith [one_le_pow₀ (n := 2) h1]) hc
  · obtain ⟨v, hv⟩ : ∃ v, q ^ 2 = 2 + v := ⟨q ^ 2 - 2, by ring⟩
    rw [hv] at hc h' ⊢
    have hv0 : 0 ≤ v := by linarith
    have hb : 10 ^ 12 * v ≤ 35595588049 := by norm_num at h' ⊢; linarith
    have b2 := pow_le_pow_left₀ (by positivity) hb 2
    have b3 := pow_le_pow_left₀ (by positivity) hb 3
    have b4 := pow_le_pow_left₀ (by positivity) hb 4
    have b5 := pow_le_pow_left₀ (by positivity) hb 5
    refine lt_of_lt_of_le ?_ (nc31_lower hv0)
    rw [mul_pow] at b2 b3 b4 b5
    norm_num at hb b2 b3 b4 b5
    linarith

/-- Above the bracket, up to `t = 13/5`, it is negative. -/
theorem nc31_neg (h : 1426744 ≤ 10 ^ 6 * q) (h2 : 5 * q ^ 2 ≤ 13) : nc31 (q ^ 2) < 0 := by
  have h' := le_sq_of_le (x := q) (n := 1426744) (by rw [Nat.cast_ofNat]; exact h)
  rcases le_total (10 * q ^ 2) 21 with hc | hc
  · obtain ⟨v, hv⟩ : ∃ v, q ^ 2 = 2 + v := ⟨q ^ 2 - 2, by ring⟩
    rw [hv] at hc h' ⊢
    have hb : 35598441536 ≤ 10 ^ 12 * v := by norm_num at h' ⊢; linarith
    have hv0 : 0 ≤ v := by
      by_contra hn
      have := mul_neg_of_pos_of_neg (show (0 : K) < 10 ^ 12 by positivity) (not_le.1 hn)
      linarith
    have b2 := pow_le_pow_left₀ (by positivity) hb 2
    have b3 := pow_le_pow_left₀ (by positivity) hb 3
    have b4 := pow_le_pow_left₀ (by positivity) hb 4
    have b5 := pow_le_pow_left₀ (by positivity) hb 5
    refine lt_of_le_of_lt (nc31_upper hv0 (by linarith)) ?_
    rw [mul_pow] at b2 b3 b4 b5
    norm_num at hb b2 b3 b4 b5
    linarith
  · exact nc31_neg_high hc (by linarith)

/-- **Bracket for the upper end of the window of the reverse word.** -/
theorem nc31_root_bracket (hr : 1 ≤ r) (hr' : 5 * r ^ 2 ≤ 13) (h0 : nc31 (r ^ 2) = 0) :
    1426743 < 10 ^ 6 * r ∧ 10 ^ 6 * r < 1426744 := by
  constructor <;> by_contra hn <;> rw [not_lt] at hn
  · exact absurd h0 (nc31_pos hr hn).ne'
  · exact absurd h0 (nc31_neg hn hr').ne

end QOU.Nuclear.BondWordB10Characters
