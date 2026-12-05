import Mathlib.Tactic

/-!
# Peak indices of the sharp-band sums: `⌊(3N−1)/4⌋` and `⌊M/2⌋`

Moved out of `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` (`borPeak` and its
parity bounds) and `WhiteheadSharpBand` (`whPeak`, `peak_parity`) by the per-theorem strangler
(names and namespace unchanged): natural-number floor division and its real casts, no limit.
-/

set_option autoImplicit false

namespace QOU.Knot.FigureEightVolume

/-- The peak index `l₀ = ⌊(3N−1)/4⌋`. -/
def borPeak (N : ℕ) : ℕ := (3 * N - 1) / 4

theorem borPeak_eps {N : ℕ} (hN : 4 ≤ N) :
    0 ≤ (4 * (borPeak N : ℝ) + 4 - 3 * N) / 2 ∧ (4 * (borPeak N : ℝ) + 4 - 3 * N) / 2 ≤ 3 / 2 := by
  unfold borPeak
  have a : 3 * N - 4 ≤ 4 * ((3 * N - 1) / 4) := by omega
  have b : 4 * ((3 * N - 1) / 4) ≤ 3 * N - 1 := by omega
  have a' : (3 * (N : ℝ)) - 4 ≤ 4 * (((3 * N - 1) / 4 : ℕ) : ℝ) := by
    have : ((3 * N - 4 : ℕ) : ℝ) ≤ ((4 * ((3 * N - 1) / 4) : ℕ) : ℝ) := by exact_mod_cast a
    rw [Nat.cast_sub (by omega)] at this; push_cast at this; linarith
  have b' : 4 * (((3 * N - 1) / 4 : ℕ) : ℝ) ≤ 3 * (N : ℝ) - 1 := by
    have : ((4 * ((3 * N - 1) / 4) : ℕ) : ℝ) ≤ ((3 * N - 1 : ℕ) : ℝ) := by exact_mod_cast b
    rw [Nat.cast_sub (by omega)] at this; push_cast at this; linarith
  constructor <;> linarith

theorem borPeak_ge {N : ℕ} (hN : 4 ≤ N) : N ≤ 2 * borPeak N := by unfold borPeak; omega
theorem borPeak_lt {N : ℕ} (hN : 4 ≤ N) : borPeak N + 1 < N := by unfold borPeak; omega

/-- The peak index `k₀ = ⌊M/2⌋`. -/
def whPeak (M : ℕ) : ℕ := M / 2

/-- `2k₀ + 1 − M ∈ {0, 1}`. -/
theorem peak_parity (M : ℕ) :
    0 ≤ 2 * (whPeak M : ℝ) + 1 - M ∧ 2 * (whPeak M : ℝ) + 1 - M ≤ 1 := by
  unfold whPeak
  have h1 : M ≤ 2 * (M / 2) + 1 := by omega
  have h2 : 2 * (M / 2) ≤ M := by omega
  have h1' : (M : ℝ) ≤ 2 * ((M / 2 : ℕ) : ℝ) + 1 := by exact_mod_cast h1
  have h2' : 2 * ((M / 2 : ℕ) : ℝ) ≤ M := by exact_mod_cast h2
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
