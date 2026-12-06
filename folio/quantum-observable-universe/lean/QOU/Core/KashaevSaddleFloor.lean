import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# QOU.Core.KashaevSaddleFloor — the saddle index `⌊5N/6⌋` is within `1/N` of `5/6`

Algebraic lemmas extracted from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant`
(per-theorem strangler; owner ruling 2026-12-06, archimedean debt is real debt).
There `saddleAngle_sub_le` was stated for `saddleAngle N = ⌊5N/6⌋·π/N` and proved over `ℝ`;
the content is an exact rational floor bound, scaled by any `p ≥ 0` (take `p = π`).

* `saddleFloor_mul_sub_le`: over any ordered field, `|⌊5N/6⌋·p/N − 5p/6| ≤ p/N` for `p ≥ 0`.
* `tendsto_fiveSixths_atTop`: the index `N ↦ 5N/6` (natural division) tends to `∞`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core

section
variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Exact floor bound: `|⌊5N/6⌋·p/N − 5p/6| ≤ p/N` for `p ≥ 0`. -/
theorem saddleFloor_mul_sub_le {N : ℕ} (hN : 0 < N) {p : R} (hp : 0 ≤ p) :
    |((5 * N / 6 : ℕ) : R) * p / N - 5 * p / 6| ≤ p / N := by
  have hNR : (0 : R) < N := by exact_mod_cast hN
  have h1 : 6 * (5 * N / 6) ≤ 5 * N := Nat.mul_div_le (5 * N) 6
  have h2 : 5 * N < 6 * (5 * N / 6) + 6 := by omega
  have h1R : 6 * ((5 * N / 6 : ℕ) : R) ≤ 5 * N := by exact_mod_cast h1
  have h2R : 5 * (N : R) < 6 * ((5 * N / 6 : ℕ) : R) + 6 := by exact_mod_cast h2
  have key : ((5 * N / 6 : ℕ) : R) * p / N - 5 * p / 6
      = (6 * ((5 * N / 6 : ℕ) : R) - 5 * N) * p / (6 * N) := by
    field_simp
  rw [key, abs_le]
  have hd : (0 : R) < 6 * N := by positivity
  constructor
  · rw [le_div_iff₀ hd]
    have : -(p / N) * (6 * N) = -(6 * p) := by field_simp
    rw [this]
    nlinarith
  · rw [div_le_iff₀ hd]
    have : p / N * (6 * N) = 6 * p := by field_simp
    rw [this]
    nlinarith
end

open Filter in
/-- The index `N ↦ 5N/6` tends to `∞`. -/
theorem tendsto_fiveSixths_atTop : Tendsto (fun N : ℕ => 5 * N / 6) atTop atTop :=
  (Nat.tendsto_div_const_atTop (by norm_num)).comp
    (tendsto_id.const_mul_atTop' (by norm_num : 0 < 5))

end QOU.Core
