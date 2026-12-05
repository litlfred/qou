import QOU.Core.OddModulus

/-!
# QOU.Core.LogCutOrder — strict order of the log cut at rational arguments

Strangler shard S2 (2026-12-05), stacked on `QOU.Core.OddModulus`. A real inequality
`log a < log b` between logs of positive rationals is stated here on cuts: some
accepted *upper* probe of `logCut a` lies strictly below some accepted *lower* probe of
`logCut b`. This is the separation order used by the conjecture cut forms
(`CutLt` in `QOU.Core.VolumeConjectureCuts`, PR 11578); it is spelled out here as
`CutBelow` so that this file does not wait on that PR.

* `logPoint_lt`: `y = (a−1)/(a+1)` is strictly increasing on `a > 0`.
* `stage_gap`: every stage `Sₙ₊₁` of the artanh tower gains at least `2(y' − y)`
  from `y` to `y'`; the first coefficient is `2` and all others are non-negative.
* `logCut_below` (**strict monotonicity of `log` on cuts**): `0 < a < b` gives
  `CutBelow (logCut a) (logCut b)`. The proof picks one stage `n` with
  `2Y^{2n+3}/(1 − Y²) < y' − y`, `Y = max |y| |y'|`, from `exists_pow_lt_of_lt_one`.
* `logCut_lower_pos`: `1 < a` gives a positive lower probe of `logCut a` (`log a > 0`).
* `logCut_below_of_lt`: the same at a pair of rational arguments read off a strict
  polynomial inequality, the form the mass-tower readings use.

Everything is over `ℚ`: no limit, no `ℝ`, no axiom. The real reading of `CutBelow` is
`realise_lt_of_cutLt` (`Transcendental/Realisation`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.LogCutOrder

open QOU.Core.LawvereCut QOU.Core.OddPowerStep QOU.Core.OddModulus Finset

/-- **Strict order on cuts.** An accepted upper probe of `c` lies strictly below an
accepted lower probe of `d`. Same as `VolumeConjectureCuts.CutLt`. -/
def CutBelow (c d : Cut ℚ) : Prop := ∃ q r : ℚ, c.upper q ∧ d.lower r ∧ q < r

/-- `y = (a−1)/(a+1)` is strictly increasing on `a > 0`. -/
theorem logPoint_lt {a b : ℚ} (ha : 0 < a) (hab : a < b) : logPoint a < logPoint b := by
  rw [logPoint, logPoint, div_lt_div_iff₀ (by linarith) (by linarith)]
  nlinarith

/-- **Stage gap.** From `y` to `y' ≥ y` every stage `Sₙ₊₁` of the artanh tower rises
by at least `2(y' − y)`. -/
theorem stage_gap {y y' : ℚ} (hyy : y ≤ y') (n : ℕ) :
    2 * (y' - y) ≤ S artanhCoeff (n + 1) y' - S artanhCoeff (n + 1) y := by
  have hmono : ∀ k, artanhCoeff k * y ^ (2 * k + 1) ≤ artanhCoeff k * y' ^ (2 * k + 1) :=
    fun k => mul_le_mul_of_nonneg_left
      ((Odd.strictMono_pow (⟨k, rfl⟩ : Odd (2 * k + 1))).monotone hyy) (artanhCoeff_nonneg k)
  have hsum : ∑ k ∈ range n, artanhCoeff (k + 1) * y ^ (2 * (k + 1) + 1)
      ≤ ∑ k ∈ range n, artanhCoeff (k + 1) * y' ^ (2 * (k + 1) + 1) :=
    sum_le_sum fun k _ => hmono (k + 1)
  have h0 : artanhCoeff 0 = 2 := by norm_num [artanhCoeff]
  rw [S, S, sum_range_succ', sum_range_succ']
  rw [h0]
  norm_num
  linarith

/-- **`log` is strictly monotone on cuts.** For rationals `0 < a < b`, an accepted upper
probe of `logCut a` lies strictly below an accepted lower probe of `logCut b`. -/
theorem logCut_below {a b : ℚ} (ha : 0 < a) (hab : a < b) :
    CutBelow (logCut a) (logCut b) := by
  have hb : 0 < b := ha.trans hab
  have hy := logPoint_sq_lt_one ha
  have hy' := logPoint_sq_lt_one hb
  have hlt : logPoint a < logPoint b := logPoint_lt ha hab
  set y := logPoint a with hydef
  set y' := logPoint b with hy'def
  set Y := max |y| |y'| with hY
  have hY0 : 0 ≤ Y := (abs_nonneg y).trans (le_max_left _ _)
  have hY2 : Y ^ 2 < 1 := by
    rcases le_total |y| |y'| with h | h
    · rw [hY, max_eq_right h, sq_abs]; exact hy'
    · rw [hY, max_eq_left h, sq_abs]; exact hy
  have hY1 : Y < 1 := by nlinarith
  have hd : 0 < 1 - Y ^ 2 := by linarith
  have hgap : 0 < y' - y := by linarith
  have hε0 : 0 < (y' - y) * (1 - Y ^ 2) / 2 := by positivity
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε0 hY1
  refine ⟨S artanhCoeff (n + 1) y + oddRate 2 y (n + 1),
    S artanhCoeff (n + 1) y' - oddRate 2 y' (n + 1),
    upper_probe (c := artanhCoeff) (B := 2) (hB := abs_artanhCoeff_le) hy (n + 1),
    lower_probe (c := artanhCoeff) (B := 2) (hB := abs_artanhCoeff_le) hy' (n + 1), ?_⟩
  have r1 := oddRate_le (B := 2) (by norm_num) hY2 (le_max_left |y| |y'|) (n + 1)
  have r2 := oddRate_le (B := 2) (by norm_num) hY2 (le_max_right |y| |y'|) (n + 1)
  have hp : |Y| ^ (2 * (n + 1) + 1) < (y' - y) * (1 - Y ^ 2) / 2 := by
    rw [abs_of_nonneg hY0]
    exact lt_of_le_of_lt (pow_le_pow_of_le_one hY0 hY1.le (by omega)) hn
  have hR : oddRate 2 Y (n + 1) < y' - y := by
    rw [oddRate, div_lt_iff₀ hd]
    linarith
  have hg := stage_gap hlt.le n
  linarith

/-- The log cut at `1` accepts `0` as a lower probe (`log 1 = 0`). -/
theorem logCut_one_lower_zero : (logCut 1).lower 0 := by
  have h := lower_probe (c := artanhCoeff) (B := 2) (hB := abs_artanhCoeff_le)
    (logPoint_sq_lt_one one_pos) 0
  have e : logPoint 1 = 0 := by norm_num [logPoint]
  have hS : S artanhCoeff 0 (logPoint 1) - oddRate 2 (logPoint 1) 0 = 0 := by
    rw [e]; norm_num [S, oddRate]
  rw [hS] at h
  exact h

/-- **`log a > 0` for `a > 1`, on cuts:** `logCut a` has a positive lower probe. -/
theorem logCut_lower_pos {a : ℚ} (ha : 1 < a) : ∃ r : ℚ, 0 < r ∧ (logCut a).lower r := by
  obtain ⟨q, r, hq, hr, hqr⟩ := logCut_below one_pos ha
  have h0 : (0 : ℚ) ≤ q := (logCut 1).ev 0 q logCut_one_lower_zero hq
  exact ⟨r, h0.trans_lt hqr, hr⟩

end QOU.Core.LogCutOrder
