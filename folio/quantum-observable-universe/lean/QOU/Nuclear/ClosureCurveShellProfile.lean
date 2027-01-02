import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The shell energy between closures, from the levels and without a smoothing

The levels are those of an oscillator shell `N` with orbital momentum `l`, an orbital term of
strength `D` and a spin-orbit term of strength `C`. They are doubled here, so that no division is
needed: `2 e = 2 N + 3 - D (2 l (l + 1) - N (N + 3)) ∓ 2 C (l, or l + 1)`.

A closure of the spin-orbit ladder is filled by all shells `0, ..., K - 1` and the level
`l = K, j = K + 1/2` of the next shell. With `n = K + 1`:

* `closure_count`: `3 M = n³ + 5 n`, which is `6, 14, 28, 50, 82, 126, 184, 258` for `n = 2, ..., 9`.
* `closure_energy`: the sum of the levels up to the closure is a polynomial in `n` of degree four.
  The spin-orbit and orbital terms of full shells cancel; only the last level keeps them.
* `curve_unique`: a polynomial is determined by its values at the closures. So there is exactly one
  polynomial curve through all closures. It has no order and no width to choose.
* `profile_zero_at_closures`, `profile_add_line`: the shell energy measured against a curve, with the
  straight line between the closures removed, is zero at both closures, and a straight line added
  to the curve does not change it.
* `profile_second_difference_level`: inside one level the second difference of the profile is that of
  the curve alone.
* `parabola_fixes_steps`: a parabola between closures is a condition on the steps between the levels.

That the smooth part is this curve, so that a closed shell has no shell energy in the level sum, is a
premise and not a theorem. The strengths `C` and `D` are arguments.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ClosureCurveShellProfile

open Finset

section Levels

variable {R : Type*} [CommRing R]

/-- Twice the level with `j = l + 1/2`. -/
def up (C D : R) (N l : ℕ) : R :=
  2 * N + 3 - D * (2 * l * (l + 1) - N * (N + 3)) - 2 * C * l

/-- Twice the level with `j = l - 1/2`. -/
def down (C D : R) (N l : ℕ) : R :=
  2 * N + 3 - D * (2 * l * (l + 1) - N * (N + 3)) + 2 * C * (l + 1)

/-- Twice the energy of the `2 (2 l + 1)` nucleons that fill both levels of one `l`. -/
def pair (C D : R) (N l : ℕ) : R := (2 * l + 2) * up C D N l + 2 * l * down C D N l

/-- The spin-orbit term of a filled pair cancels. -/
theorem pair_eq (C D : R) (N l : ℕ) :
    pair C D N l = 2 * (2 * l + 1) * (2 * N + 3 - D * (2 * l * (l + 1) - N * (N + 3))) := by
  unfold pair up down; ring

/-- The orbital momenta of shell `N` are `l = N % 2 + 2 i` with `i ≤ N / 2`. -/
def shell (C D : R) (N : ℕ) : R := ∑ i ∈ range (N / 2 + 1), pair C D N (N % 2 + 2 * i)

private theorem parity_sums (r m : ℕ) (hr : r = 0 ∨ r = 1) :
    (∑ i ∈ range (m + 1), 2 * (2 * ((r + 2 * i : ℕ) : R) + 1)
        = (((r + 2 * m : ℕ) : R) + 1) * (((r + 2 * m : ℕ) : R) + 2)) ∧
    (∑ i ∈ range (m + 1), 4 * (2 * ((r + 2 * i : ℕ) : R) + 1) *
          (((r + 2 * i : ℕ) : R) * (((r + 2 * i : ℕ) : R) + 1))
        = ((r + 2 * m : ℕ) : R) * (((r + 2 * m : ℕ) : R) + 1) * (((r + 2 * m : ℕ) : R) + 2)
          * (((r + 2 * m : ℕ) : R) + 3)) := by
  induction m with
  | zero => rcases hr with rfl | rfl <;> constructor <;> norm_num
  | succ m ih =>
    obtain ⟨h1, h2⟩ := ih
    rw [sum_range_succ, h1, sum_range_succ, h2]
    rcases hr with rfl | rfl <;> constructor <;> push_cast <;> ring

