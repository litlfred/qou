import QOU.Electromagnetism.StepsBetweenLetters
import Mathlib.Tactic

/-!
# The first common tick of two strands bound to a line

Two strands of coprime degrees `d` and `e` are bound to a line with the charges `e` and `-d`. Let
`u` be the factor by which the unit charge of the line crosses itself. A turn round a line of charge
`m` gives the charge `n` the factor `u ^ (2 n m)`. Being bound gives `u ^ (d e (d + e)) = q`
(`StrengthOfTheLine`); this is not repeated here.

* `whole_for_letters_iff`: both strands get a whole power of `q` exactly when `2 m` is a multiple
  of `d e (d + e)`. So the first such charge is `P = d e (d + e) / 2`.
* `whole_for_steps_iff`: the *ratio* of the two factors is a whole power already when `2 m` is a
  multiple of `d e`.
* `whole_clock_iff`, `clock_ladder`: the clock has its first common tick at `d + e`, and for
  neighbouring degrees the letters are one ladder there.
* `next_place_iff`, `outcomes_same`, `outcomes_next`: the singlet of charge `d e` as one letter
  more, and the different outcomes of pairs.
* `letter_add_iff`, `ladder_sum`: at `P` the letters of both strands are the letters of one ladder of
  `d + e`.
-/

namespace QOU.Electromagnetism.CommonTick

open QOU.Electromagnetism.StepsBetweenLetters

/-- **Whole powers for the letters.** -/
theorem whole_for_letters_iff {d e : ℤ} (h : IsCoprime d e) (m : ℤ) :
    (d * e * (d + e) ∣ 2 * m * e ∧ d * e * (d + e) ∣ 2 * m * d) ↔ d * e * (d + e) ∣ 2 * m := by
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨a, b, hab⟩ := h
    have : 2 * m = a * (2 * m * d) + b * (2 * m * e) := by linear_combination (-2 * m) * hab
    rw [this]
    exact dvd_add (Dvd.dvd.mul_left h2 a) (Dvd.dvd.mul_left h1 b)
  · intro h1
    exact ⟨Dvd.dvd.mul_right h1 e, Dvd.dvd.mul_right h1 d⟩

/-- The period of the strand of degree `d` with charge `e`: its turn is a whole power exactly when
`2 m` is a multiple of `d (d + e)`. -/
theorem period_iff {d e : ℤ} (he : e ≠ 0) (m : ℤ) :
    d * e * (d + e) ∣ 2 * m * e ↔ d * (d + e) ∣ 2 * m := by
  rw [show d * e * (d + e) = d * (d + e) * e by ring]
  exact mul_dvd_mul_iff_right he

/-- **The common tick is the LCM of the periods.** -/
theorem common_iff_periods {d e : ℤ} (h : IsCoprime d e) (hd : d ≠ 0) (he : e ≠ 0) (m : ℤ) :
    d * e * (d + e) ∣ 2 * m ↔ d * (d + e) ∣ 2 * m ∧ e * (d + e) ∣ 2 * m := by
  rw [← whole_for_letters_iff h, period_iff he,
    show d * e * (d + e) = e * d * (e + d) by ring, period_iff hd, add_comm e d]

/-- **Light.** The line of light turns the charge 1 by `a`, any real number. The letters of `V` have
the charges 1 and 0, in one order or the other (`o = 1` or `-1`), and those of `W` have `-1/3`. Then
the two letters of `V` and the middle letter of `W` never differ by even whole numbers. So the
letters are never one ladder with step 2. -/
theorem light_no_ladder (a : ℝ) (o : ℤ) (ho : o = 1 ∨ o = -1) :
    ¬ ∃ m n : ℤ, ((o : ℝ) + a) - (-o) = 2 * m ∧ (-a / 3) - (-o) = 2 * n := by
  rintro ⟨m, n, h1, h2⟩
  have h4 : ((2 * m - 2 * o : ℤ) : ℝ) = ((3 * o - 6 * n : ℤ) : ℝ) := by
    push_cast; linarith
  have h5 : 2 * m - 2 * o = 3 * o - 6 * n := by exact_mod_cast h4
  omega

/-- **Whole powers for the steps.** The difference of the two charges is `d + e`. -/
theorem whole_for_steps_iff {d e : ℤ} (hne : d + e ≠ 0) (m : ℤ) :
    d * e * (d + e) ∣ 2 * m * (d + e) ↔ d * e ∣ 2 * m :=
  mul_dvd_mul_iff_right hne

