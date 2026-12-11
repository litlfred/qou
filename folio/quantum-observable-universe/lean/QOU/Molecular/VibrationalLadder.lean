import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.Field.Basic

/-!
# Vibrational ladders: the anharmonicity sign and the Morse shape (bean qou-zf3c)

A vibrational ladder `E : ℕ → R` has second difference `Δ²E v = E (v+2) − 2 E (v+1) + E v`.
A harmonic ladder has `Δ²E = 0`. A measured bond ladder has `Δ²E < 0` (overtones lie below
the multiples of the fundamental) and, to about two percent, a constant `Δ²E` (the Morse shape).

1. **Three-term second difference** (`secondDiff_threeTerm`). If `u (k+2) = t·u (k+1) − u k`
   then `Δ²u k = (t − 2)·u (k+1)`. The balanced `q`-integers obey this with `t = [2] = q + q⁻¹`
   (Jones–Wenzl traces; the ladder network of `MathlibExt.Electrical.Ladder`, whose series
   element is exactly `s = [2] − 2`).
2. **Series element** (`qBal_two_sub_two`). For a unit `q`, `q·([2] − 2) = (q − 1)²`.
3. **Sign theorem** (`secondDiff_pos_of_two_lt`, `secondDiff_neg_of_lt_two`). With `u (k+1) > 0`,
   `Δ²u k > 0` when `t > 2` and `< 0` when `t < 2`. For real `q > 0`, `q ≠ 1`, one has `t > 2`
   (`two_lt_qBal_two`): any ladder that is a positive sum of balanced `q`-integers, in
   particular the Biedenharn–Macfarlane ladder `[v] + [v+1]` (`bmLadder_secondDiff`), puts the
   overtones above harmonic. That is the opposite of the measured sign. `t < 2` (for example
   `q` on the unit circle) gives the measured sign.
4. **Twist ladder** (`twistLadder_secondDiff`). On the two-row blocks `(n − k, k)` of `V^{⊗n}`,
   the ribbon-twist exponent is `m(m+2)/2` with `m = n − 2k` (`jmProd_twist`). The ladder
   `2E k = −(n − 2k)(n − 2k + 2)` has `Δ²(2E) = −8` for every `k`: constant, negative, so the
   Morse shape exactly, at every depth `n`.

Pure algebra over a commutative ring or an ordered field. No measured value, no `ℝ`.
-/

namespace QOU.Molecular.VibrationalLadder

/-- The second difference of a sequence. -/
def secondDiff {R : Type*} [CommRing R] (E : ℕ → R) (k : ℕ) : R :=
  E (k + 2) - 2 * E (k + 1) + E k

theorem secondDiff_threeTerm {R : Type*} [CommRing R] (u : ℕ → R) (t : R) (k : ℕ)
    (h : u (k + 2) = t * u (k + 1) - u k) :
    secondDiff u k = (t - 2) * u (k + 1) := by
  unfold secondDiff; rw [h]; ring