/-- A full shell: the orbital and spin-orbit terms cancel, and `(N + 1)(N + 2)` nucleons have the
mean level `N + 3/2`. -/
theorem shell_eq (C D : R) (N : ℕ) :
    shell C D N = ((N : R) + 1) * (N + 2) * (2 * N + 3) := by
  have hN : N % 2 + 2 * (N / 2) = N := Nat.mod_add_div N 2
  obtain ⟨h1, h2⟩ := parity_sums (R := R) (N % 2) (N / 2) (Nat.mod_two_eq_zero_or_one N)
  rw [hN] at h1 h2
  have e : shell C D N = (2 * N + 3 + D * (N * (N + 3))) *
        ∑ i ∈ range (N / 2 + 1), 2 * (2 * ((N % 2 + 2 * i : ℕ) : R) + 1)
      - D * ∑ i ∈ range (N / 2 + 1), 4 * (2 * ((N % 2 + 2 * i : ℕ) : R) + 1) *
          (((N % 2 + 2 * i : ℕ) : R) * (((N % 2 + 2 * i : ℕ) : R) + 1)) := by
    rw [shell, mul_sum, mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [pair_eq]; ring
  rw [e, h1, h2]; ring

/-- The nucleon number of the closure with last level `l = K, j = K + 1/2`. -/
def count (K : ℕ) : ℕ := ∑ N ∈ range K, (N + 1) * (N + 2) + (2 * K + 2)

/-- Twice the sum of the levels up to that closure. -/
def energy (C D : R) (K : ℕ) : R := ∑ N ∈ range K, shell C D N + (2 * K + 2) * up C D K K

/-- The closures: `3 M = n³ + 5 n` with `n = K + 1`. -/
theorem closure_count (K : ℕ) : 3 * count K = (K + 1) ^ 3 + 5 * (K + 1) := by
  have h : 3 * ∑ N ∈ range K, (N + 1) * (N + 2) = K * (K + 1) * (K + 2) := by
    induction K with
    | zero => simp
    | succ K ih => rw [sum_range_succ, mul_add, ih]; ring
  rw [count, mul_add, h]; ring

theorem closure_values :
    (List.range 9).map count = [2, 6, 14, 28, 50, 82, 126, 184, 258] := by decide

/-- The sum of the levels up to a closure is a polynomial in `n = K + 1`. -/
theorem closure_energy (C D : R) (K : ℕ) :
    2 * energy C D K = (K : R) * (K + 1) ^ 2 * (K + 2)
      + 4 * (K + 1) * (2 * K + 3 - D * (K * (K - 1)) - 2 * C * K) := by
  have h : 2 * ∑ N ∈ range K, shell C D N = (K : R) * (K + 1) ^ 2 * (K + 2) := by
    induction K with
    | zero => simp
    | succ K ih => rw [sum_range_succ, mul_add, ih, shell_eq]; push_cast; ring
  rw [energy, mul_add, h, up]; ring

end Levels

section Curve

open Polynomial

/-- Two polynomials that agree at all closures from some point on are equal. So the polynomial curve
through the closures is unique, and it has no order and no width. -/
theorem curve_unique {R : Type*} [CommRing R] [IsDomain R] [CharZero R] (P Q : R[X]) (k : ℕ)
    (h : ∀ n : ℕ, k ≤ n → P.eval (n : R) = Q.eval (n : R)) : P = Q := by
  refine Polynomial.eq_of_infinite_eval_eq P Q (Set.Infinite.mono ?_
    ((Set.Ici_infinite k).image (Nat.cast_injective (R := R)).injOn))
  rintro _ ⟨n, hn, rfl⟩
  exact h n hn

end Curve

section Profile

variable {R : Type*} [CommRing R]

/-- The shell energy `g - E` between the closures `a` and `b`, with the straight line between its two
closure values removed, times `b - a`. -/
def profile (a b : R) (g E : R → R) (x : R) : R :=
  (b - a) * (g x - E x) - (b - x) * (g a - E a) - (x - a) * (g b - E b)

theorem profile_zero_at_closures (a b : R) (g E : R → R) :
    profile a b g E a = 0 ∧ profile a b g E b = 0 := by
  constructor <;> unfold profile <;> ring

/-- A straight line in the nucleon number, added to the curve, does not change the profile. So a
constant that one subtraction leaves in the shell energy and another removes has no effect. -/
theorem profile_add_line (a b c d : R) (g E : R → R) (x : R) :
    profile a b (fun y => g y + (c + d * y)) E x = profile a b g E x := by
  unfold profile; ring

/-- If the curve meets the level sum at both closures, the profile is the shell energy itself. -/
theorem profile_of_meet (a b : R) (g E : R → R) (ha : g a = E a) (hb : g b = E b) (x : R) :
    profile a b g E x = (b - a) * (g x - E x) := by
  unfold profile; rw [ha, hb]; ring

/-- The second difference of the profile is that of the curve minus the step between the levels of
two successive nucleons. -/
theorem profile_second_difference (a b : R) (g E : R → R) (x e₁ e₂ : R)
    (h1 : E (x + 1) = E x + e₁) (h2 : E (x + 2) = E (x + 1) + e₂) :
    profile a b g E (x + 2) - 2 * profile a b g E (x + 1) + profile a b g E x
      = (b - a) * (g (x + 2) - 2 * g (x + 1) + g x - (e₂ - e₁)) := by
  unfold profile; rw [h2, h1]; ring

/-- Inside one level the profile bends as the curve alone. -/
theorem profile_second_difference_level (a b : R) (g E : R → R) (x e : R)
    (h1 : E (x + 1) = E x + e) (h2 : E (x + 2) = E (x + 1) + e) :
    profile a b g E (x + 2) - 2 * profile a b g E (x + 1) + profile a b g E x
      = (b - a) * (g (x + 2) - 2 * g (x + 1) + g x) := by
  rw [profile_second_difference a b g E x e e h1 h2]; ring

/-- If the profile is the parabola `k (x - a) (b - x)`, then the step between two successive levels is
fixed by the curve: the parabola is an assumption on the levels. -/
theorem parabola_fixes_steps (a b k : R) (g E : R → R) (x e₁ e₂ : R)
    (h1 : E (x + 1) = E x + e₁) (h2 : E (x + 2) = E (x + 1) + e₂)
    (hp : ∀ y, profile a b g E y = (b - a) * (k * (y - a) * (b - y))) :
    (b - a) * (e₂ - e₁) = (b - a) * (g (x + 2) - 2 * g (x + 1) + g x + 2 * k) := by
  have h := profile_second_difference a b g E x e₁ e₂ h1 h2
  rw [hp, hp, hp] at h
  linear_combination h

end Profile

end QOU.Nuclear.ClosureCurveShellProfile
