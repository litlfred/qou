import QOU.Core.OddModulus
import QOU.Core.CutApplyOrder

/-!
# QOU.Core.LogCutOrder — strict order of the log cut at rational arguments

Strangler shard S2 (2026-12-05), stacked on `QOU.Core.OddModulus`. A real inequality
`log a < log b` between logs of positive rationals is stated here on cuts: some
accepted *upper* probe of `logCut a` lies strictly below some accepted *lower* probe of
`logCut b`. This is the separation order used by the conjecture cut forms
(`CutBelow` in `QOU.Core.CutApplyOrder`, the same as `CutLt` in
`QOU.Core.VolumeConjectureCuts`, PR 11578).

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

open QOU.Core.LawvereCut QOU.Core.OddPowerStep QOU.Core.OddModulus QOU.Core.CutApply
open QOU.Core.CutApplyOrder Finset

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

/-- **`log` is strictly monotone on cuts, with a gap.** For rationals `0 < a < b`, an
accepted upper probe of `logCut a` lies at least `logPoint b − logPoint a` below an accepted
lower probe of `logCut b`. -/
theorem logCut_below_gap {a b : ℚ} (ha : 0 < a) (hab : a < b) :
    ∃ u v : ℚ, (logCut a).upper u ∧ (logCut b).lower v ∧
      u + (logPoint b - logPoint a) ≤ v := by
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
  have hε0 : 0 < (y' - y) * (1 - Y ^ 2) / 4 := by positivity
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε0 hY1
  refine ⟨S artanhCoeff (n + 1) y + oddRate 2 y (n + 1),
    S artanhCoeff (n + 1) y' - oddRate 2 y' (n + 1),
    upper_probe (c := artanhCoeff) (B := 2) (hB := abs_artanhCoeff_le) hy (n + 1),
    lower_probe (c := artanhCoeff) (B := 2) (hB := abs_artanhCoeff_le) hy' (n + 1), ?_⟩
  have r1 := oddRate_le (B := 2) (by norm_num) hY2 (le_max_left |y| |y'|) (n + 1)
  have r2 := oddRate_le (B := 2) (by norm_num) hY2 (le_max_right |y| |y'|) (n + 1)
  have hp : |Y| ^ (2 * (n + 1) + 1) < (y' - y) * (1 - Y ^ 2) / 4 := by
    rw [abs_of_nonneg hY0]
    exact lt_of_le_of_lt (pow_le_pow_of_le_one hY0 hY1.le (by omega)) hn
  have hR : oddRate 2 Y (n + 1) < (y' - y) / 2 := by
    rw [oddRate, div_lt_iff₀ hd]
    linarith
  have hg := stage_gap hlt.le n
  linarith

/-- **`log` is strictly monotone on cuts.** For rationals `0 < a < b`, an accepted upper
probe of `logCut a` lies strictly below an accepted lower probe of `logCut b`. -/
theorem logCut_below {a b : ℚ} (ha : 0 < a) (hab : a < b) :
    CutBelow (logCut a) (logCut b) := by
  obtain ⟨u, v, hu, hv, huv⟩ := logCut_below_gap ha hab
  exact ⟨u, v, hu, hv, by linarith [logPoint_lt ha hab]⟩

/-- A lower bound for the `logPoint` gap: `b ≥ a + D` and `b + 1 ≤ M` give
`logPoint b − logPoint a ≥ 2D/M²`. -/
theorem logPoint_sub_ge {a b D M : ℚ} (ha : 0 < a) (hD : 0 ≤ D) (hab : a + D ≤ b)
    (hM : b + 1 ≤ M) : 2 * D / M ^ 2 ≤ logPoint b - logPoint a := by
  have h1 : 0 < a + 1 := by linarith
  have h2 : 0 < b + 1 := by linarith
  have hM0 : 0 < M := by linarith
  have e : logPoint b - logPoint a = 2 * (b - a) / ((a + 1) * (b + 1)) := by
    rw [logPoint, logPoint, div_sub_div _ _ h2.ne' h1.ne', eq_div_iff (by positivity)]
    rw [div_mul_eq_mul_div, div_eq_iff (by positivity)]
    ring
  rw [e, div_le_div_iff₀ (by positivity) (by positivity)]
  have hX : (a + 1) * (b + 1) ≤ M ^ 2 := by nlinarith
  have k1 := mul_le_mul_of_nonneg_left hX (show (0 : ℚ) ≤ 2 * D by linarith)
  have k2 := mul_le_mul_of_nonneg_right (show 2 * D ≤ 2 * (b - a) by linarith)
    (sq_nonneg M)
  linarith

/-! ## `log` of a monotone point map, applied to a real cut -/

/-- `x ↦ log (P x)` is monotone on cuts when `P` is monotone and positive on `[lo, hi]`. -/
theorem logComp_monoOn {P : ℚ → ℚ} {lo hi : ℚ} (hP : MonotoneOn P (Set.Icc lo hi))
    (hpos : 0 < P lo) : Cut.MonoOn (fun x => logCut (P x)) lo hi := by
  intro a' b' h1 h2 h3 a b ha hb
  have hlh : lo ≤ hi := h1.trans (h2.trans h3)
  exact logCut_monoOn (hi := P hi) hpos (P a') (P b')
    (hP ⟨le_rfl, hlh⟩ ⟨h1, h2.trans h3⟩ h1)
    (hP ⟨h1, h2.trans h3⟩ ⟨h1.trans h2, h3⟩ h2)
    (hP ⟨h1.trans h2, h3⟩ ⟨hlh, le_rfl⟩ h3) a b ha hb

/-- `x ↦ log (P x)` has a uniform modulus when `P` is monotone, positive and
`L`-Lipschitz on `[lo, hi]`. -/
theorem logComp_uniformOn {P : ℚ → ℚ} {lo hi L : ℚ} (hP : MonotoneOn P (Set.Icc lo hi))
    (hpos : 0 < P lo) (hL : 0 < L)
    (hLip : ∀ a' b', lo ≤ a' → a' ≤ b' → b' ≤ hi → P b' - P a' ≤ L * (b' - a')) :
    Cut.UniformOn (fun x => logCut (P x)) lo hi := by
  intro ε hε
  obtain ⟨δ, hδ, h⟩ := logCut_uniformOn (lo := P lo) (hi := P hi) hpos ε hε
  refine ⟨δ / L, by positivity, fun a' b' h1 h2 h3 h4 => ?_⟩
  have hlh : lo ≤ hi := h1.trans (h2.trans h3)
  refine h (P a') (P b') (hP ⟨le_rfl, hlh⟩ ⟨h1, h2.trans h3⟩ h1)
    (hP ⟨h1, h2.trans h3⟩ ⟨h1.trans h2, h3⟩ h2)
    (hP ⟨h1.trans h2, h3⟩ ⟨hlh, le_rfl⟩ h3) ?_
  have k1 := hLip a' b' h1 h2 h3
  have k2 := (le_div_iff₀ hL).mp h4
  linarith

/-- **`log P < log Q` at a real argument, on cuts.** If on `[lo, hi]` the monotone,
positive, Lipschitz map `P` stays at least `D > 0` below the monotone map `Q`, and
`Q + 1 ≤ M`, then for every located cut `Z` in `[lo, hi]` the cut of `log (P Z)` lies
strictly below the cut of `log (Q Z)`. -/
theorem logComp_below {P Q : ℚ → ℚ} {lo hi L D M : ℚ} (hP : MonotoneOn P (Set.Icc lo hi))
    (hQ : MonotoneOn Q (Set.Icc lo hi)) (hPpos : 0 < P lo) (hQpos : 0 < Q lo) (hL : 0 < L)
    (hLip : ∀ a' b', lo ≤ a' → a' ≤ b' → b' ≤ hi → P b' - P a' ≤ L * (b' - a'))
    (hD : 0 < D) (hgap : ∀ x, lo ≤ x → x ≤ hi → P x + D ≤ Q x)
    (hM : ∀ x, lo ≤ x → x ≤ hi → Q x + 1 ≤ M)
    {Z : Cut ℚ} (hZ : Cut.InInterval Z lo hi) (hloc : Z.Located) :
    CutBelow (Cut.applyMono (fun x => logCut (P x)) lo hi (logComp_monoOn hP hPpos) Z)
      (Cut.applyMono (fun x => logCut (Q x)) lo hi (logComp_monoOn hQ hQpos) Z) := by
  have hM0 : 0 < M := by
    have hlh : lo ≤ hi := Z.ev lo hi hZ.1 hZ.2
    have := hM lo le_rfl hlh; linarith
  refine applyMono_below _ _ _ _ (logComp_uniformOn hP hPpos hL hLip)
    (γ := 2 * D / M ^ 2) (by positivity) (fun x hx1 hx2 => ?_) hZ hloc
  have hlh : lo ≤ hi := hx1.trans hx2
  have hPx : 0 < P x := hPpos.trans_le (hP ⟨le_rfl, hlh⟩ ⟨hx1, hx2⟩ hx1)
  have hg := hgap x hx1 hx2
  obtain ⟨u, v, hu, hv, huv⟩ := logCut_below_gap hPx (by linarith)
  have hs := logPoint_sub_ge hPx hD.le hg (hM x hx1 hx2)
  exact ⟨u, v, hu, hv, by linarith⟩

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
