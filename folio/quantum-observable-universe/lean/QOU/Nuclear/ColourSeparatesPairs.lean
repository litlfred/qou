import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Colour separates the deuteron kind from two neutrons (bean qou-6ldx)

Two nucleons exchange two strands. Colour and isospin cross by the word, spin crosses by the mirror word. With `x = q ^ 2` the value of a word on a pair
of nucleons is `q ^ (-w / 3)` (writhe `w`, the colour scale on a singlet), times a colour factor, times a factor for isospin and spin.

**The input.** The tables `colour`, `pn`, `nn` list these factors for the 256 words with two crossings between the nucleons (twelve kinds) and for the
sixteen words `σ₃ σ₂ σ₄ σ₃` with any signs (seven kinds). They were computed by exact rational arithmetic outside Lean
(`computations/probes/q_ilp_spin/colour_kinds.py`). Lean proves what follows from them. Positive factors that are the same for every kind are left out, and
`y = q ^ (2 / 3)` enters by `y ^ 3 = x`.

* `Two.nn_eq`, `Four.nn_eq`: without colour the two pairs have the same values, exchanged by the mirror image.
* `least_two`, `least_four`: with colour, for `1 < q ≤ 6 / 5`, the deuteron kind has a value below all values of two neutrons.
  This is over all words of the tables; the constraint rows of the q-ILP exclude some of them from about `q = 1.19` on.
* `largest_two`: for `1 < q`, `q ^ 2 ≤ 5 / 4`, it also has a value above all values of two neutrons.
-/

namespace QOU.Nuclear.ColourSeparatesPairs

section Tables

variable {R : Type*} [CommRing R]

/-- The twelve kinds of words with two crossings between the nucleons. -/
inductive Two
  | k0 | k1 | k2 | k3 | k4 | k5 | k6 | k7 | k8 | k9 | k10 | k11

/-- Twice this number is two more than the writhe with its sign turned: `0`, `1`, `2` for writhe `2`, `0`, `-2`. -/
def Two.turns : Two → ℕ
  | .k0 => 0
  | .k1 => 1
  | .k2 => 2
  | .k3 => 0
  | .k4 => 1
  | .k5 => 2
  | .k6 => 0
  | .k7 => 1
  | .k8 => 2
  | .k9 => 0
  | .k10 => 1
  | .k11 => 2

/-- The colour factor, times `x ^ 2 (x ^ 2 + x + 1)`. -/
def Two.colour (x : R) : Two → R
  | .k0 => x ^ 3 * (x ^ 2 - x + 1)
  | .k1 => x ^ 3
  | .k2 => x * (x ^ 2 - x + 1)
  | .k3 => x * (x ^ 4 - 2 * x ^ 3 + 2 * x ^ 2 - x + 1)
  | .k4 => x * (-x ^ 3 + 2 * x ^ 2 - x + 1)
  | .k5 => x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)
  | .k6 => x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)
  | .k7 => x ^ 2 * (x ^ 3 - x ^ 2 + 2 * x - 1)
  | .k8 => x * (x ^ 4 - x ^ 3 + 2 * x ^ 2 - 2 * x + 1)
  | .k9 => -x ^ 6 + 3 * x ^ 5 - 4 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1
  | .k10 => -x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1
  | .k11 => -x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 4 * x ^ 2 + 3 * x - 1

/-- Isospin and spin on the deuteron kind, times `4 x ^ 6 (x ^ 2 + x + 1) ^ 3 / (x ^ 2 + 1)`. -/
def Two.pn (x : R) : Two → R
  | .k0 => x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1)
  | .k1 => x ^ 8 * (2)
  | .k2 => x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1)
  | .k3 => x ^ 3 * (x ^ 11 + x ^ 10 - 2 * x ^ 9 + 3 * x ^ 7 - 7 * x ^ 6 + 9 * x ^ 5 - 7 * x ^ 4 + 4 * x ^ 3 - x + 1)
  | .k4 => x ^ 4 * (x ^ 9 - x ^ 8 + x ^ 7 + 2 * x ^ 6 - 7 * x ^ 5 + 6 * x ^ 4 - 3 * x ^ 3 + 2 * x ^ 2 + 2 * x - 1)
  | .k5 => x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)
  | .k6 => x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)
  | .k7 => x ^ 3 * (-x ^ 9 + 2 * x ^ 8 + 2 * x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 7 * x ^ 4 + 2 * x ^ 3 + x ^ 2 - x + 1)
  | .k8 => x ^ 2 * (x ^ 11 - x ^ 10 + 4 * x ^ 8 - 7 * x ^ 7 + 9 * x ^ 6 - 7 * x ^ 5 + 3 * x ^ 4 - 2 * x ^ 2 + x + 1)
  | .k9 => -x ^ 15 + 4 * x ^ 13 - 3 * x ^ 11 + 17 * x ^ 10 - 43 * x ^ 9 + 46 * x ^ 8 - 42 * x ^ 7 + 34 * x ^ 6 - 7 * x ^ 5 - 2 * x ^ 4 + x ^ 3 - 4 * x ^ 2 + x + 1
  | .k10 => x ^ 2 * (-x ^ 12 + 4 * x ^ 11 - 3 * x ^ 10 - 5 * x ^ 9 + 20 * x ^ 8 - 35 * x ^ 7 + 42 * x ^ 6 - 35 * x ^ 5 + 20 * x ^ 4 - 5 * x ^ 3 - 3 * x ^ 2 + 4 * x - 1)
  | .k11 => x * (x ^ 15 + x ^ 14 - 4 * x ^ 13 + x ^ 12 - 2 * x ^ 11 - 7 * x ^ 10 + 34 * x ^ 9 - 42 * x ^ 8 + 46 * x ^ 7 - 43 * x ^ 6 + 17 * x ^ 5 - 3 * x ^ 4 + 4 * x ^ 2 - 1)

/-- Isospin and spin on two neutrons, with the same factor. -/
def Two.nn (x : R) : Two → R
  | .k0 => x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1)
  | .k1 => x ^ 8 * (2)
  | .k2 => x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1)
  | .k3 => x ^ 2 * (x ^ 11 - x ^ 10 + 4 * x ^ 8 - 7 * x ^ 7 + 9 * x ^ 6 - 7 * x ^ 5 + 3 * x ^ 4 - 2 * x ^ 2 + x + 1)
  | .k4 => x ^ 3 * (-x ^ 9 + 2 * x ^ 8 + 2 * x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 7 * x ^ 4 + 2 * x ^ 3 + x ^ 2 - x + 1)
  | .k5 => x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)
  | .k6 => x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)
  | .k7 => x ^ 4 * (x ^ 9 - x ^ 8 + x ^ 7 + 2 * x ^ 6 - 7 * x ^ 5 + 6 * x ^ 4 - 3 * x ^ 3 + 2 * x ^ 2 + 2 * x - 1)
  | .k8 => x ^ 3 * (x ^ 11 + x ^ 10 - 2 * x ^ 9 + 3 * x ^ 7 - 7 * x ^ 6 + 9 * x ^ 5 - 7 * x ^ 4 + 4 * x ^ 3 - x + 1)
  | .k9 => x * (x ^ 15 + x ^ 14 - 4 * x ^ 13 + x ^ 12 - 2 * x ^ 11 - 7 * x ^ 10 + 34 * x ^ 9 - 42 * x ^ 8 + 46 * x ^ 7 - 43 * x ^ 6 + 17 * x ^ 5 - 3 * x ^ 4 + 4 * x ^ 2 - 1)
  | .k10 => x ^ 2 * (-x ^ 12 + 4 * x ^ 11 - 3 * x ^ 10 - 5 * x ^ 9 + 20 * x ^ 8 - 35 * x ^ 7 + 42 * x ^ 6 - 35 * x ^ 5 + 20 * x ^ 4 - 5 * x ^ 3 - 3 * x ^ 2 + 4 * x - 1)
  | .k11 => -x ^ 15 + 4 * x ^ 13 - 3 * x ^ 11 + 17 * x ^ 10 - 43 * x ^ 9 + 46 * x ^ 8 - 42 * x ^ 7 + 34 * x ^ 6 - 7 * x ^ 5 - 2 * x ^ 4 + x ^ 3 - 4 * x ^ 2 + x + 1

/-- The kind of the mirror word. -/
def Two.mirror : Two → Two
  | .k0 => .k2
  | .k1 => .k1
  | .k2 => .k0
  | .k3 => .k8
  | .k4 => .k7
  | .k5 => .k6
  | .k6 => .k5
  | .k7 => .k4
  | .k8 => .k3
  | .k9 => .k11
  | .k10 => .k10
  | .k11 => .k9

/-- The seven kinds of words `σ₃ σ₂ σ₄ σ₃` with signs. -/
inductive Four
  | f0 | f1 | f2 | f3 | f4 | f5 | f6

/-- Half of (four minus the writhe). -/
def Four.turns : Four → ℕ
  | .f0 => 0
  | .f1 => 1
  | .f2 => 2
  | .f3 => 2
  | .f4 => 3
  | .f5 => 2
  | .f6 => 4

/-- The colour factor, times `x ^ 2 (x ^ 2 + x + 1)`. -/
def Four.colour (x : R) : Four → R
  | .f0 => x ^ 5
  | .f1 => x ^ 3 * (x ^ 2 - x + 1)
  | .f2 => x ^ 3
  | .f3 => x * (x ^ 5 - x ^ 4 + x ^ 2 - x + 1)
  | .f4 => x * (x ^ 2 - x + 1)
  | .f5 => x ^ 5 - x ^ 4 + x ^ 3 - x + 1
  | .f6 => x

/-- Isospin and spin on the deuteron kind, times `4 x ^ 6 (x ^ 2 + x + 1) ^ 3 / (x ^ 2 + 1)`. -/
def Four.pn (x : R) : Four → R
  | .f0 => x ^ 7 * (x ^ 3 + x ^ 2 + x - 1)
  | .f1 => x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1)
  | .f2 => x ^ 8 * (2)
  | .f3 => x ^ 3 * (x ^ 10 - 2 * x ^ 9 + 3 * x ^ 8 - 4 * x ^ 6 + 6 * x ^ 5 - 3 * x ^ 4 - x ^ 3 + 2 * x ^ 2 - x + 1)
  | .f4 => x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1)
  | .f5 => x ^ 3 * (x ^ 10 - x ^ 9 + 2 * x ^ 8 - x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 4 * x ^ 4 + 3 * x ^ 2 - 2 * x + 1)
  | .f6 => x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)

