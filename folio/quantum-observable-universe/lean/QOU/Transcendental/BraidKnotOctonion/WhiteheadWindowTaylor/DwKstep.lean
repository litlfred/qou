import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.TaylorHalf

/-!
# `WhiteheadWindowTaylor`, step 14 of 16: `Dw_kstep`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T3 Dw_kstep
-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

/-- **`k`-step brick.** One step in `k` changes `D` by at most `ε = 2π/N + 40π²ρ²/N²`
on the window `|x|, |y| ≤ ρ − 1`, `24ρ ≤ N`. -/
theorem Dw_kstep {N n k : ℕ} {ρ : ℝ} (hN : 0 < N) (hρ : 24 * ρ ≤ N)
    (hx : |(n : ℝ) - N / 2| ≤ ρ - 1) (hy : |(k : ℝ) - N / 4| ≤ ρ - 1) :
    |Dw N n (k + 1) - Dw N n k| ≤ stepErr N ρ := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  set h : ℝ := π / N with hh
  have hhpos : 0 < h := by positivity
  have hNh : (N : ℝ) * h = π := by rw [hh]; field_simp
  have hρh := rho_h_le hN hρ
  rw [← hh] at hρh
  set x : ℝ := (n : ℝ) - N / 2 with hxdef
  set y : ℝ := (k : ℝ) - N / 4 with hydef
  obtain ⟨hx1, hx2⟩ := abs_le.mp hx
  obtain ⟨hy1, hy2⟩ := abs_le.mp hy
  have hρ1 : 1 ≤ ρ := by linarith
  -- grid validity
  have hvalid : k + 1 + n ≤ N - 1 := by
    have hr : ((k + 1 + n + 1 : ℕ) : ℝ) ≤ (N : ℝ) := by
      push_cast; nlinarith
    have : k + 1 + n + 1 ≤ N := by exact_mod_cast hr
    omega
  have hL1 := log_whiteheadTerm_Gs (N := N) (n := n) (k := k + 1) hvalid
  have hL0 := log_whiteheadTerm_Gs (N := N) (n := n) (k := k) (by omega)
  have hG1 : Gs N (k + 1 + n) = Gs N (k + n) + lg N ((k + n + 1 : ℕ) : ℝ) := by
    rw [show k + 1 + n = (k + n) + 1 by ring, Gs_succ]
  have hG2 := Gs_succ N k
  -- angles
  have hθ1 : ((k + 1 : ℕ) : ℝ) * h = π / 4 + (y + 1) * h := by
    push_cast; rw [hydef]; linear_combination hNh / 4
  have hθ3 : ((k + n + 1 : ℕ) : ℝ) * h = 3 * π / 4 + (x + y + 1) * h := by
    push_cast; rw [hydef, hxdef]; linear_combination 3 * hNh / 4
  have hb1 : |(y + 1) * h| ≤ π / 24 := by
    rw [abs_mul, abs_of_pos hhpos]
    have : |y + 1| ≤ ρ := by rw [abs_le]; constructor <;> linarith
    have := mul_le_mul_of_nonneg_right this hhpos.le
    linarith
  have hb3 : |(x + y + 1) * h| ≤ π / 12 := by
    rw [abs_mul, abs_of_pos hhpos]
    have : |x + y + 1| ≤ 2 * ρ := by rw [abs_le]; constructor <;> linarith
    have := mul_le_mul_of_nonneg_right this hhpos.le
    linarith
  obtain ⟨hb1a, hb1b⟩ := abs_le.mp hb1
  obtain ⟨hb3a, hb3b⟩ := abs_le.mp hb3
  have hT1 := taylor_quarter (N := N) (t := ((k + 1 : ℕ) : ℝ))
    (by rw [← hh, hθ1]; linarith) (by rw [← hh, hθ1]; linarith)
  have hT3 := taylor_three_quarter (N := N) (t := ((k + n + 1 : ℕ) : ℝ))
    (by rw [← hh, hθ3]; linarith) (by rw [← hh, hθ3]; linarith)
  rw [← hh, hθ1] at hT1
  rw [← hh, hθ3] at hT3
  set L := Real.log (2 * Real.sin (π / 4))
  set e1 := lg N ((k + 1 : ℕ) : ℝ) - L - (π / 4 + (y + 1) * h - π / 4) with he1
  set e3 := lg N ((k + n + 1 : ℕ) : ℝ) - L + (3 * π / 4 + (x + y + 1) * h - 3 * π / 4) with he3
  have hdiff : Dw N n (k + 1) - Dw N n k = -2 * h + 2 * e3 - 2 * e1 := by
    unfold Dw
    rw [hL1, hL0, hG1, hG2, ← hh]
    have hy1' : ((k + 1 : ℕ) : ℝ) - N / 4 = y + 1 := by push_cast; rw [hydef]; ring
    rw [hy1', ← hxdef, ← hydef]
    simp only [Qf, he1, he3]
    ring
  rw [hdiff]
  have hq1 : (π / 4 + (y + 1) * h - π / 4) ^ 2 ≤ ρ ^ 2 * h ^ 2 := by
    have : |y + 1| ≤ ρ := by rw [abs_le]; constructor <;> linarith
    have h2 : (y + 1) ^ 2 ≤ ρ ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) this 2
    rw [show (π / 4 + (y + 1) * h - π / 4) ^ 2 = (y + 1) ^ 2 * h ^ 2 by ring]
    exact mul_le_mul_of_nonneg_right h2 (sq_nonneg h)
  have hq3 : (3 * π / 4 + (x + y + 1) * h - 3 * π / 4) ^ 2 ≤ 4 * ρ ^ 2 * h ^ 2 := by
    have : |x + y + 1| ≤ 2 * ρ := by rw [abs_le]; constructor <;> linarith
    have h2 : (x + y + 1) ^ 2 ≤ (2 * ρ) ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) this 2
    rw [show (3 * π / 4 + (x + y + 1) * h - 3 * π / 4) ^ 2 = (x + y + 1) ^ 2 * h ^ 2 by ring]
    have := mul_le_mul_of_nonneg_right h2 (sq_nonneg h)
    linarith
  have hse : stepErr N ρ = 2 * h + 40 * ρ ^ 2 * h ^ 2 := by
    unfold stepErr; rw [hh]; field_simp
  rw [hse]
  calc |-2 * h + 2 * e3 - 2 * e1| ≤ |-2 * h| + |2 * e3| + |2 * e1| := by
        have := abs_sub (-2 * h + 2 * e3) (2 * e1)
        have := abs_add_le (-2 * h) (2 * e3)
        linarith
    _ = 2 * h + 2 * |e3| + 2 * |e1| := by
        rw [abs_mul, abs_mul, abs_mul, abs_of_pos hhpos]; norm_num
    _ ≤ 2 * h + 40 * ρ ^ 2 * h ^ 2 := by linarith

end QOU.Knot.WhiteheadInner