/-- **One ladder.** Shifted by the charges `e` and `-d`, the letters of degrees `d` and `e` are
together the letters of degree `d + e`, each once. -/
theorem letter_add_iff (d e : ℕ) (x : ℤ) :
    Letter (d + e) x ↔ Letter d (x - e) ∨ Letter e (x + d) := by
  constructor
  · rintro ⟨i, hi, rfl⟩
    by_cases h : i < d
    · exact Or.inl ⟨i, h, by push_cast; ring⟩
    · exact Or.inr ⟨i - d, by omega, by omega⟩
  · rintro (⟨i, hi, h⟩ | ⟨i, hi, h⟩)
    · exact ⟨i, by omega, by push_cast; omega⟩
    · exact ⟨i + d, by omega, by push_cast; omega⟩

theorem letter_disjoint (d e : ℕ) (x : ℤ) : ¬ (Letter d (x - e) ∧ Letter e (x + d)) := by
  rintro ⟨⟨i, hi, h⟩, ⟨j, hj, h'⟩⟩; omega

/-- **The sum of the ladder**, with the bracket `q^n - q^(-n)`: `q^e {d} + q^(-d) {e} = {d + e}`. -/
theorem ladder_sum {R : Type*} [CommRing R] (q : Rˣ) (d e : ℤ) :
    ((q ^ e : Rˣ) : R) * ((q ^ d : Rˣ) - (q ^ (-d) : Rˣ)) +
      ((q ^ (-d) : Rˣ) : R) * ((q ^ e : Rˣ) - (q ^ (-e) : Rˣ)) =
      ((q ^ (d + e) : Rˣ) : R) - ((q ^ (-(d + e)) : Rˣ) : R) := by
  have h1 : (q ^ (d + e) : Rˣ) = q ^ e * q ^ d := by rw [← zpow_add, add_comm]
  have h2 : (q ^ (-(d + e)) : Rˣ) = q ^ (-d) * q ^ (-e) := by rw [← zpow_add, neg_add]
  rw [h1, h2]; push_cast; ring

/-- **Bodies without colour.** A body of `a` strands of degree `d` and `b` strands of degree `e` has
the line charge `e a - d b`. The centre of the second strand acts trivially (`e ∣ b`) exactly when
`e` divides the line charge. -/
theorem colourless_iff {d e : ℤ} (h : IsCoprime d e) (a b : ℤ) : e ∣ e * a - d * b ↔ e ∣ b := by
  rw [dvd_sub_right (Dvd.intro a rfl)]
  exact ⟨fun hh => h.symm.dvd_of_dvd_mul_left hh, fun hh => Dvd.dvd.mul_left hh d⟩

/-! ### The clock

A charged strand of degree `d` has the twist `q ^ (d - 1 / (d + e))`, and the one of degree `e` has
`q ^ (e - 1 / (d + e))`. Exponents are written in units of `1 / (d + e)`. -/

/-- `m` ticks of the clock are a whole power of `q` on a charged strand exactly when `d + e`
divides `m`. -/
theorem whole_clock_iff (d N m : ℤ) : N ∣ m * (d * N - 1) ↔ N ∣ m := by
  constructor
  · intro h
    have : m = m * d * N - m * (d * N - 1) := by ring
    rw [this]; exact dvd_sub (Dvd.intro_left _ rfl) h
  · intro h; exact Dvd.dvd.mul_right h _

/-- **Neighbouring degrees.** After `2 d + 1` ticks the letters of the strands of degrees `d` and
`d + 1` have the exponents `d (2 d + 1) - 1 + x` and `(d + 1) (2 d + 1) - 1 + y`. Together they are
one ladder of `2 d + 1` letters round `2 d (d + 1)`. -/
theorem clock_ladder (d : ℕ) (x : ℤ) :
    Letter (d + 1 + d) (x - 2 * d * (d + 1)) ↔
      Letter d (x - (d * (2 * d + 1) - 1)) ∨ Letter (d + 1) (x - ((d + 1) * (2 * d + 1) - 1)) := by
  rw [letter_add_iff (d + 1) d, or_comm]
  have h1 : x - 2 * (d : ℤ) * (d + 1) + ((d + 1 : ℕ) : ℤ) = x - (d * (2 * d + 1) - 1) := by
    push_cast; ring
  have h2 : x - 2 * (d : ℤ) * (d + 1) - d = x - ((d + 1) * (2 * d + 1) - 1) := by ring
  rw [h1, h2]

