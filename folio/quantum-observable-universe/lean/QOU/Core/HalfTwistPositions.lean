import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Positions of the points during a half-twist (algebraic part)

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

Start from the configuration `0, 1, …, n − 1` in `ℂ` and a parameter `u ∈ ℂ`. The points `i` and
`i' = i + 1` move to `i + u` and `i' − u`; the others stay (`twistPos`). At `u = (1 − e^{iπt})/2`
this is the counterclockwise half-twist exchanging `i` and `i'` (the loop is built in
`QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.HalfTwist`). This file keeps the algebra:

* `twistPos_sub`: the difference of two positions is `(j − k) + (sⱼ − sₖ) u`, `s = (1, −1, 0)`.
* `twistPos_swap`: the swapped pair differs by `±(1 − 2u)`.
* `twistPos_re_mul_pos`: for any other pair, `(j − k) · Re(pos j − pos k) > 0` whenever
  `0 ≤ Re u ≤ 1`: the difference stays in the open half plane of its initial value.
* `twistPos_injective`: if moreover `u ≠ 1/2` (`2u ≠ 1`), the positions are distinct.

Commutative-ring statements over `ℂ` and `ℝ`; no analysis.
-/

namespace QOU.Core.HalfTwistPositions

variable {n : ℕ} (i i' : Fin n)

/-- The sign with which point `j` moves: `1` for `i`, `−1` for `i'`, `0` otherwise. -/
def twistSign (j : Fin n) : ℤ := if j = i then 1 else if j = i' then -1 else 0

/-- The position of point `j` at parameter `u`. -/
def twistPos (u : ℂ) (j : Fin n) : ℂ := ((j : ℕ) : ℂ) + (twistSign i i' j : ℂ) * u

theorem twistPos_sub (u : ℂ) (j k : Fin n) :
    twistPos i i' u j - twistPos i i' u k =
      (((j : ℤ) - k : ℤ) : ℂ) + ((twistSign i i' j - twistSign i i' k : ℤ) : ℂ) * u := by
  unfold twistPos; push_cast; ring

theorem twistPos_swap (hi : (i' : ℕ) = i + 1) (u : ℂ) :
    twistPos i i' u i - twistPos i i' u i' = -(1 - 2 * u) ∧
    twistPos i i' u i' - twistPos i i' u i = 1 - 2 * u := by
  have hii : i ≠ i' := by intro h; rw [h] at hi; omega
  rw [twistPos_sub, twistPos_sub]
  simp only [twistSign, if_neg hii.symm, if_true]
  constructor <;> push_cast <;> rw [hi] <;> push_cast <;> ring

/-- An integer inequality: `z (z + d r) > 0` for `z ≠ 0`, `d ∈ {0, ±1}`, `0 ≤ r ≤ 1`, unless
`z = ±1` and `d = ∓1`. -/
theorem int_mul_add_pos (z : ℤ) (hz : z ≠ 0) (d : ℤ) (hd : d = 0 ∨ d = 1 ∨ d = -1)
    (hbad : ¬ (z = 1 ∧ d = -1)) (hbad' : ¬ (z = -1 ∧ d = 1)) (r : ℝ) (hr : 0 ≤ r ∧ r ≤ 1) :
    0 < (z : ℝ) * (z + d * r) := by
  rcases hd with rfl | rfl | rfl
  · simp only [Int.cast_zero, zero_mul, add_zero]
    exact mul_self_pos.2 (by exact_mod_cast hz)
  · have hz1 : z ≠ -1 := fun h => hbad' ⟨h, rfl⟩
    rcases lt_or_gt_of_ne hz with h | h
    · have h2 : (z : ℝ) ≤ -2 := by exact_mod_cast (show z ≤ -2 by omega)
      push_cast; nlinarith
    · have h1 : (1 : ℝ) ≤ z := by exact_mod_cast h
      push_cast; nlinarith
  · have hz1 : z ≠ 1 := fun h => hbad ⟨h, rfl⟩
    rcases lt_or_gt_of_ne hz with h | h
    · have h1 : (z : ℝ) ≤ -1 := by exact_mod_cast (show z ≤ -1 by omega)
      push_cast; nlinarith
    · have h2 : (2 : ℝ) ≤ z := by exact_mod_cast (show 2 ≤ z by omega)
      push_cast; nlinarith

/-- Away from the swapped pair, a difference stays in the open half plane of its start. -/
theorem twistPos_re_mul_pos (hi : (i' : ℕ) = i + 1) {j k : Fin n} (hjk : j ≠ k)
    (hs : ¬ ((j = i ∧ k = i') ∨ (j = i' ∧ k = i))) (u : ℂ) (hu : 0 ≤ u.re ∧ u.re ≤ 1) :
    0 < (((j : ℤ) - k : ℤ) : ℝ) * (twistPos i i' u j - twistPos i i' u k).re := by
  have hz : ((j : ℤ) - k : ℤ) ≠ 0 := by
    intro h; apply hjk; ext; omega
  have hii : i ≠ i' := by intro h; rw [h] at hi; omega
  have hii' : i' ≠ i := hii.symm
  rw [twistPos_sub]
  have hre : ((((j : ℤ) - k : ℤ) : ℂ) + ((twistSign i i' j - twistSign i i' k : ℤ) : ℂ) * u).re =
      (((j : ℤ) - k : ℤ) : ℝ) + ((twistSign i i' j - twistSign i i' k : ℤ) : ℝ) * u.re := by
    simp
  rw [hre]
  rcases (show j = i ∨ j = i' ∨ (j ≠ i ∧ j ≠ i') by tauto) with hj | hj | ⟨hj1, hj2⟩ <;>
  rcases (show k = i ∨ k = i' ∨ (k ≠ i ∧ k ≠ i') by tauto) with hk | hk | ⟨hk1, hk2⟩
  all_goals first | (exfalso; apply hjk; simp_all; done) | (exfalso; apply hs; tauto) | skip
  all_goals
    refine int_mul_add_pos _ hz _ ?_ ?_ ?_ _ hu <;>
    simp only [twistSign, *, if_true, if_false] <;> norm_num <;>
    (try simp only [Fin.ext_iff] at *) <;> omega

/-- For `0 ≤ Re u ≤ 1` and `2u ≠ 1` the `n` positions are distinct. -/
theorem twistPos_injective (hi : (i' : ℕ) = i + 1) (u : ℂ) (hu : 0 ≤ u.re ∧ u.re ≤ 1)
    (hu' : 1 - 2 * u ≠ 0) : Function.Injective (twistPos i i' u) := by
  intro j k h
  by_contra hjk
  by_cases hs : (j = i ∧ k = i') ∨ (j = i' ∧ k = i)
  · rcases hs with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · have := (twistPos_swap j k hi u).1
      rw [h, sub_self] at this
      exact hu' (neg_eq_zero.mp this.symm)
    · have := (twistPos_swap k j hi u).2
      rw [h, sub_self] at this
      exact hu' this.symm
  · have := twistPos_re_mul_pos i i' hi hjk hs u hu
    rw [h, sub_self, Complex.zero_re, mul_zero] at this
    exact lt_irrefl _ this

end QOU.Core.HalfTwistPositions
