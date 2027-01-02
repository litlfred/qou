import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Group.List.Basic

set_option autoImplicit false

/-!
# Energy above the vacuum, for strands that close in groups of `d`

`energy d k = k (d - k) (d + 1)` is `d` times the exponent of the full turn of `k` antisymmetric strands of degree `d`, in the
scale in which `d` strands close to the vacuum. The vacuum has energy zero.

* `vacuum_zero`, `above_vacuum`: the empty and the full column have energy zero, all others are above it.
* `gain_is_pairs`: together `k` strands gain `(d + 1)` for every ordered pair.
* `gain_offset`: an amount added for every strand does not change a gain.
* `gain_le`: the gain of a set of columns is at most the energy of all open strands.
* `best_energy`: `n` strands, in any columns, have at least the energy of `n % d` strands.
* `next_gains_nothing`: one strand more than closed columns gains nothing.
* `inverse_spin`: with spin turning against isospin, one nucleon and helium-4 have turn zero, the deuteron is below zero
  and two neutrons are above it.
* `aligned_gain`, `aligned_grows`: four-state strand and that turn together. If two neutrons do not bind, then `2m` nucleons
  with isospin zero and all spins aligned gain at least `a m² / 4`, so without exclusion growth does not stop.
-/

namespace QOU.Nuclear.ClosingToTheVacuum

/-- `d` times the exponent of the full turn of a column of `k` strands of degree `d`. -/
def energy (d k : ℤ) : ℤ := k * (d - k) * (d + 1)

/-- The vacuum and the closed column have energy zero. -/
theorem vacuum_zero (d : ℤ) : energy d 0 = 0 ∧ energy d d = 0 := by
  constructor <;> simp [energy]

/-- Every open column is above the vacuum. -/
theorem above_vacuum {d k : ℤ} (h0 : 0 < k) (hd : k < d) : 0 < energy d k := by
  have h1 : 0 < d - k := by linarith
  have h2 : 0 < d + 1 := by linarith
  unfold energy
  positivity

theorem nonneg {d k : ℤ} (h0 : 0 ≤ k) (hd : k ≤ d) : 0 ≤ energy d k := by
  have h1 : 0 ≤ d - k := by linarith
  have h2 : 0 ≤ d + 1 := by linarith
  unfold energy
  positivity

/-- The gain of `k` strands in one column is `d + 1` for each ordered pair. -/
theorem gain_is_pairs (d k : ℤ) : k * energy d 1 - energy d k = k * (k - 1) * (d + 1) := by
  unfold energy; ring

/-- Two columns have at least the energy of their sum (used when the sum fits into one column). -/
theorem join_small {d k l : ℤ} (hd : 0 ≤ d) (hk : 0 ≤ k) (hl : 0 ≤ l) :
    energy d (k + l) ≤ energy d k + energy d l := by
  have h : energy d k + energy d l - energy d (k + l) = 2 * (k * l) * (d + 1) := by
    unfold energy; ring
  have : 0 ≤ 2 * (k * l) * (d + 1) := by positivity
  linarith

/-- Two columns that fill one and leave a rest have at least the energy of the rest. -/
theorem join_large {d k l : ℤ} (hd : 0 ≤ d) (hk : k ≤ d) (hl : l ≤ d) :
    energy d (k + l - d) ≤ energy d k + energy d l := by
  have h : energy d k + energy d l - energy d (k + l - d) = 2 * ((d - k) * (d - l)) * (d + 1) := by
    unfold energy; ring
  have h1 : 0 ≤ d - k := by linarith
  have h2 : 0 ≤ d - l := by linarith
  have : 0 ≤ 2 * ((d - k) * (d - l)) * (d + 1) := by positivity
  linarith

/-- The energy of separate columns. -/
def total (d : ℤ) (c : List ℤ) : ℤ := (c.map (energy d)).sum

