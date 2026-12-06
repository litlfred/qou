import QOU.Core.KashaevLevelProduct
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The algebraic part of `FiveTwoHornSplit`

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.FiveTwoHornSplit`** (archimedean
rewrite, owner ruling 2026-12-06, issue #12311). Everything here is about an abstract factor
sequence `s : ℕ → ℝ` (in the module `s j = 2 sin(jπ/N)`): the reflection law for its partial
products from a symmetry and an endpoint value, the root of an endpoint square, the passage from
a square inequality to the inequality, and the reflected amplitude. The module supplies the
symmetry (`Real.sin_pi_sub`) and the endpoint (`kashaevProd_endpoint`) and states no copy.
-/

namespace QOU.Core.FiveTwoHornAlgebra

open Finset
open QOU.Core.KashaevLevelProduct

/-- **Reflection of partial products.** If `s (N − j) = s j` for `1 ≤ j < N` and the full product
of `s 1 … s (N−1)` is `N`, then `P_i · P_{N−1−i} = N` for `i < N`. -/
theorem prod_reflect (s : ℕ → ℝ) {N : ℕ} (hN : N ≠ 0)
    (hsym : ∀ j, 1 ≤ j → j < N → s (N - j) = s j)
    (hend : ∏ j ∈ Icc 1 (N - 1), s j = N) {i : ℕ} (hi : i < N) :
    (∏ j ∈ Icc 1 i, s j) * (∏ j ∈ Icc 1 (N - 1 - i), s j) = N := by
  induction i with
  | zero => simpa using hend
  | succ i ih =>
    have ih := ih (by omega)
    have h1 : ∏ j ∈ Icc 1 (i + 1), s j = (∏ j ∈ Icc 1 i, s j) * s (i + 1) := by
      rw [Finset.prod_Icc_succ_top (by omega)]
    have h2 : ∏ j ∈ Icc 1 (N - 1 - i), s j
        = (∏ j ∈ Icc 1 (N - 1 - (i + 1)), s j) * s (N - 1 - i) := by
      rw [show N - 1 - i = (N - 1 - (i + 1)) + 1 by omega, Finset.prod_Icc_succ_top (by omega)]
    have hs : s (N - 1 - i) = s (i + 1) := by
      have := hsym (i + 1) (by omega) (by omega)
      rwa [show N - (i + 1) = N - 1 - i by omega] at this
    rw [h2, hs] at ih
    rw [h1]; linarith

/-- **The down–up–down argmin.** Same hypotheses as `levelProd_le_argmax`; the level `n₁`
(the end of the falling run) is the minimum: `g_{n₁} ≤ g_k` for every `k < N`. -/
theorem levelProd_argmin_le {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {y : ℕ → K} (hy : ∀ j, 0 ≤ y j) {N n₁ kstar : ℕ}
    (hsmall : ∀ j, 1 ≤ j → j ≤ n₁ → y j ≤ 1)
    (hrise : ∀ j, n₁ < j → j ≤ kstar → 1 ≤ y j)
    (hfall : ∀ j, kstar < j → j < N → y j ≤ 1)
    (hend : 1 ≤ levelProd y (N - 1)) (hkstar : kstar < N) {k : ℕ} (hk : k < N) :
    levelProd y n₁ ≤ levelProd y k := by
  have hn1 : levelProd y n₁ ≤ 1 := by
    have h0 := levelProd_le_of_falling hy (Nat.zero_le n₁) fun j hj1 hj2 => hsmall j hj1 hj2
    rwa [levelProd_zero] at h0
  rcases le_or_gt k n₁ with hlow | hlow
  · exact levelProd_le_of_falling hy hlow fun j hj1 hj2 => hsmall j (by omega) hj2
  · rcases le_or_gt k kstar with hmid | hhigh
    · exact levelProd_le_of_rising hy (le_of_lt hlow) fun j hj1 hj2 => hrise j hj1 (by omega)
    · exact hn1.trans (hend.trans (levelProd_le_of_falling hy (by omega : k ≤ N - 1)
        fun j hj1 hj2 => hfall j (by omega) (by omega)))

/-- A positive number whose square is `N²` is `N`. -/
theorem eq_of_sq_eq {x N : ℝ} (hx : 0 < x) (hN : 0 ≤ N) (h : x ^ 2 = N ^ 2) : x = N := by
  nlinarith [sq_nonneg (x - N), sq_nonneg (x + N)]

/-- Inequality of positive numbers from the inequality of their squares. -/
theorem le_of_sq_le {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h : a ^ 2 ≤ b ^ 2) : a ≤ b :=
  (pow_le_pow_iff_left₀ ha.le hb.le (by norm_num : (2 : ℕ) ≠ 0)).mp h

/-- The reflected amplitude: if `Sᵢ·Rᵢ = N` and `Sⱼ·Rⱼ = N`, then
`N²/(Sᵢ Sⱼ²) = Rᵢ Rⱼ² / N`. -/
theorem amp_reflect {N Si Sj Ri Rj : ℝ} (hN : N ≠ 0) (hSi : Si ≠ 0) (hSj : Sj ≠ 0)
    (hi : Si * Ri = N) (hj : Sj * Rj = N) :
    N ^ 2 / (Si * Sj ^ 2) = Ri * Rj ^ 2 / N := by
  have ei : Ri = N / Si := by rw [eq_div_iff hSi, ← hi]; ring
  have ej : Rj = N / Sj := by rw [eq_div_iff hSj, ← hj]; ring
  rw [ei, ej]; field_simp

end QOU.Core.FiveTwoHornAlgebra
