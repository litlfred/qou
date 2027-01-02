/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Cast.Order.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# One rule for all bonds counts proton-neutron pairs (bean qou-6ldx)

Strands have two isospin states. Each bond of a set of `m` pairs of strands costs `k` and gains `g` times the value of
`1 - P` on it, and `p` strands have the rarer isospin state. The value `v` of all bonds together is at most `2 m`, since each is at
most `2`, and at most `m + p`, which is the theorem of Bakshi, Basu, Kothari and Li on token graphs (arXiv:2605.14994, Theorem 1.2).
Both are hypotheses here.

* `energy_ge`: for `g ≤ k ≤ 2 g` the energy `k m - g v` is at least `-p (2 g - k)`.
* `rare_strands`: a nucleus of `Z` protons and `N` neutrons has `Z + N + min Z N` strands of the rarer state.
* `binding_le`: so it gains at most `min Z N` times `2 g - k` against separate nucleons with one pair each.
* `no_saturation`: for `k < g`, a value `v = m + p` gives an energy that falls with each further bond.
-/

namespace QOU.Nuclear.BondsCountPairs

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem energy_ge {g k m p v : R} (hg : 0 ≤ g) (h1 : g ≤ k) (h2 : k ≤ 2 * g) (hm : v ≤ 2 * m) (hp : v ≤ m + p) :
    -(p * (2 * g - k)) ≤ k * m - g * v := by
  rcases le_total p m with h | h
  · nlinarith [mul_le_mul_of_nonneg_left hp hg, mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr h)]
  · nlinarith [mul_le_mul_of_nonneg_left hm hg, mul_nonneg (sub_nonneg.mpr h2) (sub_nonneg.mpr h)]

/-- A proton has two strands of one state and one of the other, a neutron the reverse. -/
theorem rare_strands (Z N : ℕ) : min (2 * Z + N) (Z + 2 * N) = Z + N + min Z N := by omega

theorem binding_le {g k m v : R} {Z N : ℕ} (hg : 0 ≤ g) (h1 : g ≤ k) (h2 : k ≤ 2 * g) (hm : v ≤ 2 * m)
    (hp : v ≤ m + (min (2 * Z + N) (Z + 2 * N) : ℕ)) :
    -(((Z + N : ℕ) : R) * (2 * g - k)) - (k * m - g * v) ≤ (min Z N : ℕ) * (2 * g - k) := by
  have h := energy_ge hg h1 h2 hm hp
  rw [rare_strands, Nat.cast_add (Z + N)] at h
  linarith [add_mul ((Z + N : ℕ) : R) ((min Z N : ℕ) : R) (2 * g - k)]

theorem no_saturation {g k m m' p : R} (h : k < g) (hm : m < m') :
    k * m' - g * (m' + p) < k * m - g * (m + p) := by
  nlinarith [mul_pos (sub_pos.mpr h) (sub_pos.mpr hm)]

end QOU.Nuclear.BondsCountPairs
