import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith

/-!
# QOU.Transcendental.Observations.DiophantineBirthdayTrajectory — the one archimedean step

Issue 12311 (strangler paydown, owner ruling 2026-12-06): the statements of the
birthday-trajectory development (`QOU.Observations.DiophantineBirthdayTrajectory`) are
algebraic and live outside this boundary.  What stays here is the single archimedean step
they share: **dyadic approximants that never stop are a Liouville-type approximation**.
Two analytic facts are used and both are named in the statement: the real power
`(b : ℝ) ^ (t : ℝ)` that `LiouvilleWith` is stated with, and the quantifier `∃ᶠ b in atTop`.

Human statement: *if for every `N` some `n ≥ N` has a numerator `m` with `x ≠ m/2ⁿ` and
`|x − m/2ⁿ| ≤ 1/(2ⁿ)ᵗ`, then `x` is approximable to order `t` in Mathlib's sense:
`∃ C, ∃ᶠ b in atTop, ∃ m, x ≠ m/b ∧ |x − m/b| < C / b^t` with `b^t` a real power.*

Archimedean step: T2 liouvilleWith_of_dyadic_runs

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.AppendixSurreals

open Filter

/-- **The one archimedean step.**  Unbounded dyadic approximants of quality `1/(2ⁿ)ᵗ`
give `∃ C, ∃ᶠ b in atTop, ∃ m, x ≠ m/b ∧ |x − m/b| < C / (b:ℝ)^(t:ℝ)`, i.e.
`LiouvilleWith t x` unfolded. -/
theorem liouvilleWith_of_dyadic_runs (x : ℝ) (t : ℕ)
    (h : ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ ∃ m : ℤ, x ≠ (m : ℝ) / (2 : ℝ) ^ n ∧
      |x - (m : ℝ) / (2 : ℝ) ^ n| ≤ 1 / ((2 : ℝ) ^ n) ^ t) :
    ∃ C : ℝ, ∃ᶠ b : ℕ in atTop, ∃ m : ℤ, x ≠ (m : ℝ) / b ∧
      |x - (m : ℝ) / b| < C / (b : ℝ) ^ (t : ℝ) := by
  refine ⟨2, Filter.frequently_atTop.mpr fun a => ?_⟩
  obtain ⟨n, hn, m, hne, hm⟩ := h a
  refine ⟨2 ^ n, le_trans hn (Nat.le_of_lt Nat.lt_two_pow_self), m, ?_, ?_⟩
  · simpa using hne
  · have hcast : ((2 ^ n : ℕ) : ℝ) = (2 : ℝ) ^ n := by push_cast; ring
    rw [hcast, Real.rpow_natCast]
    have hpos : (0 : ℝ) < ((2 : ℝ) ^ n) ^ t := by positivity
    calc |x - (m : ℝ) / (2 : ℝ) ^ n| ≤ 1 / ((2 : ℝ) ^ n) ^ t := hm
      _ < 2 / ((2 : ℝ) ^ n) ^ t := by
          rw [div_lt_div_iff_of_pos_right hpos]; norm_num

end QOU.AppendixSurreals
