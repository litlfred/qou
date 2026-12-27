import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# What the energy rule for nucleons says about mesons

The rule: a word that is one piece has the energy `f n = q^(n+1) + q^(-n-1) - q - q⁻¹`, where `n / 2` is
its total isospin. It was adopted for nucleons that touch. This file applies it to a quark and an
antiquark. No measured value appears here. Write `d = q + q⁻¹`.

* `f_zero`, `f_one`, `f_two`: `0`, `(d - 2)(d + 1)` and `d (d - 2)(d + 2)`.
* `order`, `half_below_one`: isospin 0 lies below isospin 1/2, and that lies below isospin 1, with
  `8 f 1 < 3 f 2`. If the strange quark has isospin 0, the kaon (1/2) lies below the pion (1). If it is
  the lower weight of `V`, as in the definition of the strange quark, both have isospin 1 and the
  same energy.
* `twist_trace_gt`: the eigenvalues of `g` full twists are `q^(2g)` and `q^(-2g)`, with sum above 2.
  So the word, read as a clock, has no frequency for `g ≥ 1`.

* `gap_pair`, `gap_first_order`: the gap forced by the quantum pressure on a strand `X` is
  `dim_q X - dim X` (`prop:aether-shunt-forced`). For a pair it is the sum of the two gaps, each
  times the dimension of the other strand, plus their product. The gap is a square mass
  (`gap_square`), so it adds in the square at first order.
* `gap_generation`: two strands with the same gap and dimension give the same pair gap.
* `gap_at_one`: at `q = 1` every gap is `0`, and `pion_gap`: for every `q` the gap of isospin 1 is
  `d + 2` times the gap of isospin 1/2. So the limit `q → 1` does not single out the pion.

* `nucleon_clock_below`: read as a clock, the photon letter gives a wave of square mass `h²`, and the
  nucleon word an angle with `(2 sin (W/2))² = h⁴ (h² + 3)`. The nucleon lies below the wave while
  `h² (h² + 3) < 1`, so near `q = 1`.

That the rule, or the gap, is the mass of a meson is an assumption of this file.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.MesonIsospinEnergy

/-- The energy of one piece of isospin `n / 2`, with `p = q⁻¹`. -/
def f {R : Type*} [CommRing R] (q p : R) (n : ℕ) : R := q ^ (n + 1) + p ^ (n + 1) - q - p

section Ring

variable {R : Type*} [CommRing R] {q p : R}

theorem f_zero : f q p 0 = 0 := by unfold f; ring

theorem f_one (h : q * p = 1) : f q p 1 = (q + p - 2) * (q + p + 1) := by
  unfold f; linear_combination (-2) * h

theorem f_two (h : q * p = 1) : f q p 2 = (q + p) * (q + p - 2) * (q + p + 2) := by
  unfold f; linear_combination (-3) * (q + p) * h

end Ring

section Gap

variable {R : Type*} [CommRing R]

/-- The gap forced on a strand of quantum dimension `d` and dimension `n`. -/
def gap (d n : R) : R := d - n

/-- **Gaps of two strands add, up to their product.** -/
theorem gap_pair (dX dY nX nY : R) :
    gap (dX * dY) (nX * nY) = nY * gap dX nX + nX * gap dY nY + gap dX nX * gap dY nY := by
  unfold gap; ring

/-- With gaps `s x` and `s y`, the pair gap is additive modulo `s²`. -/
theorem gap_first_order (s x y nX nY : R) :
    gap ((nX + s * x) * (nY + s * y)) (nX * nY) = s * (nY * x + nX * y) + s ^ 2 * (x * y) := by
  unfold gap; ring

