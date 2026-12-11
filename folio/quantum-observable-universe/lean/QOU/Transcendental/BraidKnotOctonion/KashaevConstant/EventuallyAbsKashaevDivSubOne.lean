import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.GaussWindowErrDivWinG

/-!
# `KashaevConstant`, step 33 of 37: `eventually_abs_kashaev_div_sub_one`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 eventually_abs_kashaev_div_sub_one
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- **`⟨4₁⟩_N` against its Gaussian model:** `|⟨4₁⟩_N/(g_{k*}·G_N) − 1| ≤ U_N` eventually. -/
theorem eventually_abs_kashaev_div_sub_one :
    ∀ᶠ N : ℕ in atTop,
      |kashaev N / (kashaevProd N (5 * N / 6) * winG N) - 1| ≤ winU N := by
  filter_upwards [eventually_abs_kashaev_sub_model, eventually_gaussY_le, eventually_tails_le,
    eventually_below_le, eventually_ge_atTop 100] with N hmain hY ⟨hT1, hT2⟩ hbel hN100
  have hN : 6 ≤ N := by omega
  have hpi := Real.pi_pos
  set a := kashaevGaussCoeff N (5 * N / 6) with ha
  set L := kashaevTilt N (5 * N / 6) with hL
  have hapos : 0 < a := gaussCoeff_pos hN
  have hg := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  have hsq : 0 < Real.sqrt (π / a) := Real.sqrt_pos.mpr (by positivity)
  have hGpos : 0 < winG N := by unfold winG; positivity
  have hE1 : 1 ≤ Real.exp (L ^ 2 / a) := Real.one_le_exp (by positivity)
  have hGge : Real.sqrt (π / a) ≤ winG N := by
    unfold winG; rw [← ha, ← hL]; nlinarith
  have hS0 : 0 ≤ winS N := Real.sqrt_nonneg _
  have hss : Real.sqrt (π / a) * winS N = 1 := by
    rw [winS, ← ha, ← Real.sqrt_mul (by positivity)]
    rw [show π / a * (a / π) = 1 by field_simp, Real.sqrt_one]
  have hinvG : 1 / winG N ≤ winS N := by
    rw [div_le_iff₀ hGpos]; nlinarith
  have hB0 : 0 ≤ Real.exp (winB N) - 1 := by
    have : 0 ≤ winB N := by unfold winB; positivity
    linarith [Real.one_le_exp this]
  set E := gaussWindowErr a L (winW N) with hEdef
  have hEG := gaussWindowErr_div_winG hN
  rw [← ha, ← hL] at hEG
  set Y := Real.exp (-a * ((winW N : ℝ) + 1) ^ 2 / 4)
      * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4))) with hYdef
  have hY0 : 0 ≤ Y := by
    have hd : 0 < 1 - Real.exp (-a / 4) := by
      have := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 (by positivity : (0:ℝ) < a / 4)))
      rwa [show -(a / 4) = -a / 4 by ring] at this
    rw [hYdef]; positivity
  have hX0 : 0 ≤ winX N := by
    unfold winX
    have := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 (by positivity : (0:ℝ) < π ^ 2 / a)))
    rw [← ha]; positivity
  have hEGle : E / winG N ≤ winX N + Real.exp (L ^ 2 / a) * (5 * winPhi N) * winS N := by
    rw [hEG]
    have : Real.exp (L ^ 2 / a) * Y * winS N ≤ Real.exp (L ^ 2 / a) * (5 * winPhi N) * winS N := by
      apply mul_le_mul_of_nonneg_right _ hS0
      exact mul_le_mul_of_nonneg_left hY (by positivity)
    linarith
  -- the outside regions over G
  set R := (winSplit N : ℝ) / (N : ℝ) ^ 2
        + (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ))
          / (π * ((5 * N / 6 - winSplit N : ℕ) : ℝ) * (((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1))
      with hRdef
  have hR0 : 0 ≤ R := by
    have hD : 2 ≤ 5 * N / 6 - winSplit N := by unfold winSplit; omega
    have : (1 : ℝ) ≤ ((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1 := by
      have : (2 : ℝ) ≤ ((5 * N / 6 - winSplit N : ℕ) : ℝ) := by exact_mod_cast hD
      linarith
    rw [hRdef]; positivity
  set T1 := (N : ℝ) * Real.exp (-(π * ((winW N : ℝ) + 1) * (winW N : ℝ) / (Real.sqrt 3 * N)))
    with hT1def
  set T2 := (N : ℝ) * Real.exp (-(Real.sqrt 3 * π * ((winW N : ℝ) + 1) * (winW N : ℝ) / N))
    with hT2def
  set G := winG N with hGdef
  set ex := Real.exp (L ^ 2 / a) with hex
  have hm : |kashaev N - kashaevProd N (5 * N / 6) * G|
      ≤ kashaevProd N (5 * N / 6) * (((Real.exp (winB N) - 1) * (G + E) + E) + R + T1 + T2) :=
    hmain
  have hE0 : 0 ≤ E / G := by
    rw [hEG]; have := Real.exp_pos (L ^ 2 / a); positivity
  have hgG : 0 < kashaevProd N (5 * N / 6) * G := mul_pos hg hGpos
  have step1 : |kashaev N / (kashaevProd N (5 * N / 6) * G) - 1|
      = |kashaev N - kashaevProd N (5 * N / 6) * G| / (kashaevProd N (5 * N / 6) * G) := by
    rw [← abs_of_pos hgG, ← abs_div, abs_of_pos hgG, sub_div, div_self hgG.ne']
  have step2 : kashaevProd N (5 * N / 6) * (((Real.exp (winB N) - 1) * (G + E) + E) + R + T1 + T2)
        / (kashaevProd N (5 * N / 6) * G)
      = (Real.exp (winB N) - 1) * (1 + E / G) + E / G + (R + T1 + T2) * (1 / G) := by
    field_simp
    ring
  have hRT : (R + T1 + T2) * (1 / G) ≤ (57 + 2 * winPhi N) * winS N := by
    have h1 : R + T1 + T2 ≤ 57 + 2 * winPhi N := by linarith
    have h0 : 0 ≤ 1 / G := by positivity
    calc (R + T1 + T2) * (1 / G) ≤ (57 + 2 * winPhi N) * (1 / G) :=
          mul_le_mul_of_nonneg_right h1 h0
      _ ≤ (57 + 2 * winPhi N) * winS N := by
          apply mul_le_mul_of_nonneg_left hinvG
          have : 0 ≤ winPhi N := by unfold winPhi; positivity
          linarith
  rw [step1]
  refine (div_le_div_of_nonneg_right hm hgG.le).trans ?_
  rw [step2]
  unfold winU
  rw [← ha, ← hL]
  have hA : (Real.exp (winB N) - 1) * (1 + E / G)
      ≤ (Real.exp (winB N) - 1) * (1 + winX N + ex * (5 * winPhi N) * winS N) := by
    apply mul_le_mul_of_nonneg_left _ hB0; linarith
  linarith

end QOU.Knot.FigureEightVolume