/-- Isospin and spin on two neutrons, with the same factor. -/
def Four.nn (x : R) : Four → R
  | .f0 => x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)
  | .f1 => x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1)
  | .f2 => x ^ 8 * (2)
  | .f3 => x ^ 3 * (x ^ 10 - x ^ 9 + 2 * x ^ 8 - x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 4 * x ^ 4 + 3 * x ^ 2 - 2 * x + 1)
  | .f4 => x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1)
  | .f5 => x ^ 3 * (x ^ 10 - 2 * x ^ 9 + 3 * x ^ 8 - 4 * x ^ 6 + 6 * x ^ 5 - 3 * x ^ 4 - x ^ 3 + 2 * x ^ 2 - x + 1)
  | .f6 => x ^ 7 * (x ^ 3 + x ^ 2 + x - 1)

/-- The kind of the mirror word. -/
def Four.mirror : Four → Four
  | .f0 => .f6
  | .f1 => .f4
  | .f2 => .f2
  | .f3 => .f5
  | .f4 => .f1
  | .f5 => .f3
  | .f6 => .f0

/-- The value on the deuteron kind, up to a positive factor common to all kinds. -/
def Two.deuteron (x y : R) (j : Two) : R := y ^ j.turns * (j.colour x * j.pn x)

/-- The value on two neutrons, up to the same factor. -/
def Two.neutrons (x y : R) (j : Two) : R := y ^ j.turns * (j.colour x * j.nn x)

/-- **Without colour the mirror image exchanges the two pairs.** -/
theorem Two.nn_eq (x : R) (j : Two) : j.nn x = j.mirror.pn x := by cases j <;> rfl

/-- The value on the deuteron kind, up to a positive factor common to all kinds. -/
def Four.deuteron (x y : R) (j : Four) : R := y ^ j.turns * (j.colour x * j.pn x)

/-- The value on two neutrons, up to the same factor. -/
def Four.neutrons (x y : R) (j : Four) : R := y ^ j.turns * (j.colour x * j.nn x)

/-- **Without colour the mirror image exchanges the two pairs.** -/
theorem Four.nn_eq (x : R) (j : Four) : j.nn x = j.mirror.pn x := by cases j <;> rfl

end Tables

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem three_mul_le {x y : R} (hy : 1 < y) (h : y ^ 3 = x) : 3 * y ≤ 2 + x := by
  have : 0 ≤ (y - 1) ^ 2 * (y + 2) := by
    have := one_pos.trans hy
    positivity
  have e : (y - 1) ^ 2 * (y + 2) = 2 + y ^ 3 - 3 * y := by ring
  rw [e, h] at this
  exact sub_nonneg.mp this

private theorem pow_step {x y D : R} (k : ℕ) (y0 : 0 < y) (yb : 3 * y ≤ 2 + x) (hD : 0 ≤ D) :
    3 ^ k * (y ^ k * D) ≤ D * (2 + x) ^ k := by
  have := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) yb k) hD
  calc 3 ^ k * (y ^ k * D) = D * (3 * y) ^ k := by rw [mul_pow]; ring
    _ ≤ _ := this

private theorem lt_step {x y D N : R} (k l : ℕ) (y0 : 0 < y) (yb : 3 * y ≤ 2 + x) (hD : 0 < D)
    (h : 0 < 3 ^ k * N - D * (2 + x) ^ k) : y ^ (l + k) * D < y ^ l * N := by
  have a : 3 ^ k * (y ^ k * D) < 3 ^ k * N := (pow_step k y0 yb hD.le).trans_lt (sub_pos.mp h)
  have b := lt_of_mul_lt_mul_left a (by positivity)
  calc y ^ (l + k) * D = y ^ l * (y ^ k * D) := by rw [pow_add]; ring
    _ < _ := mul_lt_mul_of_pos_left b (by positivity)

private theorem gt_step {x y D N : R} (k l : ℕ) (y0 : 0 < y) (yb : 3 * y ≤ 2 + x) (hD : 0 < D)
    (h : 0 < 3 ^ k * D - N * (2 + x) ^ k) : y ^ (l + k) * N < y ^ l * D := by
  have b : y ^ k * N < D := by
    rcases le_or_gt 0 N with hN | hN
    · exact lt_of_mul_lt_mul_left ((pow_step k y0 yb hN).trans_lt (sub_pos.mp h)) (by positivity)
    · exact (mul_neg_of_pos_of_neg (by positivity) hN).trans hD
  calc y ^ (l + k) * N = y ^ l * (y ^ k * N) := by rw [pow_add]; ring
    _ < _ := mul_lt_mul_of_pos_left b (by positivity)