/-- **The best energy.** `n` strands in columns of at most `d` have at least the energy of the rest `n % d`. -/
theorem best_energy {d : ℤ} (hd : 0 < d) (c : List ℤ) (h : ∀ k ∈ c, 0 ≤ k ∧ k ≤ d) :
    energy d (c.sum % d) ≤ total d c := by
  induction c with
  | nil => simp [total, energy]
  | cons k c ih =>
    have ih := ih fun x hx => h x (List.mem_cons_of_mem _ hx)
    obtain ⟨hk0, hkd⟩ := h k List.mem_cons_self
    have r0 := Int.emod_nonneg c.sum hd.ne'
    have r1 := Int.emod_lt_of_pos c.sum hd
    have e : (k :: c).sum % d = (k + c.sum % d) % d := by simp [Int.add_emod]
    have t : total d (k :: c) = energy d k + total d c := by simp [total]
    rw [e, t]
    by_cases hs : k + c.sum % d < d
    · rw [Int.emod_eq_of_lt (by linarith) hs]
      have := join_small (d := d) hd.le hk0 r0
      linarith
    · have hs' : d ≤ k + c.sum % d := not_lt.mp hs
      have : (k + c.sum % d) % d = k + c.sum % d - d := by
        rw [← Int.sub_emod_right, Int.emod_eq_of_lt (by linarith) (by linarith)]
      rw [this]
      have := join_large (d := d) hd.le hkd r1.le
      linarith

/-- The gain is at most the energy of all open strands. -/
theorem gain_le {d : ℤ} (c : List ℤ) (h : ∀ k ∈ c, 0 ≤ k ∧ k ≤ d) :
    c.sum * energy d 1 - total d c ≤ c.sum * energy d 1 := by
  have : 0 ≤ total d c := by
    refine List.sum_nonneg fun x hx => ?_
    obtain ⟨k, hk, rfl⟩ := List.mem_map.mp hx
    exact nonneg (h k hk).1 (h k hk).2
  linarith

/-- **One more strand gains nothing.** With `m` closed columns and one strand, no arrangement does better than the strand alone. -/
theorem next_gains_nothing {d : ℤ} (hd : 1 < d) (c : List ℤ) (h : ∀ k ∈ c, 0 ≤ k ∧ k ≤ d)
    (m : ℤ) (hn : c.sum = m * d + 1) : energy d 1 ≤ total d c := by
  have b := best_energy (by linarith) c h
  have : c.sum % d = 1 := by
    rw [hn, add_comm, Int.add_mul_emod_self_right, Int.emod_eq_of_lt (by norm_num) hd]
  rwa [this] at b

/-- An amount `g` added for every strand drops out of a gain. -/
theorem gain_offset (d k g : ℤ) :
    k * (energy d 1 + g) - (energy d k + k * g) = k * energy d 1 - energy d k := by ring

/-- Twice the turn of isospin `t / 2` with spin `s / 2` turning the other way. -/
def inverseSpin (t s : ℤ) : ℤ := t * (t + 2) - s * (s + 2)

/-- One nucleon, helium-4, the deuteron, two neutrons. -/
theorem inverse_spin :
    inverseSpin 1 1 = 0 ∧ inverseSpin 0 0 = 0 ∧ inverseSpin 0 2 = -8 ∧ inverseSpin 2 0 = 8 := by
  decide

/-- Twice the turn of two equal rows of length `m` of the four-state strand: twice `m² + 4 m`. -/
def twoRows (m : ℤ) : ℤ := 2 * (m ^ 2 + 4 * m)

/-- Twice the gain of `2 m` nucleons with isospin zero and all spins aligned: weight `a` for the four-state strand, weight `b` for
isospin against spin. One nucleon has twice its four-state turn equal to `15 / 2`, so `2 m` have `15 m`. -/
def alignedGain (a b m : ℤ) : ℤ := 15 * a * m - a * twoRows m - b * inverseSpin 0 (2 * m)

/-- For two nucleons this is the deuteron. -/
theorem aligned_gain (a b : ℤ) : alignedGain a b 1 = 5 * a + 8 * b := by
  unfold alignedGain twoRows inverseSpin; ring

/-- Two neutrons have twice the gain `5 a - 8 b`. If that is not positive, the aligned gain is at least
`a m² / 4`, since `alignedGain` is twice the gain. -/
theorem aligned_grows {a b m : ℤ} (ha : 0 ≤ a) (hm : 0 ≤ m) (h : 5 * a - 8 * b ≤ 0) :
    a * m ^ 2 ≤ 2 * alignedGain a b m := by
  have e : 2 * alignedGain a b m - a * m ^ 2 = m * (m + 1) * (8 * b - 5 * a) + 19 * (a * m) := by
    unfold alignedGain twoRows inverseSpin; ring
  have h1 : 0 ≤ 8 * b - 5 * a := by linarith
  have h2 : 0 ≤ m * (m + 1) * (8 * b - 5 * a) + 19 * (a * m) := by positivity
  linarith

end QOU.Nuclear.ClosingToTheVacuum
