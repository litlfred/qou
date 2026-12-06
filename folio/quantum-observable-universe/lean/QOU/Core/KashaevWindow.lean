import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Nat.Find
import Mathlib.Tactic

/-!
# QOU.Core.KashaevWindow — the Kashaev window `W = ⌊N^{5/8}⌋` as an exact natural number

Owner ruling 2026-12-06: archimedean statements are real debt. In
`QOU.Transcendental.BraidKnotOctonion.KashaevConstant` the window half-width was defined as
`⌊N^{5/8}⌋₊` with real `rpow`. It is the integer part of the real `8`-th root of `N⁵`, so it is
determined exactly over `ℕ`:

  `kashaevWindow N` = the largest `W ≤ N` with `W⁸ ≤ N⁵`.

* `kashaevWindow_pow_le`: `W⁸ ≤ N⁵`.
* `lt_kashaevWindow_succ_pow`: `N⁵ < (W+1)⁸`.
* `kashaevWindow_div_pow_le`: over an ordered field, `(W/N)⁸ ≤ 1/N³` for `N > 0`.

No `sorry`, no axiom, no empirical input.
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

section
variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

theorem kashaevWindow_div_pow_le {N : ℕ} (hN : 0 < N) :
    ((kashaevWindow N : R) / N) ^ 8 ≤ 1 / (N : R) ^ 3 := by
  have hNR : (0 : R) < N := by exact_mod_cast hN
  have h : ((kashaevWindow N ^ 8 : ℕ) : R) ≤ ((N ^ 5 : ℕ) : R) := by
    exact_mod_cast kashaevWindow_pow_le N
  push_cast at h
  rw [div_pow, div_le_div_iff₀ (pow_pos hNR 8) (pow_pos hNR 3)]
  have h8 : (N : R) ^ 8 = (N : R) ^ 5 * (N : R) ^ 3 := by ring
  rw [h8, one_mul]
  exact mul_le_mul_of_nonneg_right h (pow_pos hNR 3).le
end

end QOU.Core
