import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.DwKstep

/-!
# `WhiteheadWindowTaylor`, step 15 of 16: `Dw_nstep`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T3 Dw_nstep
-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

/-- **`n`-step brick.** One step in `n` changes `D` by at most `ε`. -/
theorem Dw_nstep {N n k : ℕ} {ρ : ℝ} (hN : 0 < N) (hρ : 24 * ρ ≤ N)
    (hx : |(n : ℝ) - N / 2| ≤ ρ - 1) (hy : |(k : ℝ) - N / 4| ≤ ρ - 1) :
    |Dw N (n + 1) k - Dw N n k| ≤ stepErr N ρ := by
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
  have hvalid : k + (n + 1) ≤ N - 1 := by
    have hr : ((k + (n + 1) + 1 : ℕ) : ℝ) ≤ (N : ℝ) := by
      push_cast; nlinarith
    have : k + (n + 1) + 1 ≤ N := by exact_mod_cast hr
    omega
  have hL1 := log_whiteheadTerm_Gs (N := N) (n := n + 1) (k := k) hvalid
  have hL0 := log_whiteheadTerm_Gs (N := N) (n := n) (k := k) (by omega)
  have hG1 : Gs N (k + (n + 1)) = Gs N (k + n) + lg N ((k + n + 1 : ℕ) : ℝ) := by
    rw [show k + (n + 1) = (k + n) + 1 by ring, Gs_succ]
  have hG2 := Gs_succ N n
  have hθ2 : ((n + 1 : ℕ) : ℝ) * h = π / 2 + (x + 1) * h := by
    push_cast; rw [hxdef]; linear_combination hNh / 2
  have hθ3 : ((k + n + 1 : ℕ) : ℝ) * h = 3 * π / 4 + (x + y + 1) * h := by
    push_cast; rw [hydef, hxdef]; linear_combination 3 * hNh / 4
  have hb2 : |(x + 1) * h| ≤ π / 24 := by
    rw [abs_mul, abs_of_pos hhpos]
    have : |x + 1| ≤ ρ := by rw [abs_le]; constructor <;> linarith
    have := mul_le_mul_of_nonneg_right this hhpos.le
    linarith
  have hb3 : |(x + y + 1) * h| ≤ π / 12 := by
    rw [abs_mul, abs_of_pos hhpos]
    have : |x + y + 1| ≤ 2 * ρ := by rw [abs_le]; constructor <;> linarith
    have := mul_le_mul_of_nonneg_right this hhpos.le
    linarith
  obtain ⟨hb2a, hb2b⟩ := abs_le.mp hb2
  obtain ⟨hb3a, hb3b⟩ := abs_le.mp hb3
  have hT2 := taylor_half (N := N) (t := ((n + 1 : ℕ) : ℝ))
    (by rw [← hh, hθ2]; linarith) (by rw [← hh, hθ2]; linarith)
  have hT3 := taylor_three_quarter (N := N) (t := ((k + n + 1 : ℕ) : ℝ))
    (by rw [← hh, hθ3]; linarith) (by rw [← hh, hθ3]; linarith)
  rw [← hh, hθ2] at hT2
  rw [← hh, hθ3] at hT3
  rw [← two_log_two_sin_pi_div_four] at hT2
  set L := Real.log (2 * Real.sin (π / 4))
  set e2 := lg N ((n + 1 : ℕ) : ℝ) - 2 * L with he2
  set e3 := lg N ((k + n + 1 : ℕ) : ℝ) - L + (3 * π / 4 + (x + y + 1) * h - 3 * π / 4) with he3
  have hdiff : Dw N (n + 1) k - Dw N n k = -h + 2 * e3 - e2 := by
    unfold Dw
    rw [hL1, hL0, hG1, hG2, ← hh]
    have hx1' : ((n + 1 : ℕ) : ℝ) - N / 2 = x + 1 := by push_cast; rw [hxdef]; ring
    rw [hx1', ← hxdef, ← hydef]
    simp only [Qf, he2, he3]
    ring
  rw [hdiff]
  have hq2 : (π / 2 + (x + 1) * h - π / 2) ^ 2 ≤ ρ ^ 2 * h ^ 2 := by
    have : |x + 1| ≤ ρ := by rw [abs_le]; constructor <;> linarith
    have h2 : (x + 1) ^ 2 ≤ ρ ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) this 2
    rw [show (π / 2 + (x + 1) * h - π / 2) ^ 2 = (x + 1) ^ 2 * h ^ 2 by ring]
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
  have hρh2 : 0 ≤ ρ ^ 2 * h ^ 2 := by positivity
  calc |-h + 2 * e3 - e2| ≤ |-h| + |2 * e3| + |e2| := by
        have := abs_sub (-h + 2 * e3) e2
        have := abs_add_le (-h) (2 * e3)
        linarith
    _ = h + 2 * |e3| + |e2| := by
        rw [abs_mul, abs_neg, abs_of_pos hhpos]; norm_num
    _ ≤ 2 * h + 40 * ρ ^ 2 * h ^ 2 := by linarith

end QOU.Knot.WhiteheadInner
