import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.GaussWindowErrDivWinGPrime

/-!
# `abs_kashaev_div_sub_one_le`

One link of `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut`:
The 4₁ constant as an explicit per-level cut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 abs_kashaev_div_sub_one_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Filter Topology

/-- The `Y`-factor of the Gaussian window error at window `W`. -/
noncomputable def cutY (N W : ℕ) : ℝ :=
  Real.exp (-kashaevGaussCoeff N (5 * N / 6) * ((W : ℝ) + 1) ^ 2 / 4)
    * (1 + 2 * Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)
         / (1 - Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)))

/-- The two tails at window `W`. -/
noncomputable def cutT (N W : ℕ) : ℝ :=
  (N : ℝ) * Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))
    + (N : ℝ) * Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N))

/-- **The explicit relative error `U(N, W)`.** Every piece is a closed form in `N` and `W`. -/
noncomputable def cutU (N W : ℕ) : ℝ :=
  (Real.exp (cutB N W) - 1)
      * (1 + winX N
          + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
            * cutY N W * winS N)
    + (winX N + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
            * cutY N W * winS N)
    + (57 + cutT N W) * winS N

/-- **`⟨4₁⟩_N` against its Gaussian model, at an explicit level.** -/
theorem abs_kashaev_div_sub_one_le {N W : ℕ} (hN100 : 100 ≤ N) (hW : 12 * (W + 1) ≤ N) :
    |kashaev N / (kashaevProd N (5 * N / 6) * winG N) - 1| ≤ cutU N W := by
  have hmain := abs_kashaev_sub_model_le_explicit hN100 hW
  have hbel := below_le hN100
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
  have hB0 : 0 ≤ Real.exp (cutB N W) - 1 := by
    have : 0 ≤ cutB N W := by unfold cutB; positivity
    linarith [Real.one_le_exp this]
  set E := gaussWindowErr a L W with hEdef
  have hEG := gaussWindowErr_div_winG' (W := W) hN
  rw [← ha, ← hL] at hEG
  have hY0 : 0 ≤ cutY N W := by
    have hd : 0 < 1 - Real.exp (-a / 4) := by
      have := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 (by positivity : (0:ℝ) < a / 4)))
      rwa [show -(a / 4) = -a / 4 by ring] at this
    unfold cutY; rw [← ha]; positivity
  have hEGe : E / winG N = winX N + Real.exp (L ^ 2 / a) * cutY N W * winS N := by
    rw [hEG]; unfold cutY; rw [← ha]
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
  have hm0 : |kashaev N - kashaevProd N (5 * N / 6) * winG N|
      ≤ kashaevProd N (5 * N / 6) * (((Real.exp (cutB N W) - 1) * (winG N + E) + E) + R + cutT N W) := by
    refine hmain.trans (le_of_eq ?_); unfold cutT winG; rw [← ha, ← hL]; ring
  set G := winG N with hGdef
  have hm := hm0
  have hgG : 0 < kashaevProd N (5 * N / 6) * G := mul_pos hg hGpos
  have step1 : |kashaev N / (kashaevProd N (5 * N / 6) * G) - 1|
      = |kashaev N - kashaevProd N (5 * N / 6) * G| / (kashaevProd N (5 * N / 6) * G) := by
    rw [← abs_of_pos hgG, ← abs_div, abs_of_pos hgG, sub_div, div_self hgG.ne']
  have step2 : kashaevProd N (5 * N / 6) * (((Real.exp (cutB N W) - 1) * (G + E) + E) + R + cutT N W)
        / (kashaevProd N (5 * N / 6) * G)
      = (Real.exp (cutB N W) - 1) * (1 + E / G) + E / G + (R + cutT N W) * (1 / G) := by
    field_simp
    ring
  have hT0 : 0 ≤ cutT N W := by unfold cutT; positivity
  have hRT : (R + cutT N W) * (1 / G) ≤ (57 + cutT N W) * winS N := by
    have h1 : R + cutT N W ≤ 57 + cutT N W := by linarith
    have h0 : 0 ≤ 1 / G := by positivity
    calc (R + cutT N W) * (1 / G) ≤ (57 + cutT N W) * (1 / G) :=
          mul_le_mul_of_nonneg_right h1 h0
      _ ≤ (57 + cutT N W) * winS N := mul_le_mul_of_nonneg_left hinvG (by linarith)
  rw [step1]
  refine (div_le_div_of_nonneg_right hm hgG.le).trans ?_
  rw [step2, hEGe]
  unfold cutU
  rw [← ha, ← hL]
  linarith

end QOU.Knot.FigureEightVolume