private theorem least_pos {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 505447028499293771 * (((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) = 2 * v ^ 17 + 982 * u * v ^ 16 + 226672 * u ^ 2 * v ^ 15 + 32687184 * u ^ 3 * v ^ 14
      + 3300280576 * u ^ 4 * v ^ 13 + 247759477879 * u ^ 5 * v ^ 12 + 14330947896678 * u ^ 6 * v ^ 11 + 652786438852405 * u ^ 7 * v ^ 10
      + 23717620418109332 * u ^ 8 * v ^ 9 + 691368438826753963 * u ^ 9 * v ^ 8 + 16162975668501504766 * u ^ 10 * v ^ 7 + 300978473058090119672 * u ^ 11 * v ^ 6
      + 4399823775916819825342 * u ^ 12 * v ^ 5 + 49247003989873350251928 * u ^ 13 * v ^ 4 + 405126977233594966610112 * u ^ 14 * v ^ 3 + 2285657590001335627094784 * u ^ 15 * v ^ 2
      + 7764704289921546534237696 * u ^ 16 * v + 11575126665142933997205504 * u ^ 17 := by
    rw [hu, hv]; ring
  have pos : 0 < 505447028499293771 * (((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_0 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 9 * ((x ^ 3 * (x ^ 2 - x + 1)) * (x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 61159090448414546291 * (9 * ((x ^ 3 * (x ^ 2 - x + 1)) * (x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2) = 858 * u * v ^ 18 + 468622 * u ^ 2 * v ^ 17 + 120763709 * u ^ 3 * v ^ 16 + 19512755834 * u ^ 4 * v ^ 15
      + 2215591542714 * u ^ 5 * v ^ 14 + 187769605529198 * u ^ 6 * v ^ 13 + 12312051541299323 * u ^ 7 * v ^ 12 + 638821241299682364 * u ^ 8 * v ^ 11
      + 26597487957046383938 * u ^ 9 * v ^ 10 + 895604553199734081352 * u ^ 10 * v ^ 9 + 24458709930302193835025 * u ^ 11 * v ^ 8 + 540745121546279156537690 * u ^ 12 * v ^ 7
      + 9612240476681422409898640 * u ^ 13 * v ^ 6 + 135614054246291359328713640 * u ^ 14 * v ^ 5 + 1486329706343666466124479648 * u ^ 15 * v ^ 4 + 12221363347196000041302762240 * u ^ 16 * v ^ 3
      + 71058868917909219756362916864 * u ^ 17 * v ^ 2 + 260953547623636579948843960320 * u ^ 18 * v + 455951909587974591843068092416 * u ^ 19 := by
    rw [hu, hv]; ring
  have pos : 0 < 61159090448414546291 * (9 * ((x ^ 3 * (x ^ 2 - x + 1)) * (x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_1 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 3 * ((x ^ 3) * (x ^ 8 * (2))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 5559917313492231481 * (3 * ((x ^ 3) * (x ^ 8 * (2))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1) = 308 * u * v ^ 17 + 157762 * u ^ 2 * v ^ 16 + 37944346 * u ^ 3 * v ^ 15 + 5691558378 * u ^ 4 * v ^ 14
      + 596335364449 * u ^ 5 * v ^ 13 + 46319601656614 * u ^ 6 * v ^ 12 + 2762218399220907 * u ^ 7 * v ^ 11 + 129198887832155614 * u ^ 8 * v ^ 10
      + 4799943016466964839 * u ^ 9 * v ^ 9 + 142505911915996225300 * u ^ 10 * v ^ 8 + 3382852075004058006724 * u ^ 11 * v ^ 7 + 63889533105035923684982 * u ^ 12 * v ^ 6
      + 949172895522815021224804 * u ^ 13 * v ^ 5 + 10873569856034322018503856 * u ^ 14 * v ^ 4 + 92908622451986441990246016 * u ^ 15 * v ^ 3 + 559042710656857136467135488 * u ^ 16 * v ^ 2
      + 2119964393717590196063941632 * u ^ 17 * v + 3824669862740107676240326656 * u ^ 18 := by
    rw [hu, hv]; ring
  have pos : 0 < 5559917313492231481 * (3 * ((x ^ 3) * (x ^ 8 * (2))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_2 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < ((x * (x ^ 2 - x + 1)) * (x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 505447028499293771 * (((x * (x ^ 2 - x + 1)) * (x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) = 110 * u * v ^ 16 + 54164 * u ^ 2 * v ^ 15 + 12494075 * u ^ 3 * v ^ 14 + 1792494781 * u ^ 4 * v ^ 13
      + 179059814681 * u ^ 5 * v ^ 12 + 13209553350994 * u ^ 6 * v ^ 11 + 744667965828809 * u ^ 7 * v ^ 10 + 32734723369559860 * u ^ 8 * v ^ 9
      + 1134490623183446760 * u ^ 9 * v ^ 8 + 31117212245404419387 * u ^ 10 * v ^ 7 + 673622314060177853668 * u ^ 11 * v ^ 6 + 11395937259622723536146 * u ^ 12 * v ^ 5
      + 147809868395770743445800 * u ^ 13 * v ^ 4 + 1422152988388954073930304 * u ^ 14 * v ^ 3 + 9581532643673199716956416 * u ^ 15 * v ^ 2 + 40427137498512976763042304 * u ^ 16 * v
      + 80557172698286070546794496 * u ^ 17 := by
    rw [hu, hv]; ring
  have pos : 0 < 505447028499293771 * (((x * (x ^ 2 - x + 1)) * (x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_3 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 9 * ((x * (x ^ 4 - 2 * x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 2 * (x ^ 11 - x ^ 10 + 4 * x ^ 8 - 7 * x ^ 7 + 9 * x ^ 6 - 7 * x ^ 5 + 3 * x ^ 4 - 2 * x ^ 2 + x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 61159090448414546291 * (9 * ((x * (x ^ 4 - 2 * x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 2 * (x ^ 11 - x ^ 10 + 4 * x ^ 8 - 7 * x ^ 7 + 9 * x ^ 6 - 7 * x ^ 5 + 3 * x ^ 4 - 2 * x ^ 2 + x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2) = 660 * u * v ^ 18 + 383878 * u ^ 2 * v ^ 17 + 104867180 * u ^ 3 * v ^ 16 + 17900877038 * u ^ 4 * v ^ 15
      + 2142036601023 * u ^ 5 * v ^ 14 + 190990275342086 * u ^ 6 * v ^ 13 + 13161757491125342 * u ^ 7 * v ^ 12 + 717367586135708640 * u ^ 8 * v ^ 11
      + 31372669363279802162 * u ^ 9 * v ^ 10 + 1109914376070098494258 * u ^ 10 * v ^ 9 + 31862673281626540826627 * u ^ 11 * v ^ 8 + 740936491862076340209995 * u ^ 12 * v ^ 7
      + 13861680633004201731218848 * u ^ 13 * v ^ 6 + 205923044142332607359659775 * u ^ 14 * v ^ 5 + 2376921032971821322596997596 * u ^ 15 * v ^ 4 + 20579481329986418391743508009 * u ^ 16 * v ^ 3
      + 125902546030650104703195266124 * u ^ 17 * v ^ 2 + 485837865677572941174759471024 * u ^ 18 * v + 890147288378129221349744510016 * u ^ 19 := by
    rw [hu, hv]; ring
  have pos : 0 < 61159090448414546291 * (9 * ((x * (x ^ 4 - 2 * x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 2 * (x ^ 11 - x ^ 10 + 4 * x ^ 8 - 7 * x ^ 7 + 9 * x ^ 6 - 7 * x ^ 5 + 3 * x ^ 4 - 2 * x ^ 2 + x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_4 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 3 * ((x * (-x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 3 * (-x ^ 9 + 2 * x ^ 8 + 2 * x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 7 * x ^ 4 + 2 * x ^ 3 + x ^ 2 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 5559917313492231481 * (3 * ((x * (-x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 3 * (-x ^ 9 + 2 * x ^ 8 + 2 * x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 7 * x ^ 4 + 2 * x ^ 3 + x ^ 2 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1) = 242 * u * v ^ 17 + 126082 * u ^ 2 * v ^ 16 + 30754570 * u ^ 3 * v ^ 15 + 4664432388 * u ^ 4 * v ^ 14
      + 492602611039 * u ^ 5 * v ^ 13 + 38437478413213 * u ^ 6 * v ^ 12 + 2294344465321953 * u ^ 7 * v ^ 11 + 106990407286338334 * u ^ 8 * v ^ 10
      + 3945447806994840245 * u ^ 9 * v ^ 9 + 115700541766054486879 * u ^ 10 * v ^ 8 + 2698020802940804998294 * u ^ 11 * v ^ 7 + 49750857694464602099501 * u ^ 12 * v ^ 6
      + 716824249942641962141152 * u ^ 13 * v ^ 5 + 7907144673714713451586155 * u ^ 14 * v ^ 4 + 64580833413239829496514352 * u ^ 15 * v ^ 3 + 368910671087182845732715296 * u ^ 16 * v ^ 2
      + 1321074940900588375335052032 * u ^ 17 * v + 2245668541348161678167206656 * u ^ 18 := by
    rw [hu, hv]; ring
  have pos : 0 < 5559917313492231481 * (3 * ((x * (-x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 3 * (-x ^ 9 + 2 * x ^ 8 + 2 * x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 7 * x ^ 4 + 2 * x ^ 3 + x ^ 2 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_5 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 505447028499293771 * (((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) = 88 * u * v ^ 16 + 42460 * u ^ 2 * v ^ 15 + 9540784 * u ^ 3 * v ^ 14 + 1324652384 * u ^ 4 * v ^ 13
      + 127118687410 * u ^ 5 * v ^ 12 + 8933726420201 * u ^ 6 * v ^ 11 + 475184893943188 * u ^ 7 * v ^ 10 + 19489896567924145 * u ^ 8 * v ^ 9
      + 622018060785956692 * u ^ 9 * v ^ 8 + 15468277058387735549 * u ^ 10 * v ^ 7 + 297979688630517661746 * u ^ 11 * v ^ 6 + 4385366386318514266296 * u ^ 12 * v ^ 5
      + 48121173423405481376714 * u ^ 13 * v ^ 4 + 378288457440614022345120 * u ^ 14 * v ^ 3 + 1991968833796975000009152 * u ^ 15 * v ^ 2 + 6200087568340739580080640 * u ^ 16 * v
      + 8439191882364287083792896 * u ^ 17 := by
    rw [hu, hv]; ring
  have pos : 0 < 505447028499293771 * (((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_6 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 9 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 61159090448414546291 * (9 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2) = 1056 * u * v ^ 18 + 577324 * u ^ 2 * v ^ 17 + 149238188 * u ^ 3 * v ^ 16 + 24252207782 * u ^ 4 * v ^ 15
      + 2778422115018 * u ^ 5 * v ^ 14 + 238487195190728 * u ^ 6 * v ^ 13 + 15909006890498678 * u ^ 7 * v ^ 12 + 844109575192797276 * u ^ 8 * v ^ 11
      + 36147864971409245879 * u ^ 9 * v ^ 10 + 1259928555225474634918 * u ^ 10 * v ^ 9 + 35859694626997233731057 * u ^ 11 * v ^ 8 + 832087299079535415609506 * u ^ 12 * v ^ 7
      + 15633429880613159036677981 * u ^ 13 * v ^ 6 + 234689057637543773517897248 * u ^ 14 * v ^ 5 + 2753434376338589527896219600 * u ^ 15 * v ^ 4 + 24357068295619110927025075200 * u ^ 16 * v ^ 3
      + 152923416524947247742903174912 * u ^ 17 * v ^ 2 + 607717225695603731758326448128 * u ^ 18 * v + 1149574658552728728249409007616 * u ^ 19 := by
    rw [hu, hv]; ring
  have pos : 0 < 61159090448414546291 * (9 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_7 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 3 * ((x ^ 2 * (x ^ 3 - x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 + x ^ 7 + 2 * x ^ 6 - 7 * x ^ 5 + 6 * x ^ 4 - 3 * x ^ 3 + 2 * x ^ 2 + 2 * x - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 5559917313492231481 * (3 * ((x ^ 2 * (x ^ 3 - x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 + x ^ 7 + 2 * x ^ 6 - 7 * x ^ 5 + 6 * x ^ 4 - 3 * x ^ 3 + 2 * x ^ 2 + 2 * x - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1) = 374 * u * v ^ 17 + 197428 * u ^ 2 * v ^ 16 + 49206982 * u ^ 3 * v ^ 15 + 7695723552 * u ^ 4 * v ^ 14
      + 846416527165 * u ^ 5 * v ^ 13 + 69521958179311 * u ^ 6 * v ^ 12 + 4418573168466765 * u ^ 7 * v ^ 11 + 222081100068044932 * u ^ 8 * v ^ 10
      + 8940469766526655445 * u ^ 9 * v ^ 9 + 290035365622993447039 * u ^ 10 * v ^ 8 + 7583552308870022479324 * u ^ 11 * v ^ 7 + 158919458635797014139017 * u ^ 12 * v ^ 6
      + 2636189239315993949213164 * u ^ 13 * v ^ 5 + 33881898583714053088579968 * u ^ 14 * v ^ 4 + 325726530555967546294041984 * u ^ 15 * v ^ 3 + 2206172660504412610780399872 * u ^ 16 * v ^ 2
      + 9394958222816294252801571840 * u ^ 17 * v + 18929990531817030024075239424 * u ^ 18 := by
    rw [hu, hv]; ring
  have pos : 0 < 5559917313492231481 * (3 * ((x ^ 2 * (x ^ 3 - x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 + x ^ 7 + 2 * x ^ 6 - 7 * x ^ 5 + 6 * x ^ 4 - 3 * x ^ 3 + 2 * x ^ 2 + 2 * x - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_8 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < ((x * (x ^ 4 - x ^ 3 + 2 * x ^ 2 - 2 * x + 1)) * (x ^ 3 * (x ^ 11 + x ^ 10 - 2 * x ^ 9 + 3 * x ^ 7 - 7 * x ^ 6 + 9 * x ^ 5 - 7 * x ^ 4 + 4 * x ^ 3 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 61159090448414546291 * (((x * (x ^ 4 - x ^ 3 + 2 * x ^ 2 - 2 * x + 1)) * (x ^ 3 * (x ^ 11 + x ^ 10 - 2 * x ^ 9 + 3 * x ^ 7 - 7 * x ^ 6 + 9 * x ^ 5 - 7 * x ^ 4 + 4 * x ^ 3 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) = 132 * u * v ^ 18 + 75130 * u ^ 2 * v ^ 17 + 20274056 * u ^ 3 * v ^ 16 + 3448240686 * u ^ 4 * v ^ 15
      + 414407208369 * u ^ 5 * v ^ 14 + 37384352843134 * u ^ 6 * v ^ 13 + 2624386304119965 * u ^ 7 * v ^ 12 + 146621442026400297 * u ^ 8 * v ^ 11
      + 6609788514509064445 * u ^ 9 * v ^ 10 + 242243641224421798401 * u ^ 10 * v ^ 9 + 7234367910955013928429 * u ^ 11 * v ^ 8 + 175607121053882644041487 * u ^ 12 * v ^ 7
      + 3438332261638558438979319 * u ^ 13 * v ^ 6 + 53550943186233786005119286 * u ^ 14 * v ^ 5 + 648632550802875516034264261 * u ^ 15 * v ^ 4 + 5893535913791044398757490448 * u ^ 16 * v ^ 3
      + 37812576640656836135285742816 * u ^ 17 * v ^ 2 + 152811449716287104748324152064 * u ^ 18 * v + 292639117908960151405666166016 * u ^ 19 := by
    rw [hu, hv]; ring
  have pos : 0 < 61159090448414546291 * (((x * (x ^ 4 - x ^ 3 + 2 * x ^ 2 - 2 * x + 1)) * (x ^ 3 * (x ^ 11 + x ^ 10 - 2 * x ^ 9 + 3 * x ^ 7 - 7 * x ^ 6 + 9 * x ^ 5 - 7 * x ^ 4 + 4 * x ^ 3 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_9 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 9 * ((-x ^ 6 + 3 * x ^ 5 - 4 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x * (x ^ 15 + x ^ 14 - 4 * x ^ 13 + x ^ 12 - 2 * x ^ 11 - 7 * x ^ 10 + 34 * x ^ 9 - 42 * x ^ 8 + 46 * x ^ 7 - 43 * x ^ 6 + 17 * x ^ 5 - 3 * x ^ 4 + 4 * x ^ 2 - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 81402749386839761113321 * (9 * ((-x ^ 6 + 3 * x ^ 5 - 4 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x * (x ^ 15 + x ^ 14 - 4 * x ^ 13 + x ^ 12 - 2 * x ^ 11 - 7 * x ^ 10 + 34 * x ^ 9 - 42 * x ^ 8 + 46 * x ^ 7 - 43 * x ^ 6 + 17 * x ^ 5 - 3 * x ^ 4 + 4 * x ^ 2 - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2) = 858 * u * v ^ 21 + 541684 * u ^ 2 * v ^ 20 + 162881345 * u ^ 3 * v ^ 19 + 31022714294 * u ^ 4 * v ^ 18
      + 4198862402251 * u ^ 5 * v ^ 17 + 429517128312349 * u ^ 6 * v ^ 16 + 34480892730527749 * u ^ 7 * v ^ 15 + 2226669808274531334 * u ^ 8 * v ^ 14
      + 117624575537954194963 * u ^ 9 * v ^ 13 + 5141120934212655171384 * u ^ 10 * v ^ 12 + 187305544353816329283491 * u ^ 11 * v ^ 11 + 5711663187743455170501526 * u ^ 12 * v ^ 10
      + 145937950049832406611693053 * u ^ 13 * v ^ 9 + 3118153636158816451075406989 * u ^ 14 * v ^ 8 + 55405480755780450675992994305 * u ^ 15 * v ^ 7 + 810662998580848847484198996166 * u ^ 16 * v ^ 6
      + 9614415740582451528256511449355 * u ^ 17 * v ^ 5 + 90213117712784527398175608558210 * u ^ 18 * v ^ 4 + 644852652954255495765103986782973 * u ^ 19 * v ^ 3 + 3299195436411772313212964390501751 * u ^ 20 * v ^ 2
      + 10754073411210875816105291333951445 * u ^ 21 * v + 16762784839574139591711712923031236 * u ^ 22 := by
    rw [hu, hv]; ring
  have pos : 0 < 81402749386839761113321 * (9 * ((-x ^ 6 + 3 * x ^ 5 - 4 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x * (x ^ 15 + x ^ 14 - 4 * x ^ 13 + x ^ 12 - 2 * x ^ 11 - 7 * x ^ 10 + 34 * x ^ 9 - 42 * x ^ 8 + 46 * x ^ 7 - 43 * x ^ 6 + 17 * x ^ 5 - 3 * x ^ 4 + 4 * x ^ 2 - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 2) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_10 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 3 * ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x ^ 2 * (-x ^ 12 + 4 * x ^ 11 - 3 * x ^ 10 - 5 * x ^ 9 + 20 * x ^ 8 - 35 * x ^ 7 + 42 * x ^ 6 - 35 * x ^ 5 + 20 * x ^ 4 - 5 * x ^ 3 - 3 * x ^ 2 + 4 * x - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 672749994932560009201 * (3 * ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x ^ 2 * (-x ^ 12 + 4 * x ^ 11 - 3 * x ^ 10 - 5 * x ^ 9 + 20 * x ^ 8 - 35 * x ^ 7 + 42 * x ^ 6 - 35 * x ^ 5 + 20 * x ^ 4 - 5 * x ^ 3 - 3 * x ^ 2 + 4 * x - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1) = 308 * u * v ^ 19 + 176066 * u ^ 2 * v ^ 18 + 47651186 * u ^ 3 * v ^ 17 + 8114581827 * u ^ 4 * v ^ 16
      + 974565512360 * u ^ 5 * v ^ 15 + 87686267397432 * u ^ 6 * v ^ 14 + 6127667297658423 * u ^ 7 * v ^ 13 + 340221234220918193 * u ^ 8 * v ^ 12
      + 15223722405650799898 * u ^ 9 * v ^ 11 + 553550354877919418481 * u ^ 10 * v ^ 10 + 16412600388750705103514 * u ^ 11 * v ^ 9 + 396485417103367009211684 * u ^ 12 * v ^ 8
      + 7763685252867033371378013 * u ^ 13 * v ^ 7 + 121986761517820436842775170 * u ^ 14 * v ^ 6 + 1512987695340134210326821142 * u ^ 15 * v ^ 5 + 14441864812009581982795879515 * u ^ 16 * v ^ 4
      + 101978138010697992761730333156 * u ^ 17 * v ^ 3 + 499105475420352104425686693051 * u ^ 18 * v ^ 2 + 1499942533482739060757848429272 * u ^ 19 * v + 2059615724984373885171342852528 * u ^ 20 := by
    rw [hu, hv]; ring
  have pos : 0 < 672749994932560009201 * (3 * ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x ^ 2 * (-x ^ 12 + 4 * x ^ 11 - 3 * x ^ 10 - 5 * x ^ 9 + 20 * x ^ 8 - 35 * x ^ 7 + 42 * x ^ 6 - 35 * x ^ 5 + 20 * x ^ 4 - 5 * x ^ 3 - 3 * x ^ 2 + 4 * x - 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) * (2 + x) ^ 1) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem least_11 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 4 * x ^ 2 + 3 * x - 1) * (-x ^ 15 + 4 * x ^ 13 - 3 * x ^ 11 + 17 * x ^ 10 - 43 * x ^ 9 + 46 * x ^ 8 - 42 * x ^ 7 + 34 * x ^ 6 - 7 * x ^ 5 - 2 * x ^ 4 + x ^ 3 - 4 * x ^ 2 + x + 1)) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 7400249944258160101211 * (((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 4 * x ^ 2 + 3 * x - 1) * (-x ^ 15 + 4 * x ^ 13 - 3 * x ^ 11 + 17 * x ^ 10 - 43 * x ^ 9 + 46 * x ^ 8 - 42 * x ^ 7 + 34 * x ^ 6 - 7 * x ^ 5 - 2 * x ^ 4 + x ^ 3 - 4 * x ^ 2 + x + 1)) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) = 110 * u * v ^ 20 + 66132 * u ^ 2 * v ^ 19 + 18883931 * u ^ 3 * v ^ 18 + 3405098730 * u ^ 4 * v ^ 17
      + 434743187164 * u ^ 5 * v ^ 16 + 41759834164466 * u ^ 6 * v ^ 15 + 3129690823027824 * u ^ 7 * v ^ 14 + 187263268670714588 * u ^ 8 * v ^ 13
      + 9077346702772479032 * u ^ 9 * v ^ 12 + 359590607969676695744 * u ^ 10 * v ^ 11 + 11689441499760307928766 * u ^ 11 * v ^ 10 + 311871443248299492935311 * u ^ 12 * v ^ 9
      + 6803484634170019824267811 * u ^ 13 * v ^ 8 + 120395331583080341189216749 * u ^ 14 * v ^ 7 + 1705871221147188380556327639 * u ^ 15 * v ^ 6 + 18972279666149167633636183317 * u ^ 16 * v ^ 5
      + 160751196686028495238361033639 * u ^ 17 * v ^ 4 + 990771550188054922908790195279 * u ^ 18 * v ^ 3 + 4114925254076685399682209244729 * u ^ 19 * v ^ 2 + 9975443652715248668814145341269 * u ^ 20 * v
      + 9927347288810767416566551677311 * u ^ 21 := by
    rw [hu, hv]; ring
  have pos : 0 < 7400249944258160101211 * (((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 4 * x ^ 2 + 3 * x - 1) * (-x ^ 15 + 4 * x ^ 13 - 3 * x ^ 11 + 17 * x ^ 10 - 43 * x ^ 9 + 46 * x ^ 8 - 42 * x ^ 7 + 34 * x ^ 6 - 7 * x ^ 5 - 2 * x ^ 4 + x ^ 3 - 4 * x ^ 2 + x + 1)) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem largest_pos {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) = 2 * v ^ 17 + 168 * u * v ^ 16 + 6642 * u ^ 2 * v ^ 15 + 164136 * u ^ 3 * v ^ 14
      + 2839286 * u ^ 4 * v ^ 13 + 36482963 * u ^ 5 * v ^ 12 + 360551731 * u ^ 6 * v ^ 11 + 2799114657 * u ^ 7 * v ^ 10
      + 17281160083 * u ^ 8 * v ^ 9 + 85324400948 * u ^ 9 * v ^ 8 + 336897505684 * u ^ 10 * v ^ 7 + 1057668275599 * u ^ 11 * v ^ 6
      + 2607693364869 * u ^ 12 * v ^ 5 + 4943005517725 * u ^ 13 * v ^ 4 + 6956376306625 * u ^ 14 * v ^ 3 + 6848685673750 * u ^ 15 * v ^ 2
      + 4211417243750 * u ^ 16 * v + 1217840293750 * u ^ 17 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_0 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x ^ 3 * (x ^ 2 - x + 1)) * (x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x ^ 3 * (x ^ 2 - x + 1)) * (x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1))) = 10 * u * v ^ 16 + 766 * u ^ 2 * v ^ 15 + 27505 * u ^ 3 * v ^ 14 + 614524 * u ^ 4 * v ^ 13
      + 9561546 * u ^ 5 * v ^ 12 + 109854551 * u ^ 6 * v ^ 11 + 964048210 * u ^ 7 * v ^ 10 + 6591567725 * u ^ 8 * v ^ 9
      + 35486766464 * u ^ 9 * v ^ 8 + 150926281024 * u ^ 10 * v ^ 7 + 505391914174 * u ^ 11 * v ^ 6 + 1318424323119 * u ^ 12 * v ^ 5
      + 2626658739600 * u ^ 13 * v ^ 4 + 3863308169125 * u ^ 14 * v ^ 3 + 3956021033125 * u ^ 15 * v ^ 2 + 2519749118750 * u ^ 16 * v
      + 752034043750 * u ^ 17 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_1 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < 3 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x ^ 3) * (x ^ 8 * (2))) * (2 + x) ^ 1 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 3 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x ^ 3) * (x ^ 8 * (2))) * (2 + x) ^ 1 = 28 * u * v ^ 16 + 2166 * u ^ 2 * v ^ 15 + 78508 * u ^ 3 * v ^ 14 + 1769788 * u ^ 4 * v ^ 13
      + 27771865 * u ^ 5 * v ^ 12 + 321670249 * u ^ 6 * v ^ 11 + 2844696651 * u ^ 7 * v ^ 10 + 19593220999 * u ^ 8 * v ^ 9
      + 106219945344 * u ^ 9 * v ^ 8 + 454754167052 * u ^ 10 * v ^ 7 + 1532388489297 * u ^ 11 * v ^ 6 + 4021499813357 * u ^ 12 * v ^ 5
      + 8057475928175 * u ^ 13 * v ^ 4 + 11915003919875 * u ^ 14 * v ^ 3 + 12263557021250 * u ^ 15 * v ^ 2 + 7849251731250 * u ^ 16 * v
      + 2353520881250 * u ^ 17 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_2 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < 9 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (x ^ 2 - x + 1)) * (x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1))) * (2 + x) ^ 2 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 9 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (x ^ 2 - x + 1)) * (x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1))) * (2 + x) ^ 2 = 78 * u * v ^ 16 + 5992 * u ^ 2 * v ^ 15 + 215765 * u ^ 3 * v ^ 14 + 4834037 * u ^ 4 * v ^ 13
      + 75417900 * u ^ 5 * v ^ 12 + 868782950 * u ^ 6 * v ^ 11 + 7643798536 * u ^ 7 * v ^ 10 + 52394491026 * u ^ 8 * v ^ 9
      + 282760037744 * u ^ 9 * v ^ 8 + 1205420876032 * u ^ 10 * v ^ 7 + 4045678179026 * u ^ 11 * v ^ 6 + 10577279636346 * u ^ 12 * v ^ 5
      + 21117590195150 * u ^ 13 * v ^ 4 + 31123462756500 * u ^ 14 * v ^ 3 + 31933073004375 * u ^ 15 * v ^ 2 + 20377857178125 * u ^ 16 * v
      + 6092887331250 * u ^ 17 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_3 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (x ^ 4 - 2 * x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 2 * (x ^ 11 - x ^ 10 + 4 * x ^ 8 - 7 * x ^ 7 + 9 * x ^ 6 - 7 * x ^ 5 + 3 * x ^ 4 - 2 * x ^ 2 + x + 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (x ^ 4 - 2 * x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 2 * (x ^ 11 - x ^ 10 + 4 * x ^ 8 - 7 * x ^ 7 + 9 * x ^ 6 - 7 * x ^ 5 + 3 * x ^ 4 - 2 * x ^ 2 + x + 1))) = 12 * u * v ^ 17 + 938 * u ^ 2 * v ^ 16 + 34566 * u ^ 3 * v ^ 15 + 797448 * u ^ 4 * v ^ 14
      + 12897975 * u ^ 5 * v ^ 13 + 155186189 * u ^ 6 * v ^ 12 + 1438091112 * u ^ 7 * v ^ 11 + 10482550789 * u ^ 8 * v ^ 10
      + 60839090895 * u ^ 9 * v ^ 9 + 282712834704 * u ^ 10 * v ^ 8 + 1051702625264 * u ^ 11 * v ^ 7 + 3113782850986 * u ^ 12 * v ^ 6
      + 7246348253460 * u ^ 13 * v ^ 5 + 12975263259235 * u ^ 14 * v ^ 4 + 17261025147201 * u ^ 15 * v ^ 3 + 16073174369640 * u ^ 16 * v ^ 2
      + 9352792792575 * u ^ 17 * v + 2560256818875 * u ^ 18 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_4 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < 3 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 3 * (-x ^ 9 + 2 * x ^ 8 + 2 * x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 7 * x ^ 4 + 2 * x ^ 3 + x ^ 2 - x + 1))) * (2 + x) ^ 1 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 3 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 3 * (-x ^ 9 + 2 * x ^ 8 + 2 * x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 7 * x ^ 4 + 2 * x ^ 3 + x ^ 2 - x + 1))) * (2 + x) ^ 1 = 34 * u * v ^ 16 + 2582 * u ^ 2 * v ^ 15 + 92054 * u ^ 3 * v ^ 14 + 2044946 * u ^ 4 * v ^ 13
      + 31677045 * u ^ 5 * v ^ 12 + 362763184 * u ^ 6 * v ^ 11 + 3176596032 * u ^ 7 * v ^ 10 + 21693783695 * u ^ 8 * v ^ 9
      + 116755986000 * u ^ 9 * v ^ 8 + 496805112702 * u ^ 10 * v ^ 7 + 1665566492223 * u ^ 11 * v ^ 6 + 4352807629364 * u ^ 12 * v ^ 5
      + 8692265924852 * u ^ 13 * v ^ 4 + 12820563388540 * u ^ 14 * v ^ 3 + 13170409189675 * u ^ 15 * v ^ 2 + 8418581522875 * u ^ 16 * v
      + 2522225123125 * u ^ 17 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_5 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < 9 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) * (2 + x) ^ 2 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 9 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) * (2 + x) ^ 2 = 96 * u * v ^ 17 + 7756 * u ^ 2 * v ^ 16 + 295088 * u ^ 3 * v ^ 15 + 7020910 * u ^ 4 * v ^ 14
      + 116984368 * u ^ 5 * v ^ 13 + 1448481198 * u ^ 6 * v ^ 12 + 13799226222 * u ^ 7 * v ^ 11 + 103304735872 * u ^ 8 * v ^ 10
      + 615208683325 * u ^ 9 * v ^ 9 + 2930904853081 * u ^ 10 * v ^ 8 + 11169319475901 * u ^ 11 * v ^ 7 + 33852769192877 * u ^ 12 * v ^ 6
      + 80598550736648 * u ^ 13 * v ^ 5 + 147568502266692 * u ^ 14 * v ^ 4 + 200641068298715 * u ^ 15 * v ^ 3 + 190887570755675 * u ^ 16 * v ^ 2
      + 113456549449125 * u ^ 17 * v + 31718900691875 * u ^ 18 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_6 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1))) = 8 * u * v ^ 17 + 652 * u ^ 2 * v ^ 16 + 24964 * u ^ 3 * v ^ 15 + 596392 * u ^ 4 * v ^ 14
      + 9956774 * u ^ 5 * v ^ 13 + 123276097 * u ^ 6 * v ^ 12 + 1172080131 * u ^ 7 * v ^ 11 + 8740809901 * u ^ 8 * v ^ 10
      + 51760488919 * u ^ 9 * v ^ 9 + 244767173838 * u ^ 10 * v ^ 8 + 924255935222 * u ^ 11 * v ^ 7 + 2770840445659 * u ^ 12 * v ^ 6
      + 6513650285471 * u ^ 13 * v ^ 5 + 11753842976525 * u ^ 14 * v ^ 4 + 15720811744625 * u ^ 15 * v ^ 3 + 14683887201250 * u ^ 16 * v ^ 2
      + 8550413218750 * u ^ 17 * v + 2336616393750 * u ^ 18 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_7 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < 3 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x ^ 2 * (x ^ 3 - x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 + x ^ 7 + 2 * x ^ 6 - 7 * x ^ 5 + 6 * x ^ 4 - 3 * x ^ 3 + 2 * x ^ 2 + 2 * x - 1))) * (2 + x) ^ 1 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 3 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x ^ 2 * (x ^ 3 - x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 + x ^ 7 + 2 * x ^ 6 - 7 * x ^ 5 + 6 * x ^ 4 - 3 * x ^ 3 + 2 * x ^ 2 + 2 * x - 1))) * (2 + x) ^ 1 = 22 * u * v ^ 18 + 1860 * u ^ 2 * v ^ 17 + 74144 * u ^ 3 * v ^ 16 + 1851518 * u ^ 4 * v ^ 15
      + 32456503 * u ^ 5 * v ^ 14 + 424100722 * u ^ 6 * v ^ 13 + 4280664384 * u ^ 7 * v ^ 12 + 34123646465 * u ^ 8 * v ^ 11
      + 217768864512 * u ^ 9 * v ^ 10 + 1120799301270 * u ^ 10 * v ^ 9 + 4662683706731 * u ^ 11 * v ^ 8 + 15639997393556 * u ^ 12 * v ^ 7
      + 41979077932170 * u ^ 13 * v ^ 6 + 88925059152697 * u ^ 14 * v ^ 5 + 145368101251800 * u ^ 15 * v ^ 4 + 176913638439875 * u ^ 16 * v ^ 3
      + 150900033061875 * u ^ 17 * v ^ 2 + 80475003803125 * u ^ 18 * v + 20187185771875 * u ^ 19 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_8 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < 9 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (x ^ 4 - x ^ 3 + 2 * x ^ 2 - 2 * x + 1)) * (x ^ 3 * (x ^ 11 + x ^ 10 - 2 * x ^ 9 + 3 * x ^ 7 - 7 * x ^ 6 + 9 * x ^ 5 - 7 * x ^ 4 + 4 * x ^ 3 - x + 1))) * (2 + x) ^ 2 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 9 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((x * (x ^ 4 - x ^ 3 + 2 * x ^ 2 - 2 * x + 1)) * (x ^ 3 * (x ^ 11 + x ^ 10 - 2 * x ^ 9 + 3 * x ^ 7 - 7 * x ^ 6 + 9 * x ^ 5 - 7 * x ^ 4 + 4 * x ^ 3 - x + 1))) * (2 + x) ^ 2 = 60 * u * v ^ 20 + 5374 * u ^ 2 * v ^ 19 + 228142 * u ^ 3 * v ^ 18 + 6101850 * u ^ 4 * v ^ 17
      + 115267631 * u ^ 5 * v ^ 16 + 1634061185 * u ^ 6 * v ^ 15 + 18027640644 * u ^ 7 * v ^ 14 + 158393395522 * u ^ 8 * v ^ 13
      + 1124738441429 * u ^ 9 * v ^ 12 + 6512013849635 * u ^ 10 * v ^ 11 + 30871096402963 * u ^ 11 * v ^ 10 + 119843294355416 * u ^ 12 * v ^ 9
      + 379482765790589 * u ^ 13 * v ^ 8 + 971870046575981 * u ^ 14 * v ^ 7 + 1984777903518698 * u ^ 15 * v ^ 6 + 3161551769849471 * u ^ 16 * v ^ 5
      + 3794829530298154 * u ^ 17 * v ^ 4 + 3244266918143455 * u ^ 18 * v ^ 3 + 1783905647304975 * u ^ 19 * v ^ 2 + 501899021311375 * u ^ 20 * v
      + 27031068036875 * u ^ 21 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_9 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((-x ^ 6 + 3 * x ^ 5 - 4 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x * (x ^ 15 + x ^ 14 - 4 * x ^ 13 + x ^ 12 - 2 * x ^ 11 - 7 * x ^ 10 + 34 * x ^ 9 - 42 * x ^ 8 + 46 * x ^ 7 - 43 * x ^ 6 + 17 * x ^ 5 - 3 * x ^ 4 + 4 * x ^ 2 - 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((-x ^ 6 + 3 * x ^ 5 - 4 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x * (x ^ 15 + x ^ 14 - 4 * x ^ 13 + x ^ 12 - 2 * x ^ 11 - 7 * x ^ 10 + 34 * x ^ 9 - 42 * x ^ 8 + 46 * x ^ 7 - 43 * x ^ 6 + 17 * x ^ 5 - 3 * x ^ 4 + 4 * x ^ 2 - 1))) = 10 * u * v ^ 21 + 958 * u ^ 2 * v ^ 20 + 43701 * u ^ 3 * v ^ 19 + 1262515 * u ^ 4 * v ^ 18
      + 25914914 * u ^ 5 * v ^ 17 + 401894434 * u ^ 6 * v ^ 16 + 4888046214 * u ^ 7 * v ^ 15 + 47768024852 * u ^ 8 * v ^ 14
      + 381167329692 * u ^ 9 * v ^ 13 + 2509924132936 * u ^ 10 * v ^ 12 + 13726408408266 * u ^ 11 * v ^ 11 + 62532475545939 * u ^ 12 * v ^ 10
      + 237282129984206 * u ^ 13 * v ^ 9 + 747568670904456 * u ^ 14 * v ^ 8 + 1942659712142804 * u ^ 15 * v ^ 7 + 4119372035981868 * u ^ 16 * v ^ 6
      + 7012571902794524 * u ^ 17 * v ^ 5 + 9352799302591666 * u ^ 18 * v ^ 4 + 9413218604006864 * u ^ 19 * v ^ 3 + 6722263908148666 * u ^ 20 * v ^ 2
      + 3035695853739236 * u ^ 21 * v + 651694895761905 * u ^ 22 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_10 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < 3 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x ^ 2 * (-x ^ 12 + 4 * x ^ 11 - 3 * x ^ 10 - 5 * x ^ 9 + 20 * x ^ 8 - 35 * x ^ 7 + 42 * x ^ 6 - 35 * x ^ 5 + 20 * x ^ 4 - 5 * x ^ 3 - 3 * x ^ 2 + 4 * x - 1))) * (2 + x) ^ 1 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 3 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x ^ 2 * (-x ^ 12 + 4 * x ^ 11 - 3 * x ^ 10 - 5 * x ^ 9 + 20 * x ^ 8 - 35 * x ^ 7 + 42 * x ^ 6 - 35 * x ^ 5 + 20 * x ^ 4 - 5 * x ^ 3 - 3 * x ^ 2 + 4 * x - 1))) * (2 + x) ^ 1 = 28 * u * v ^ 20 + 2590 * u ^ 2 * v ^ 19 + 113780 * u ^ 3 * v ^ 18 + 3156481 * u ^ 4 * v ^ 17
      + 62020201 * u ^ 5 * v ^ 16 + 917466105 * u ^ 6 * v ^ 15 + 10602609466 * u ^ 7 * v ^ 14 + 98019106600 * u ^ 8 * v ^ 13
      + 736251548894 * u ^ 9 * v ^ 12 + 4537636167217 * u ^ 10 * v ^ 11 + 23072665966960 * u ^ 11 * v ^ 10 + 96961441941309 * u ^ 12 * v ^ 9
      + 336186658002300 * u ^ 13 * v ^ 8 + 956490993408711 * u ^ 14 * v ^ 7 + 2211289614031451 * u ^ 15 * v ^ 6 + 4090237642745270 * u ^ 16 * v ^ 5
      + 5911487979664041 * u ^ 17 * v ^ 4 + 6433814006818918 * u ^ 18 * v ^ 3 + 4960748325446372 * u ^ 19 * v ^ 2 + 2416182177568495 * u ^ 20 * v
      + 559098810631675 * u ^ 21 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem largest_11 {x : R} (h1 : 1 < x) (h2 : 4 * x ≤ 5) :
    0 < 9 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 4 * x ^ 2 + 3 * x - 1) * (-x ^ 15 + 4 * x ^ 13 - 3 * x ^ 11 + 17 * x ^ 10 - 43 * x ^ 9 + 46 * x ^ 8 - 42 * x ^ 7 + 34 * x ^ 6 - 7 * x ^ 5 - 2 * x ^ 4 + x ^ 3 - 4 * x ^ 2 + x + 1)) * (2 + x) ^ 2 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 5 - 4 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 9 * ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1))) - ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 4 * x ^ 2 + 3 * x - 1) * (-x ^ 15 + 4 * x ^ 13 - 3 * x ^ 11 + 17 * x ^ 10 - 43 * x ^ 9 + 46 * x ^ 8 - 42 * x ^ 7 + 34 * x ^ 6 - 7 * x ^ 5 - 2 * x ^ 4 + x ^ 3 - 4 * x ^ 2 + x + 1)) * (2 + x) ^ 2 = 78 * u * v ^ 22 + 7792 * u ^ 2 * v ^ 21 + 371513 * u ^ 3 * v ^ 20 + 11246772 * u ^ 4 * v ^ 19
      + 242597576 * u ^ 5 * v ^ 18 + 3966331403 * u ^ 6 * v ^ 17 + 51043615474 * u ^ 7 * v ^ 16 + 530025049055 * u ^ 8 * v ^ 15
      + 4515812720680 * u ^ 9 * v ^ 14 + 31929696766292 * u ^ 10 * v ^ 13 + 188746436209338 * u ^ 11 * v ^ 12 + 936718482905352 * u ^ 12 * v ^ 11
      + 3908394414093544 * u ^ 13 * v ^ 10 + 13693177757844223 * u ^ 14 * v ^ 9 + 40121222455226360 * u ^ 15 * v ^ 8 + 97604134616829563 * u ^ 16 * v ^ 7
      + 194945475223274028 * u ^ 17 * v ^ 6 + 314400163312379030 * u ^ 18 * v ^ 5 + 399459815358239972 * u ^ 19 * v ^ 4 + 385051296128348985 * u ^ 20 * v ^ 3
      + 264734591033069320 * u ^ 21 * v ^ 2 + 115689381743436663 * u ^ 22 * v + 24155561172262811 * u ^ 23 := by
    rw [hu, hv]; ring
  rw [key]; positivity

private theorem leastFour_pos {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 25937424601 * (((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) = 2 * v ^ 10 + 654 * u * v ^ 9 + 95740 * u ^ 2 * v ^ 8 + 8256205 * u ^ 3 * v ^ 7
      + 464005836 * u ^ 4 * v ^ 6 + 17735605776 * u ^ 5 * v ^ 5 + 466143781824 * u ^ 6 * v ^ 4 + 8299948435200 * u ^ 7 * v ^ 3
      + 95516301911040 * u ^ 8 * v ^ 2 + 638604810694656 * u ^ 9 * v + 1870474232807424 * u ^ 10 := by
    rw [hu, hv]; ring
  have pos : 0 < 25937424601 * (((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem leastFour_0 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 81 * ((x ^ 5) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 4 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 379749833583241 * (81 * ((x ^ 5) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 4) = 4752 * u * v ^ 13 + 2014848 * u ^ 2 * v ^ 12 + 393174672 * u ^ 3 * v ^ 11 + 46739280808 * u ^ 4 * v ^ 10
      + 3775009494696 * u ^ 5 * v ^ 9 + 218656798963328 * u ^ 6 * v ^ 8 + 9339304868733488 * u ^ 7 * v ^ 7 + 297630754504015680 * u ^ 8 * v ^ 6
      + 7071170323379298048 * u ^ 9 * v ^ 5 + 123566811515210105856 * u ^ 10 * v ^ 4 + 1541641421425672359936 * u ^ 11 * v ^ 3 + 12980396368370064015360 * u ^ 12 * v ^ 2
      + 65947664966402693726208 * u ^ 13 * v + 152159487528356952145920 * u ^ 14 := by
    rw [hu, hv]; ring
  have pos : 0 < 379749833583241 * (81 * ((x ^ 5) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 4) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem leastFour_1 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 27 * ((x ^ 3 * (x ^ 2 - x + 1)) * (x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 3 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 4177248169415651 * (27 * ((x ^ 3 * (x ^ 2 - x + 1)) * (x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 3) = 1782 * u * v ^ 14 + 824076 * u ^ 2 * v ^ 13 + 176940434 * u ^ 3 * v ^ 12 + 23381991556 * u ^ 4 * v ^ 11
      + 2124678066786 * u ^ 5 * v ^ 10 + 140451697352076 * u ^ 6 * v ^ 9 + 6966129722108667 * u ^ 7 * v ^ 8 + 263375401298380888 * u ^ 8 * v ^ 7
      + 7628638969872470880 * u ^ 9 * v ^ 6 + 168480808689466044288 * u ^ 10 * v ^ 5 + 2793251332255859887104 * u ^ 11 * v ^ 4 + 33715653278718419306496 * u ^ 12 * v ^ 3
      + 280134245544043368259584 * u ^ 13 * v ^ 2 + 1434397912355863449206784 * u ^ 14 * v + 3415613702238795599511552 * u ^ 15 := by
    rw [hu, hv]; ring
  have pos : 0 < 4177248169415651 * (27 * ((x ^ 3 * (x ^ 2 - x + 1)) * (x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 3) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem leastFour_2 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 9 * ((x ^ 3) * (x ^ 8 * (2))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 2 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 3138428376721 * (9 * ((x ^ 3) * (x ^ 8 * (2))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 2) = 660 * u * v ^ 11 + 247324 * u ^ 2 * v ^ 10 + 42099651 * u ^ 3 * v ^ 9 + 4296779696 * u ^ 4 * v ^ 8
      + 292149340076 * u ^ 5 * v ^ 7 + 13894386116688 * u ^ 6 * v ^ 6 + 471633914727360 * u ^ 7 * v ^ 5 + 11425755273267456 * u ^ 8 * v ^ 4
      + 193591494021252096 * u ^ 9 * v ^ 3 + 2184735379328004096 * u ^ 10 * v ^ 2 + 14778889063446233088 * u ^ 11 * v + 45395739303176503296 * u ^ 12 := by
    rw [hu, hv]; ring
  have pos : 0 < 3138428376721 * (9 * ((x ^ 3) * (x ^ 8 * (2))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 2) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem leastFour_3 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 9 * ((x * (x ^ 5 - x ^ 4 + x ^ 2 - x + 1)) * (x ^ 3 * (x ^ 10 - x ^ 9 + 2 * x ^ 8 - x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 4 * x ^ 4 + 3 * x ^ 2 - 2 * x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 2 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 61159090448414546291 * (9 * ((x * (x ^ 5 - x ^ 4 + x ^ 2 - x + 1)) * (x ^ 3 * (x ^ 10 - x ^ 9 + 2 * x ^ 8 - x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 4 * x ^ 4 + 3 * x ^ 2 - 2 * x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 2) = 660 * u * v ^ 18 + 391138 * u ^ 2 * v ^ 17 + 109299652 * u ^ 3 * v ^ 16 + 19147174013 * u ^ 4 * v ^ 15
      + 2357642061291 * u ^ 5 * v ^ 14 + 216795822616021 * u ^ 6 * v ^ 13 + 15435954535113244 * u ^ 7 * v ^ 12 + 870504480724695234 * u ^ 8 * v ^ 11
      + 39433673929112126444 * u ^ 9 * v ^ 10 + 1446172894945984265984 * u ^ 10 * v ^ 9 + 43053657402373651358875 * u ^ 11 * v ^ 8 + 1038348054197643990070787 * u ^ 12 * v ^ 7
      + 20142148207158463343429781 * u ^ 13 * v ^ 6 + 310082398592466349282228884 * u ^ 14 * v ^ 5 + 3705874817950304595478063269 * u ^ 15 * v ^ 4 + 33182825860562154404687147088 * u ^ 16 * v ^ 3
      + 209656070514078683871137886432 * u ^ 17 * v ^ 2 + 834179432326784615749788557568 * u ^ 18 * v + 1573106746209467142842103538944 * u ^ 19 := by
    rw [hu, hv]; ring
  have pos : 0 < 61159090448414546291 * (9 * ((x * (x ^ 5 - x ^ 4 + x ^ 2 - x + 1)) * (x ^ 3 * (x ^ 10 - x ^ 9 + 2 * x ^ 8 - x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 4 * x ^ 4 + 3 * x ^ 2 - 2 * x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 2) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem leastFour_4 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 3 * ((x * (x ^ 2 - x + 1)) * (x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 1 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 379749833583241 * (3 * ((x * (x ^ 2 - x + 1)) * (x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 1) = 242 * u * v ^ 13 + 104544 * u ^ 2 * v ^ 12 + 20846122 * u ^ 3 * v ^ 11 + 2540670033 * u ^ 4 * v ^ 10
      + 211184547156 * u ^ 5 * v ^ 9 + 12643872024883 * u ^ 6 * v ^ 8 + 561033564036253 * u ^ 7 * v ^ 7 + 18682720852340556 * u ^ 8 * v ^ 6
      + 466975741444785936 * u ^ 9 * v ^ 5 + 8654069287290626496 * u ^ 10 * v ^ 4 + 115598419633756198656 * u ^ 11 * v ^ 3 + 1054133110966716785664 * u ^ 12 * v ^ 2
      + 5882687781972035088384 * u ^ 13 * v + 15175951727443392872448 * u ^ 14 := by
    rw [hu, hv]; ring
  have pos : 0 < 379749833583241 * (3 * ((x * (x ^ 2 - x + 1)) * (x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 1) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem leastFour_5 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < 9 * ((x ^ 5 - x ^ 4 + x ^ 3 - x + 1) * (x ^ 3 * (x ^ 10 - 2 * x ^ 9 + 3 * x ^ 8 - 4 * x ^ 6 + 6 * x ^ 5 - 3 * x ^ 4 - x ^ 3 + 2 * x ^ 2 - x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 2 := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 5559917313492231481 * (9 * ((x ^ 5 - x ^ 4 + x ^ 3 - x + 1) * (x ^ 3 * (x ^ 10 - 2 * x ^ 9 + 3 * x ^ 8 - 4 * x ^ 6 + 6 * x ^ 5 - 3 * x ^ 4 - x ^ 3 + 2 * x ^ 2 - x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 2) = 660 * u * v ^ 17 + 374638 * u ^ 2 * v ^ 16 + 99718080 * u ^ 3 * v ^ 15 + 16545440714 * u ^ 4 * v ^ 14
      + 1918145418871 * u ^ 5 * v ^ 13 + 164996699441178 * u ^ 6 * v ^ 12 + 10910722628148541 * u ^ 7 * v ^ 11 + 566805076176543941 * u ^ 8 * v ^ 10
      + 23428751957137128129 * u ^ 9 * v ^ 9 + 775237446007522792448 * u ^ 10 * v ^ 8 + 20541500609544437218355 * u ^ 11 * v ^ 7 + 433503396661660190014842 * u ^ 12 * v ^ 6
      + 7199077225974623531883792 * u ^ 13 * v ^ 5 + 92124825499653772388260797 * u ^ 14 * v ^ 4 + 877463955409661450145568341 * u ^ 15 * v ^ 3 + 5862814269346127142883261692 * u ^ 16 * v ^ 2
      + 24539124506650654541016760560 * u ^ 17 * v + 48451914293350382030596336704 * u ^ 18 := by
    rw [hu, hv]; ring
  have pos : 0 < 5559917313492231481 * (9 * ((x ^ 5 - x ^ 4 + x ^ 3 - x + 1) * (x ^ 3 * (x ^ 10 - 2 * x ^ 9 + 3 * x ^ 8 - 4 * x ^ 6 + 6 * x ^ 5 - 3 * x ^ 4 - x ^ 3 + 2 * x ^ 2 - x + 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) * (2 + x) ^ 2) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

private theorem leastFour_6 {x : R} (h1 : 1 < x) (h2 : 25 * x ≤ 36) :
    0 < ((x) * (x ^ 7 * (x ^ 3 + x ^ 2 + x - 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1))) := by
  obtain ⟨u, hu⟩ : ∃ u, u = x - 1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = 36 - 25 * x := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; exact sub_pos.mpr h1
  have v0 : 0 ≤ v := by rw [hv]; exact sub_nonneg.mpr h2
  have key : 285311670611 * (((x) * (x ^ 7 * (x ^ 3 + x ^ 2 + x - 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) = 88 * u * v ^ 10 + 30228 * u ^ 2 * v ^ 9 + 4669698 * u ^ 3 * v ^ 8 + 427228175 * u ^ 4 * v ^ 7
      + 25634871108 * u ^ 5 * v ^ 6 + 1054075652784 * u ^ 6 * v ^ 5 + 30079560506688 * u ^ 7 * v ^ 4 + 588208532237568 * u ^ 8 * v ^ 3
      + 7543498601548800 * u ^ 9 * v ^ 2 + 57289935422066688 * u ^ 10 * v + 195658939637415936 * u ^ 11 := by
    rw [hu, hv]; ring
  have pos : 0 < 285311670611 * (((x) * (x ^ 7 * (x ^ 3 + x ^ 2 + x - 1))) - ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) := by rw [key]; positivity
  exact pos_of_mul_pos_right pos (by norm_num)

/-- **Two crossings, least value.** For `1 < q` and `q ^ 2 ≤ 36 / 25` the deuteron kind has a value below every value of two neutrons. -/
theorem least_two {x y : R} (hy : 1 < y) (hxy : y ^ 3 = x) (hx : 25 * x ≤ 36) (j : Two) :
    Two.deuteron x y .k5 < Two.neutrons x y j := by
  have h1 : 1 < x := hxy ▸ one_lt_pow₀ hy three_ne_zero
  have y0 : 0 < y := one_pos.trans hy
  have yb := three_mul_le hy hxy
  have P := least_pos h1 hx
  cases j
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((x ^ 3 * (x ^ 2 - x + 1)) * (x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1)))) 2 0 y0 yb P
      (by have := least_0 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((x ^ 3) * (x ^ 8 * (2)))) 1 1 y0 yb P
      (by have := least_1 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((x * (x ^ 2 - x + 1)) * (x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1)))) 0 2 y0 yb P
      (by have := least_2 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((x * (x ^ 4 - 2 * x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 2 * (x ^ 11 - x ^ 10 + 4 * x ^ 8 - 7 * x ^ 7 + 9 * x ^ 6 - 7 * x ^ 5 + 3 * x ^ 4 - 2 * x ^ 2 + x + 1)))) 2 0 y0 yb P
      (by have := least_3 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((x * (-x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 3 * (-x ^ 9 + 2 * x ^ 8 + 2 * x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 7 * x ^ 4 + 2 * x ^ 3 + x ^ 2 - x + 1)))) 1 1 y0 yb P
      (by have := least_4 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) 0 2 y0 yb P
      (by have := least_5 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) 2 0 y0 yb P
      (by have := least_6 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((x ^ 2 * (x ^ 3 - x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 + x ^ 7 + 2 * x ^ 6 - 7 * x ^ 5 + 6 * x ^ 4 - 3 * x ^ 3 + 2 * x ^ 2 + 2 * x - 1)))) 1 1 y0 yb P
      (by have := least_7 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((x * (x ^ 4 - x ^ 3 + 2 * x ^ 2 - 2 * x + 1)) * (x ^ 3 * (x ^ 11 + x ^ 10 - 2 * x ^ 9 + 3 * x ^ 7 - 7 * x ^ 6 + 9 * x ^ 5 - 7 * x ^ 4 + 4 * x ^ 3 - x + 1)))) 0 2 y0 yb P
      (by have := least_8 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((-x ^ 6 + 3 * x ^ 5 - 4 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x * (x ^ 15 + x ^ 14 - 4 * x ^ 13 + x ^ 12 - 2 * x ^ 11 - 7 * x ^ 10 + 34 * x ^ 9 - 42 * x ^ 8 + 46 * x ^ 7 - 43 * x ^ 6 + 17 * x ^ 5 - 3 * x ^ 4 + 4 * x ^ 2 - 1)))) 2 0 y0 yb P
      (by have := least_9 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x ^ 2 * (-x ^ 12 + 4 * x ^ 11 - 3 * x ^ 10 - 5 * x ^ 9 + 20 * x ^ 8 - 35 * x ^ 7 + 42 * x ^ 6 - 35 * x ^ 5 + 20 * x ^ 4 - 5 * x ^ 3 - 3 * x ^ 2 + 4 * x - 1)))) 1 1 y0 yb P
      (by have := least_10 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) (N := ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 4 * x ^ 2 + 3 * x - 1) * (-x ^ 15 + 4 * x ^ 13 - 3 * x ^ 11 + 17 * x ^ 10 - 43 * x ^ 9 + 46 * x ^ 8 - 42 * x ^ 7 + 34 * x ^ 6 - 7 * x ^ 5 - 2 * x ^ 4 + x ^ 3 - 4 * x ^ 2 + x + 1))) 0 2 y0 yb P
      (by have := least_11 h1 hx; norm_num at this ⊢; exact this)

/-- **Two crossings, largest value.** For `1 < q` and `q ^ 2 ≤ 5 / 4` the deuteron kind also has a value above every value of two neutrons. -/
theorem largest_two {x y : R} (hy : 1 < y) (hxy : y ^ 3 = x) (hx : 4 * x ≤ 5) (j : Two) :
    Two.neutrons x y j < Two.deuteron x y .k6 := by
  have h1 : 1 < x := hxy ▸ one_lt_pow₀ hy three_ne_zero
  have y0 : 0 < y := one_pos.trans hy
  have yb := three_mul_le hy hxy
  have P := largest_pos h1 hx
  cases j
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((x ^ 3 * (x ^ 2 - x + 1)) * (x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1)))) 0 0 y0 yb P
      (by have := largest_0 h1 hx; norm_num at this ⊢; exact this)
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((x ^ 3) * (x ^ 8 * (2)))) 1 0 y0 yb P
      (by have := largest_1 h1 hx; norm_num at this ⊢; exact this)
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((x * (x ^ 2 - x + 1)) * (x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1)))) 2 0 y0 yb P
      (by have := largest_2 h1 hx; norm_num at this ⊢; exact this)
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((x * (x ^ 4 - 2 * x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 2 * (x ^ 11 - x ^ 10 + 4 * x ^ 8 - 7 * x ^ 7 + 9 * x ^ 6 - 7 * x ^ 5 + 3 * x ^ 4 - 2 * x ^ 2 + x + 1)))) 0 0 y0 yb P
      (by have := largest_3 h1 hx; norm_num at this ⊢; exact this)
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((x * (-x ^ 3 + 2 * x ^ 2 - x + 1)) * (x ^ 3 * (-x ^ 9 + 2 * x ^ 8 + 2 * x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 7 * x ^ 4 + 2 * x ^ 3 + x ^ 2 - x + 1)))) 1 0 y0 yb P
      (by have := largest_4 h1 hx; norm_num at this ⊢; exact this)
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((x * (-x ^ 3 + 2 * x ^ 2 - 2 * x + 2)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) 2 0 y0 yb P
      (by have := largest_5 h1 hx; norm_num at this ⊢; exact this)
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 - x ^ 7 + 5 * x ^ 6 - 10 * x ^ 5 + 10 * x ^ 4 - 5 * x ^ 3 + x ^ 2 + 3 * x - 1)))) 0 0 y0 yb P
      (by have := largest_6 h1 hx; norm_num at this ⊢; exact this)
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((x ^ 2 * (x ^ 3 - x ^ 2 + 2 * x - 1)) * (x ^ 4 * (x ^ 9 - x ^ 8 + x ^ 7 + 2 * x ^ 6 - 7 * x ^ 5 + 6 * x ^ 4 - 3 * x ^ 3 + 2 * x ^ 2 + 2 * x - 1)))) 1 0 y0 yb P
      (by have := largest_7 h1 hx; norm_num at this ⊢; exact this)
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((x * (x ^ 4 - x ^ 3 + 2 * x ^ 2 - 2 * x + 1)) * (x ^ 3 * (x ^ 11 + x ^ 10 - 2 * x ^ 9 + 3 * x ^ 7 - 7 * x ^ 6 + 9 * x ^ 5 - 7 * x ^ 4 + 4 * x ^ 3 - x + 1)))) 2 0 y0 yb P
      (by have := largest_8 h1 hx; norm_num at this ⊢; exact this)
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((-x ^ 6 + 3 * x ^ 5 - 4 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x * (x ^ 15 + x ^ 14 - 4 * x ^ 13 + x ^ 12 - 2 * x ^ 11 - 7 * x ^ 10 + 34 * x ^ 9 - 42 * x ^ 8 + 46 * x ^ 7 - 43 * x ^ 6 + 17 * x ^ 5 - 3 * x ^ 4 + 4 * x ^ 2 - 1)))) 0 0 y0 yb P
      (by have := largest_9 h1 hx; norm_num at this ⊢; exact this)
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 3 * x ^ 2 + 2 * x - 1) * (x ^ 2 * (-x ^ 12 + 4 * x ^ 11 - 3 * x ^ 10 - 5 * x ^ 9 + 20 * x ^ 8 - 35 * x ^ 7 + 42 * x ^ 6 - 35 * x ^ 5 + 20 * x ^ 4 - 5 * x ^ 3 - 3 * x ^ 2 + 4 * x - 1)))) 1 0 y0 yb P
      (by have := largest_10 h1 hx; norm_num at this ⊢; exact this)
  · exact gt_step (D := ((x ^ 2 * (2 * x ^ 3 - 2 * x ^ 2 + 2 * x - 1)) * (x ^ 3 * (-x ^ 9 + 3 * x ^ 8 + x ^ 7 - 5 * x ^ 6 + 10 * x ^ 5 - 10 * x ^ 4 + 5 * x ^ 3 - x ^ 2 - x + 1)))) (N := ((-x ^ 6 + 2 * x ^ 5 - 3 * x ^ 4 + 5 * x ^ 3 - 4 * x ^ 2 + 3 * x - 1) * (-x ^ 15 + 4 * x ^ 13 - 3 * x ^ 11 + 17 * x ^ 10 - 43 * x ^ 9 + 46 * x ^ 8 - 42 * x ^ 7 + 34 * x ^ 6 - 7 * x ^ 5 - 2 * x ^ 4 + x ^ 3 - 4 * x ^ 2 + x + 1))) 2 0 y0 yb P
      (by have := largest_11 h1 hx; norm_num at this ⊢; exact this)

/-- **Four crossings, least value.** The same for the sixteen words `σ₃ σ₂ σ₄ σ₃` with any signs; the least is at four inverse crossings. -/
theorem least_four {x y : R} (hy : 1 < y) (hxy : y ^ 3 = x) (hx : 25 * x ≤ 36) (j : Four) :
    Four.deuteron x y .f6 < Four.neutrons x y j := by
  have h1 : 1 < x := hxy ▸ one_lt_pow₀ hy three_ne_zero
  have y0 : 0 < y := one_pos.trans hy
  have yb := three_mul_le hy hxy
  have P := leastFour_pos h1 hx
  cases j
  · exact lt_step (D := ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) (N := ((x ^ 5) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) 4 0 y0 yb P
      (by have := leastFour_0 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) (N := ((x ^ 3 * (x ^ 2 - x + 1)) * (x ^ 5 * (x ^ 5 - 2 * x ^ 4 + 3 * x ^ 3 - x ^ 2 + 1)))) 3 1 y0 yb P
      (by have := leastFour_1 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) (N := ((x ^ 3) * (x ^ 8 * (2)))) 2 2 y0 yb P
      (by have := leastFour_2 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) (N := ((x * (x ^ 5 - x ^ 4 + x ^ 2 - x + 1)) * (x ^ 3 * (x ^ 10 - x ^ 9 + 2 * x ^ 8 - x ^ 7 - 3 * x ^ 6 + 6 * x ^ 5 - 4 * x ^ 4 + 3 * x ^ 2 - 2 * x + 1)))) 2 2 y0 yb P
      (by have := leastFour_3 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) (N := ((x * (x ^ 2 - x + 1)) * (x ^ 6 * (x ^ 5 - x ^ 3 + 3 * x ^ 2 - 2 * x + 1)))) 1 3 y0 yb P
      (by have := leastFour_4 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) (N := ((x ^ 5 - x ^ 4 + x ^ 3 - x + 1) * (x ^ 3 * (x ^ 10 - 2 * x ^ 9 + 3 * x ^ 8 - 4 * x ^ 6 + 6 * x ^ 5 - 3 * x ^ 4 - x ^ 3 + 2 * x ^ 2 - x + 1)))) 2 2 y0 yb P
      (by have := leastFour_5 h1 hx; norm_num at this ⊢; exact this)
  · exact lt_step (D := ((x) * (x ^ 6 * (-x ^ 3 + x ^ 2 + x + 1)))) (N := ((x) * (x ^ 7 * (x ^ 3 + x ^ 2 + x - 1)))) 0 4 y0 yb P
      (by have := leastFour_6 h1 hx; norm_num at this ⊢; exact this)

end Order

end QOU.Nuclear.ColourSeparatesPairs
