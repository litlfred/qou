/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Group.Nat.Even
import Mathlib.Tactic

/-!
# The reading-3 binding cap is never reached by bond words at q = 1

Pure arithmetic (Mathlib only, no `ℝ`, no empirical input).

At `q = 1` a routing `σ` of `n` strands with cycle lengths `ℓ_i` has two-row characters
`χ_(n−k,k) = ψ_k − ψ_{k−1}`, where `ψ_k` is the coefficient of `t^k` in `Π(1 + t^{ℓ_i})`, and the trace
identity `Σ_k (n−2k+1) χ_(n−k,k) = 2^c`. The cap of `ReadingThreeTraceFloor` is reached exactly when every
non-trivial character vanishes, i.e. every coefficient of `Π(1 + t^{ℓ_i})` is `1`: every number `0..n` is
uniquely a sum of cycle lengths, which forces the lengths `1, 2, 4, …, 2^{k−1}` and `n + 1 = 2^k`
(checked for all `n ≤ 15` in `computations/probes/reading_three_cap_q1`). With `n = 3A` this needs
`3 ∣ 2^k − 1`, so `k` is even (`even_of_three_dvd`), and the merge count `n − k` is odd
(`odd_merges_at_cap`). Bond words merge an even number of times (`StrandRoutingMergeCount`,
`even_merges_of_vertex_word`), so no bond word reaches the cap at `q = 1`, for any `A`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ReadingThreeCapParity

/-- `3 ∣ 2^k - 1` forces `k` even. -/
theorem even_of_three_dvd (k : ℕ) (h : 3 ∣ 2 ^ k - 1) : Even k := by
  rcases Nat.even_or_odd k with he | ⟨j, rfl⟩
  · exact he
  · exfalso
    have h4 : 2 ^ (2 * j + 1) = 2 * 4 ^ j := by rw [pow_succ, pow_mul]; ring
    have hm : 4 ^ j % 3 = 1 := by rw [Nat.pow_mod]; simp
    have hp : 0 < 4 ^ j := by positivity
    rw [h4] at h
    omega

/-- **The q = 1 cap needs an odd merge count.** If a nucleus of `n = 3A ≥ 3` strands has
`n + 1 = 2^k`, the binary routing with `k` cycles merges `n - k` times, and that is odd. -/
theorem odd_merges_at_cap (A k : ℕ) (hA : 1 ≤ A) (h : 3 * A + 1 = 2 ^ k) : Odd (3 * A - k) := by
  have hk : Even k := even_of_three_dvd k ⟨A, by omega⟩
  have hlt : k < 2 ^ k := Nat.lt_two_pow_self
  have hk1 : k ≠ 0 := by rintro rfl; simp at h; omega
  have he : Even (2 ^ k) := (Nat.even_pow' hk1).mpr even_two
  obtain ⟨j, hj⟩ := hk
  obtain ⟨m, hm⟩ := he
  exact ⟨(3 * A - k) / 2, by omega⟩

end QOU.Nuclear.ReadingThreeCapParity
