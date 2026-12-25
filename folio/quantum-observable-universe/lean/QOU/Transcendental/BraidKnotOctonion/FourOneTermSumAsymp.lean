/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.FourOneTermSumLe
import QOU.Transcendental.MathlibExt.GaussPoly.GaussPowBoundSq

/-!
# The term-error constant of the 4₁ window is `2e·E_b + O(ε^{3/2})`

With `r = (√3ε/2)^{1/2}` (so `a/2 = r²`) and `0 < ε ≤ 1`,

  `∑_{j<15} κ_j(ε, E_b) · gaussPowBound (√3ε/2) p_j ≤ 2e·E_b + 54000·r³`.

Each nonconstant monomial `κ ε^q x^p` contributes `κ ε^q β_p / r^p` (`gaussPowBound_sq`) and
`ε ≤ (6/5) r²`, `2q − p ≥ 3`, `r ≤ 1` give `≤ κ β_p (6/5)^q r³`; the numerical sum is `≈ 53005`.
Against the Gaussian mass `√(π/a) = √π/(√2 r)` this is a relative error `O(ε^{3/2}) = O(N^{−3/2})`.

Archimedean step: T3 sum_fourOneTermCf_mul_gaussPowBound_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

theorem sum_fourOneTermCf_mul_gaussPowBound_le {ε Eb : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) :
    ∑ j : Fin 15, fourOneTermCf ε Eb j * gaussPowBound (Real.sqrt 3 * ε / 2) (fourOneTermPw j)
      ≤ Real.exp 1 * (2 * Eb) + 54000 * Real.sqrt (Real.sqrt 3 * ε / 2) ^ 3 := by
  have h3sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h3u : Real.sqrt 3 ≤ 2 := by nlinarith
  have h3l : 17 / 10 ≤ Real.sqrt 3 := by nlinarith
  have hb : 0 < Real.sqrt 3 * ε / 2 := by positivity
  set r := Real.sqrt (Real.sqrt 3 * ε / 2) with hrdef
  have hr : 0 < r := Real.sqrt_pos.mpr hb
  have hr2 : r ^ 2 = Real.sqrt 3 * ε / 2 := Real.sq_sqrt hb.le
  have hr1 : r ≤ 1 := by nlinarith
  have hεr : ε ≤ 6 / 5 * r ^ 2 := by rw [hr2]; nlinarith
  -- `ε^q / r^p ≤ (6/5)^q r³` when `2q ≥ p + 3`
  have H : ∀ q p : ℕ, p + 3 ≤ 2 * q → ε ^ q / r ^ p ≤ (6 / 5) ^ q * r ^ 3 := by
    intro q p hqp
    have h1 : ε ^ q ≤ (6 / 5 * r ^ 2) ^ q := pow_le_pow_left₀ hε.le hεr q
    rw [div_le_iff₀ (pow_pos hr p)]
    calc ε ^ q ≤ (6 / 5 * r ^ 2) ^ q := h1
      _ = (6 / 5) ^ q * (r ^ 3 * r ^ p) * r ^ (2 * q - p - 3) := by
          rw [mul_pow, ← pow_mul, mul_assoc, mul_assoc, ← pow_add, ← pow_add]
          congr 2; omega
      _ ≤ (6 / 5) ^ q * (r ^ 3 * r ^ p) * 1 := by
          gcongr; exact pow_le_one₀ hr.le hr1
      _ = _ := by ring
  rw [← hr2]
  simp only [gaussPowBound_sq hr]
  rw [Fin.sum_univ_succ]
  have hκ : ∑ j : Fin 14, fourOneTermCf ε Eb j.succ * (gaussPowBeta (fourOneTermPw j.succ)
      / r ^ fourOneTermPw j.succ) ≤ 54000 * r ^ 3 := by
    simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, fourOneTermCf, fourOneTermPw,
      Matrix.cons_val_zero, Matrix.cons_val_succ]
    simp only [gaussPowBeta]
    norm_num [Nat.factorial]
    have T1 : ∀ (c X X' β : ℝ) (q p : ℕ), 0 ≤ c → 0 ≤ X → X ≤ X' → 0 ≤ β → p + 3 ≤ 2 * q →
        c * (X * ε ^ q) * (β / r ^ p) ≤ c * X' * β * (6 / 5) ^ q * r ^ 3 := by
      intro c X X' β q p hc hX hXX hβ hqp
      have := H q p hqp
      calc c * (X * ε ^ q) * (β / r ^ p) = (c * X * β) * (ε ^ q / r ^ p) := by ring
        _ ≤ (c * X' * β) * ((6 / 5) ^ q * r ^ 3) := by
            have : 0 ≤ X' := hX.trans hXX
            gcongr
        _ = _ := by ring
    have T2 : ∀ (X X' β : ℝ) (q p : ℕ), 0 ≤ X → X ≤ X' → 0 ≤ β → p + 3 ≤ 2 * q →
        X * ε ^ q * (β / r ^ p) ≤ X' * β * (6 / 5) ^ q * r ^ 3 := by
      intro X X' β q p hX hXX hβ hqp
      have := T1 1 X X' β q p zero_le_one hX hXX hβ hqp
      simpa using this
    have T0 : ∀ (c X X' : ℝ) (q : ℕ), 0 ≤ c → 0 ≤ X → X ≤ X' → 3 ≤ 2 * q →
        c * (X * ε ^ q) ≤ c * X' * (6 / 5) ^ q * r ^ 3 := by
      intro c X X' q hc hX hXX hqp
      have := T1 c X X' 1 q 0 hc hX hXX zero_le_one (by omega)
      simpa using this
    have T0' : ∀ (X X' : ℝ) (q : ℕ), 0 ≤ X → X ≤ X' → 4 ≤ 2 * q →
        X * ε ^ q * r⁻¹ ≤ X' * (6 / 5) ^ q * r ^ 3 := by
      intro X X' q hX hXX hqp
      have := T1 1 X X' 1 q 1 zero_le_one hX hXX zero_le_one (by omega)
      simpa using this
    have h1 := T1 (50 / 9) (Real.sqrt 3 ^ 3) (2 ^ 3) (3 / 2) 3 3 (by norm_num) (by positivity)
      (by gcongr) (by norm_num) (by norm_num)
    have h2 := T1 (50 / 9) (64 / 27) (64 / 27) 72 6 9 (by norm_num) (by norm_num) le_rfl
      (by norm_num) (by norm_num)
    have h3 := T1 (50 / 9) ((2 * Real.sqrt 3 / 3) ^ 3) ((2 * 2 / 3) ^ 3) 720 9 12 (by norm_num)
      (by positivity) (by gcongr) (by norm_num) (by norm_num)
    have h4 := T1 (50 / 9) 8 8 6 6 6 (by norm_num) (by norm_num) le_rfl (by norm_num) (by norm_num)
    have h5 := T0 (50 / 9) ((Real.sqrt 3 / 6) ^ 3) ((2 / 6) ^ 3) 3 (by norm_num) (by positivity)
      (by gcongr) (by norm_num)
    have h6 := T2 (Real.sqrt 3 * (2 * Real.sqrt 3 / 3)) (2 * (2 * 2 / 3)) 4 4 5 (by positivity)
      (by gcongr) (by norm_num) (by norm_num)
    have h7 := T2 (Real.sqrt 3 * 2) (2 * 2) (3 / 2) 3 3 (by positivity) (by gcongr) (by norm_num)
      (by norm_num)
    have h8 := T0' (Real.sqrt 3 * (Real.sqrt 3 / 6)) (2 * (2 / 6)) 2 (by positivity) (by gcongr)
      (by norm_num)
    have h9 := T2 (4 / 3 * (2 * Real.sqrt 3 / 3)) (4 / 3 * (2 * 2 / 3)) 15 5 7 (by positivity)
      (by gcongr) (by norm_num) (by norm_num)
    have h10 := T2 (8 / 3) (8 / 3) 4 4 5 (by norm_num) le_rfl (by norm_num) (by norm_num)
    have h11 := T2 (4 / 3 * (Real.sqrt 3 / 6)) (4 / 3 * (2 / 6)) (3 / 2) 3 3 (by positivity)
      (by gcongr) (by norm_num) (by norm_num)
    have h12 := T1 (3 / 2) ((2 * Real.sqrt 3 / 3) ^ 2) ((2 * 2 / 3) ^ 2) 24 6 8 (by norm_num)
      (by positivity) (by gcongr) (by norm_num) (by norm_num)
    have h13 := T1 (3 / 2) 4 4 2 4 4 (by norm_num) (by norm_num) le_rfl (by norm_num) (by norm_num)
    have h14 := T0 (3 / 2) ((Real.sqrt 3 / 6) ^ 2) ((2 / 6) ^ 2) 2 (by norm_num) (by positivity)
      (by gcongr) (by norm_num)
    have hr3 : 0 ≤ r ^ 3 := by positivity
    norm_num at h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14 ⊢
    linarith
  have h0 : fourOneTermCf ε Eb 0 * (gaussPowBeta (fourOneTermPw 0) / r ^ fourOneTermPw 0)
      = Real.exp 1 * (2 * Eb) := by
    simp [fourOneTermCf, fourOneTermPw, gaussPowBeta]
  rw [h0]
  linarith

end QOU.Knot.FigureEightVolume