/-- **Exchanging a strand for one with another gap** changes the pair gap by the change times the
quantum dimension of the partner. It is `0` for the strange and the down strand of the paper. -/
theorem gap_generation (dX dX' dY n nY : R) :
    gap (dX' * dY) (n * nY) - gap (dX * dY) (n * nY) = (gap dX' n - gap dX n) * dY := by
  unfold gap; ring

/-- Isospin 1/2 with `r² = q`, and isospin 1: the gaps are squares. -/
theorem gap_square {q p r t : R} (h : q * p = 1) (hr : r * t = 1) :
    gap (r ^ 2 + t ^ 2) 2 = (r - t) ^ 2 ∧ gap (q ^ 2 + 1 + p ^ 2) 3 = (q - p) ^ 2 := by
  unfold gap
  exact ⟨by linear_combination 2 * hr, by linear_combination 2 * h⟩

theorem gap_at_one : gap (1 + 1 : R) 2 = 0 ∧ gap (1 ^ 2 + 1 + 1 ^ 2 : R) 3 = 0 := by
  unfold gap; constructor <;> ring

/-- **The gap of isospin 1 is `d + 2` times that of isospin 1/2.** -/
theorem pion_gap {q p : R} (h : q * p = 1) :
    gap (q ^ 2 + 1 + p ^ 2) 3 = (q + p + 2) * gap (q + p) 2 := by
  unfold gap; linear_combination (-2) * h

end Gap

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q p : K}

theorem two_lt_add (h : q * p = 1) (hq : 0 < q) (h1 : q ≠ 1) : 2 < q + p := by
  have hp : 0 < p := by
    by_contra hn
    have : q * p ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le (not_lt.1 hn)
    linarith
  have hs : 0 < (q - 1) ^ 2 := by
    have : q - 1 ≠ 0 := sub_ne_zero.2 h1
    positivity
  have e : p * (q - 1) ^ 2 = q + p - 2 := by linear_combination (q - 2) * h
  have := mul_pos hp hs
  linarith

/-- **Isospin 1/2 lies below three eighths of isospin 1.** -/
theorem half_below_one (h : q * p = 1) (hq : 0 < q) (h1 : q ≠ 1) :
    8 * f q p 1 < 3 * f q p 2 := by
  have hd := two_lt_add h hq h1
  rw [f_one h, f_two h]
  have h2 : 0 < (q + p - 2) * (q + p - 2) * (3 * (q + p) + 4) := by
    have a : 0 < q + p - 2 := by linarith
    have b : 0 < 3 * (q + p) + 4 := by linarith
    positivity
  linarith [show 3 * ((q + p) * (q + p - 2) * (q + p + 2)) - 8 * ((q + p - 2) * (q + p + 1)) =
    (q + p - 2) * (q + p - 2) * (3 * (q + p) + 4) by ring]

/-- **More isospin, more energy.** -/
theorem order (h : q * p = 1) (hq : 0 < q) (h1 : q ≠ 1) :
    f q p 0 < f q p 1 ∧ f q p 1 < f q p 2 := by
  have hd := two_lt_add h hq h1
  have h2 : 0 < f q p 1 := by
    rw [f_one h]
    exact mul_pos (by linarith) (by linarith)
  exact ⟨by rw [f_zero]; exact h2, by linarith [half_below_one h hq h1]⟩

/-- **Full twists have no frequency.** -/
theorem twist_trace_gt (h : q * p = 1) (hq : 0 < q) (h1 : q ≠ 1) {g : ℕ} (hg : g ≠ 0) :
    2 < q ^ (2 * g) + p ^ (2 * g) :=
  two_lt_add (by rw [← mul_pow, h, one_pow]) (by positivity)
    (by rwa [Ne, pow_eq_one_iff_of_nonneg hq.le (by omega)])

/-- **Near `q = 1` the nucleon's square frequency lies below that of the wave.** -/
theorem nucleon_clock_below {h : K} (h0 : h ≠ 0) (h1 : h ^ 2 * (h ^ 2 + 3) < 1) :
    h ^ 4 * (h ^ 2 + 3) < h ^ 2 := by
  have h2 : 0 < h ^ 2 := by positivity
  linarith [mul_lt_mul_of_pos_left h1 h2,
    show h ^ 2 * (h ^ 2 * (h ^ 2 + 3)) = h ^ 4 * (h ^ 2 + 3) by ring]

end Order

end QOU.EightfoldWay.MesonIsospinEnergy