theorem qBal_two_sub_two {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    q * ((q + qi) - 2) = (q - 1) ^ 2 := by
  linear_combination hq

theorem two_lt_qBal_two {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : K) (hq : 0 < q) (h1 : q ≠ 1) : 2 < q + q⁻¹ := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have hsq : 0 < (q - 1) ^ 2 := by
    have : q - 1 ≠ 0 := sub_ne_zero.mpr h1
    positivity
  have key : q * ((q + q⁻¹) - 2) = (q - 1) ^ 2 :=
    qBal_two_sub_two q q⁻¹ (mul_inv_cancel₀ hq0)
  have : 0 < q * ((q + q⁻¹) - 2) := key ▸ hsq
  have := (pos_iff_pos_of_mul_pos this).mp hq
  linarith

theorem secondDiff_pos_of_two_lt {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (u : ℕ → K) (t : K) (k : ℕ) (h : u (k + 2) = t * u (k + 1) - u k)
    (ht : 2 < t) (hu : 0 < u (k + 1)) : 0 < secondDiff u k := by
  rw [secondDiff_threeTerm u t k h]
  exact mul_pos (by linarith) hu

theorem secondDiff_neg_of_lt_two {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (u : ℕ → K) (t : K) (k : ℕ) (h : u (k + 2) = t * u (k + 1) - u k)
    (ht : t < 2) (hu : 0 < u (k + 1)) : secondDiff u k < 0 := by
  rw [secondDiff_threeTerm u t k h]
  exact mul_neg_of_neg_of_pos (by linarith) hu

/-- The Biedenharn–Macfarlane ladder `E v = u v + u (v+1)` built from a three-term sequence. -/
def bmLadder {R : Type*} [CommRing R] (u : ℕ → R) (v : ℕ) : R := u v + u (v + 1)

theorem bmLadder_secondDiff {R : Type*} [CommRing R] (u : ℕ → R) (t : R)
    (h : ∀ k, u (k + 2) = t * u (k + 1) - u k) (v : ℕ) :
    secondDiff (bmLadder u) v = (t - 2) * (u (v + 1) + u (v + 2)) := by
  unfold secondDiff bmLadder
  have h1 := h v
  have h2 := h (v + 1)
  simp only [show v + 1 + 2 = v + 3 from rfl, show v + 1 + 1 = v + 2 from rfl] at *
  rw [show v + 2 + 1 = v + 3 from rfl, h2, h1]
  ring

/-- Real `q > 0`, `q ≠ 1`: the Biedenharn–Macfarlane ladder has overtones above harmonic. -/
theorem bmLadder_secondDiff_pos {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (u : ℕ → K) (q : K) (hq : 0 < q) (h1 : q ≠ 1)
    (h : ∀ k, u (k + 2) = (q + q⁻¹) * u (k + 1) - u k) (v : ℕ)
    (hu1 : 0 < u (v + 1)) (hu2 : 0 < u (v + 2)) : 0 < secondDiff (bmLadder u) v := by
  rw [bmLadder_secondDiff u _ h v]
  have := two_lt_qBal_two q hq h1
  exact mul_pos (by linarith) (by linarith)

/-- Twice the twist ladder on the two-row block `(n − k, k)`, `m = n − 2k`. -/
def twistLadder2 (n : ℤ) (k : ℕ) : ℤ := -((n - 2 * k) * (n - 2 * k + 2))

theorem twistLadder_secondDiff (n : ℤ) (k : ℕ) :
    secondDiff (twistLadder2 n) k = -8 := by
  unfold secondDiff twistLadder2; push_cast; ring

/-- First step of the twist ladder: `2(E 1 − E 0) = 4n`. -/
theorem twistLadder_firstStep (n : ℤ) : twistLadder2 n 1 - twistLadder2 n 0 = 4 * n := by
  unfold twistLadder2; push_cast; ring

/-- Shape: the twist ladder's second difference is the same at every level (`S = 1`). -/
theorem twistLadder_shape (n : ℤ) (k : ℕ) :
    secondDiff (twistLadder2 n) (k + 1) = secondDiff (twistLadder2 n) k := by
  rw [twistLadder_secondDiff, twistLadder_secondDiff]

/-! ## Dunham read-off of a potential shape

Write a bond potential as `V/D = y²/2 + c₃ y³ + c₄ y⁴ + …` with `y = (r − r_e)/l`, `l = √(D/k)`,
and `X = r_e/l`, so the Sutherland number is `Δ = X²/2`. Second-order perturbation theory gives
`ω_e x_e / B_e = (15 c₃²/2 − 3 c₄) X²`. For the Morse shape (`c₃² = 1/8`, `c₄ = 7/48`) the
coefficient is `1/2`, so `ω_e x_e / B_e = Δ` (`dunham_morse`). For the Rydberg shape
(`c₃ = −1/3`, `c₄ = 1/8`) it is `11/24` (`dunham_rydberg`). Pure arithmetic over a field. -/

/-- The Dunham shape coefficient `15 c₃²/2 − 3 c₄`. -/
def dunhamShape {K : Type*} [Field K] (c3 c4 : K) : K := 15 / 2 * c3 ^ 2 - 3 * c4

theorem dunham_morse {K : Type*} [Field K] [CharZero K] (c3 c4 : K)
    (h3 : c3 ^ 2 = 1 / 8) (h4 : c4 = 7 / 48) : dunhamShape c3 c4 = 1 / 2 := by
  unfold dunhamShape; rw [h3, h4]; norm_num

theorem dunham_rydberg {K : Type*} [Field K] [CharZero K] :
    dunhamShape (-1 / 3 : K) (1 / 8) = 11 / 24 := by
  unfold dunhamShape; norm_num

end QOU.Molecular.VibrationalLadder