/-- After `N = d + e` ticks the two strands differ by `N` exactly when `e = d + 1`. -/
theorem clock_gap_iff {d e : ℤ} (h : d + e ≠ 0) :
    (e * (d + e) - 1) - (d * (d + e) - 1) = d + e ↔ e = d + 1 := by
  constructor
  · intro hh
    have : (d + e) * (e - d - 1) = 0 := by linear_combination hh
    rcases mul_eq_zero.1 this with h' | h'
    · exact absurd h' h
    · linarith
  · rintro rfl; ring

/-! ### The singlet of charge `d e` as one letter more -/

/-- With a turn round the line, the singlet of charge `d e` stands on the next place of the ladder
exactly for the degrees 2 and 3. -/
theorem next_place_iff (d e : ℕ) :
    d * e = d + e + 1 ↔ (d = 2 ∧ e = 3) ∨ (d = 3 ∧ e = 2) := by
  constructor
  · intro h
    have hd : 2 ≤ d := by
      by_contra hc
      have : d = 0 ∨ d = 1 := by omega
      rcases this with rfl | rfl <;> omega
    have he : 2 ≤ e := by
      by_contra hc
      have : e = 0 ∨ e = 1 := by omega
      rcases this with rfl | rfl <;> omega
    have hd3 : d ≤ 3 := by nlinarith
    have he3 : e ≤ 3 := by nlinarith
    interval_cases d <;> interval_cases e <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> rfl

/-- With the clock and neighbouring degrees `d`, `d + 1` the same happens exactly for `d = 2`. -/
theorem next_place_clock_iff (d : ℕ) :
    (d : ℤ) * (d + 1) = 2 * d * (d + 1) - ((d + 1 + d : ℤ) + 1) ↔ d = 2 := by
  constructor
  · intro h
    have h' : ((d : ℤ) - 2) * (d + 1) = 0 := by linear_combination -h
    rcases mul_eq_zero.1 h' with h'' | h'' <;> omega
  · rintro rfl; norm_num

/-! ### Different outcomes -/

/-- The differences in a ladder of `N` letters are the letters of degree `2 N - 1`. -/
theorem outcomes_same {N : ℕ} (hN : 1 ≤ N) (z : ℤ) :
    (∃ x y, Letter N x ∧ Letter N y ∧ z = y - x) ↔ Letter (2 * N - 1) z := by
  constructor
  · rintro ⟨x, y, ⟨i, hi, rfl⟩, ⟨j, hj, rfl⟩, rfl⟩
    exact ⟨N - 1 + j - i, by omega, by omega⟩
  · rintro ⟨k, hk, rfl⟩
    by_cases h : k < N
    · exact ⟨_, _, ⟨N - 1 - k, by omega, rfl⟩, ⟨0, by omega, rfl⟩, by omega⟩
    · exact ⟨_, _, ⟨0, by omega, rfl⟩, ⟨k - (N - 1), by omega, rfl⟩, by omega⟩

/-- **One letter more on top.** The differences from a ladder of `N` letters to the one with one
letter more on top are the letters of degree `2 N`, all shifted by 1. -/
theorem outcomes_next {N : ℕ} (hN : 1 ≤ N) (z : ℤ) :
    (∃ x y, Letter N x ∧ Letter (N + 1) (y - 1) ∧ z = y - x) ↔ Letter (2 * N) (z - 1) := by
  constructor
  · rintro ⟨x, y, ⟨i, hi, rfl⟩, ⟨j, hj, hy⟩, rfl⟩
    exact ⟨N - 1 + j - i, by omega, by push_cast at hy ⊢; omega⟩
  · rintro ⟨k, hk, hz⟩
    by_cases h : k < N
    · exact ⟨(N : ℤ) - 1 - 2 * ((N - 1 - k : ℕ) : ℤ), (N : ℤ) + 1, ⟨N - 1 - k, by omega, rfl⟩,
        ⟨0, by omega, by push_cast; ring⟩, by push_cast at hz; omega⟩
    · exact ⟨(N : ℤ) - 1, (N : ℤ) + 1 - 2 * ((k - (N - 1) : ℕ) : ℤ), ⟨0, by omega, by simp⟩,
        ⟨k - (N - 1), by omega, by push_cast; ring⟩, by push_cast at hz; omega⟩

end QOU.Electromagnetism.CommonTick
