import Mathlib.Data.Nat.Find
import Mathlib.Tactic.NormNum

/-!
# QOU.Core.KashaevWindow — the Kashaev window `W = ⌊N^{5/8}⌋` as an exact natural number

Owner ruling 2026-12-06: archimedean statements are real debt. In
`QOU.Transcendental.BraidKnotOctonion.KashaevConstant` the window half-width was defined as
`⌊N^{5/8}⌋₊` with real `rpow`. It is the integer part of the real `8`-th root of `N⁵`, so it is
determined exactly over `ℕ`:

  `kashaevWindow N` = the largest `W ≤ N` with `W⁸ ≤ N⁵`.

* `kashaevWindow_pow_le`: `W⁸ ≤ N⁵`.
* `lt_kashaevWindow_succ_pow`: `N⁵ < (W+1)⁸`.
* `kashaevWindow_pow_mul_le`: `W⁸·N³ ≤ N⁸` (the division-free form of `(W/N)⁸ ≤ 1/N³`).

All over `ℕ`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core

/-- The largest `W ≤ N` with `W⁸ ≤ N⁵` (so `W = ⌊N^{5/8}⌋`). -/
def kashaevWindow (N : ℕ) : ℕ := Nat.findGreatest (fun W => W ^ 8 ≤ N ^ 5) N

theorem kashaevWindow_pow_le (N : ℕ) : kashaevWindow N ^ 8 ≤ N ^ 5 :=
  Nat.findGreatest_spec (P := fun W => W ^ 8 ≤ N ^ 5) (Nat.zero_le N) (by simp)

theorem lt_kashaevWindow_succ_pow (N : ℕ) : N ^ 5 < (kashaevWindow N + 1) ^ 8 := by
  by_contra h
  push_neg at h
  have hle : kashaevWindow N + 1 ≤ N := by
    by_contra hlt
    push_neg at hlt
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp at h
    · have h1 : N ^ 8 < (kashaevWindow N + 1) ^ 8 :=
        Nat.pow_lt_pow_left (by omega) (by norm_num)
      have h2 : N ^ 5 ≤ N ^ 8 := Nat.pow_le_pow_right hN (by norm_num : 5 ≤ 8)
      omega
  exact Nat.findGreatest_is_greatest (Nat.lt_succ_self _) hle h |>.elim

theorem kashaevWindow_le (N : ℕ) : kashaevWindow N ≤ N := Nat.findGreatest_le N

/-- Division-free form of `(W/N)⁸ ≤ 1/N³`. -/
theorem kashaevWindow_pow_mul_le (N : ℕ) : kashaevWindow N ^ 8 * N ^ 3 ≤ N ^ 8 := by
  calc kashaevWindow N ^ 8 * N ^ 3 ≤ N ^ 5 * N ^ 3 :=
        Nat.mul_le_mul_right _ (kashaevWindow_pow_le N)
    _ = N ^ 8 := by rw [← pow_add]

end QOU.Core
