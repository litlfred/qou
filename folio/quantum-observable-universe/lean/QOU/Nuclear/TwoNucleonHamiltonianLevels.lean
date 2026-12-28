/-
Copyright (c) 2026 QOU contributors. Released under CC BY 4.0.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Ring.Defs

/-!
# The two forms of the Hamiltonian on one level of total isospin

One spinor strand `V` stands beside strands `X` of total isospin `n / 2`.  Write `q * p = 1`,
`a = q ^ n`, `a * b = 1`.  The full contraction `N` (the spinor strand passed once around `X`,
minus one) takes the value `up = a - 1` or `down = p ^ 2 * b - 1`, for the two ways to couple the
spinor strand.  Its closure, scaled by `c`, is the Reeb part `c * level`.  These values are inputs
here; they come from the eigenvalues of the double braiding.

With `D = p * N + (1 - p) * P` the file evaluates, on one level and without the matter term,

* `velocityForm`: `L₂ - L₀`;
* `momentumForm`: the canonical Hamiltonian at unit clock momentum `2 * L₂`.

On the `down` level the first is never positive and the second is never negative
(`velocityForm_down_nonpos`, `momentumForm_down_nonneg`).
-/

namespace QOU.Nuclear.TwoNucleonHamiltonianLevels

section Ring

variable {R : Type*} [CommRing R]

/-- `N` on the larger total spin. -/
def up (a : R) : R := a - 1

/-- `N` on the smaller total spin. -/
def down (p b : R) : R := p ^ 2 * b - 1

/-- The closure of the spinor strand, `q ^ (n + 1) + p ^ (n + 1) - q - p`. -/
def level (q p a b : R) : R := q * a + p * b - q - p

/-- `L₂ - L₀` on a level where `N` has the value `v`. -/
def velocityForm (p c f v : R) : R := ((1 - p) * (c * f)) ^ 2 - (p * v) ^ 2

/-- The canonical Hamiltonian at unit clock momentum, after cancelling `4 * L₂`. -/
def momentumForm (p c f v : R) : R := (1 - p) * (c * f) * ((1 - p) * (c * f) - 2 * (p * v))

theorem level_eq (q p a b : R) (h : q * p = 1) (hab : a * b = 1) :
    level q p a b = -(q * up a * down p b) := by
  unfold level up down; linear_combination (p * a * b - p * b) * h + p * hab

/-- Clearing the denominator `4 * L₂` in the Legendre transform at momentum `2 * L₂`, where
`L₁ = 2 * p * (1 - p) * v * (c * f)` and `L₀ = (p * v) ^ 2`. -/
theorem momentumForm_legendre (p c f v : R) :
    (2 * ((1 - p) * (c * f)) ^ 2 - 2 * p * (1 - p) * v * (c * f)) ^ 2
        - 4 * ((1 - p) * (c * f)) ^ 2 * (p * v) ^ 2
      = 4 * ((1 - p) * (c * f)) ^ 2 * momentumForm p c f v := by
  unfold momentumForm; ring

/-- The two forms differ by the cross term and by `L₀`. -/
theorem momentumForm_sub_velocityForm (p c f v : R) :
    momentumForm p c f v - velocityForm p c f v
      = (p * v) ^ 2 - 2 * (p * v) * ((1 - p) * (c * f)) := by
  unfold momentumForm velocityForm; ring

theorem velocityForm_up (q p a b c : R) (h : q * p = 1) (hab : a * b = 1) :
    velocityForm p c (level q p a b) (up a)
      = (p * up a) ^ 2 * (((q - 1) * q * c * down p b) ^ 2 - 1) := by
  rw [level_eq q p a b h hab]; unfold velocityForm
  have e : (1 - p) * (c * -(q * up a * down p b)) = -((p * up a) * ((q - 1) * q * c * down p b)) := by
    linear_combination (c * up a * down p b * (q - 1) + c * up a * down p b) * h
  rw [e]; ring

theorem velocityForm_down (q p a b c : R) (h : q * p = 1) (hab : a * b = 1) :
    velocityForm p c (level q p a b) (down p b)
      = (p * down p b) ^ 2 * (((q - 1) * q * c * up a) ^ 2 - 1) := by
  rw [level_eq q p a b h hab]; unfold velocityForm
  have e : (1 - p) * (c * -(q * up a * down p b)) = -((p * down p b) * ((q - 1) * q * c * up a)) := by
    linear_combination (c * up a * down p b * (q - 1) + c * up a * down p b) * h
  rw [e]; ring

/-- Isospin zero: only the `up` level exists, and both forms vanish for every scale. -/
theorem isospin_zero (q p c : R) :
    velocityForm p c (level q p 1 1) (up 1) = 0 ∧ momentumForm p c (level q p 1 1) (up 1) = 0 := by
  constructor <;> simp [velocityForm, momentumForm, level, up]

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem velocityForm_up_nonpos (q p a b c : R) (h : q * p = 1) (hab : a * b = 1)
    (hs : ((q - 1) * q * c * down p b) ^ 2 ≤ 1) :
    velocityForm p c (level q p a b) (up a) ≤ 0 := by
  rw [velocityForm_up q p a b c h hab]
  exact mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) (sub_nonpos.mpr hs)

/-- With a margin `s` the form is at most `-(1 - s)` times a square that grows with `a`. -/
theorem velocityForm_up_le (q p a b c s : R) (h : q * p = 1) (hab : a * b = 1)
    (hs : ((q - 1) * q * c * down p b) ^ 2 ≤ s) :
    velocityForm p c (level q p a b) (up a) ≤ -((1 - s) * (p * up a) ^ 2) := by
  rw [velocityForm_up q p a b c h hab]
  have := mul_le_mul_of_nonneg_left hs (sq_nonneg (p * up a))
  linarith

theorem velocityForm_down_nonpos (q p a b c : R) (h : q * p = 1) (hab : a * b = 1)
    (hs : ((q - 1) * q * c * up a) ^ 2 ≤ 1) :
    velocityForm p c (level q p a b) (down p b) ≤ 0 := by
  rw [velocityForm_down q p a b c h hab]
  exact mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) (sub_nonpos.mpr hs)

theorem momentumForm_down_nonneg (p c f v : R) (hp : 0 ≤ p) (hp1 : p ≤ 1) (hc : 0 ≤ c)
    (hf : 0 ≤ f) (hv : v ≤ 0) : 0 ≤ momentumForm p c f v := by
  have h1 : 0 ≤ (1 - p) * (c * f) := mul_nonneg (sub_nonneg.mpr hp1) (mul_nonneg hc hf)
  have h2 : p * v ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hp hv
  exact mul_nonneg h1 (by linarith)

end Ordered

end QOU.Nuclear.TwoNucleonHamiltonianLevels
