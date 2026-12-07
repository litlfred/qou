/-
  THE SHARP-ORDER LEVEL BAND for the two-tetrahedron (Kashaev) state sum of 4₁.

  `KashaevLevelCut` gives, at each level `N`, a cut for `Vol(4₁)` of width
  `O(log N / N)`.  That width is set by the crude upper envelope
  `⟨4₁⟩_N ≤ N · max_k g_k`, which throws away the Gaussian shape of the peak.
  This file uses the peak and its Gaussian tails instead
  (`KashaevLogAsymptotic.log_kashaev_le`, `le_log_kashaev`,
  `log_kashaevProd_argmax`), at concrete split points, and gets

      c_N − e_N + log m_N − 1  ≤  log ⟨4₁⟩_N − N·Vol(4₁)/2π  ≤  c_N + e_N + log C_N

  for every `N ≥ 36`, with

      c_N = log(2N sin θ*) + (π/6N)·cot θ*,     θ* = ⌊5N/6⌋·π/N,
      e_N = the explicit `O(1/N)` error of `log_kashaevProd_argmax`,
      m_N = ⌊√⌊N/6⌋⌋,     C_N = kashaevUpperConst N ⌊(2N+5)/3⌋.

  Everything is explicit.  The band has width `O(1)` in `log ⟨4₁⟩_N`
  (`log C_N − log m_N` tends to `log(2.6·e) ≈ 2`), so after multiplying by
  `2π/N` it is `O(1/N)`: a hundred times tighter than the level cut at
  `N = 3072` (probe `computations/probes/kashaev_level_cut/sharp_band_table.py`).
  It also sees the `N^{3/2}` of Andersen–Hansen: `c_N ≈ log N`, `log m_N` and
  `log C_N` both `≈ ½ log N`.

  THE TETRAHEDRA.  `vol41_eq_two_regular_tetrahedra`:
  `Vol(4₁) = 2 · 3Λ(π/3)`, two regular ideal tetrahedra; `peak_main_eq_vol`:
  the leading term `−(2N/π)·Λ(5π/6)` of `log g_{k*}` is `N·Vol(4₁)/2π`.

  THE EXACT CONSTANT.  `3^{−1/4}` is proved in `KashaevConstant.lean`
  (`tendsto_kashaev_constant`: `⟨4₁⟩_N / (N^{3/2} e^{N·Vol/2π}) → 3^{−1/4}`), by
  instantiating `KashaevFullSum.abs_kashaev_sub_model_le` at `W = ⌊N^{5/8}⌋`.

  Archimedean (ℝ).  Lives under `QOU/Transcendental/`.

  -- Ref: [andersen-hansen2006] https://doi.org/10.1142/S0218216506004555
-/

import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.Real.Pi.Bounds

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Two regular ideal tetrahedra.**  `Vol(4₁) = 2 · (3Λ(π/3))`. -/
theorem vol41_eq_two_regular_tetrahedra : VOL_4_1 = 2 * (3 * Lob (π / 3)) := by
  have h := three_Lob_pi_div_three
  unfold Lob
  show 2 * Cl_2 (π / 3) = _
  rw [h]

/-- **The peak's leading term is the volume.**
    `−(2N/π)·Λ(5π/6) = N·Vol(4₁)/2π`, from `Λ(5π/6) = Cl₂(5π/3)/2 = −Cl₂(π/3)/2`. -/
theorem peak_main_eq_vol (N : ℕ) :
    -(2 * (N : ℝ) / π) * Lob (5 * π / 6) = (N : ℝ) * VOL_4_1 / (2 * π) := by
  have hpi := Real.pi_pos
  have h : Lob (5 * π / 6) = -Cl_2 (π / 3) / 2 := by
    unfold Lob
    rw [show 2 * (5 * π / 6) = 2 * π - π / 3 by ring, Cl_2_two_pi_sub]
  rw [h]
  show _ = (N : ℝ) * (2 * Cl_2 (π / 3)) / (2 * π)
  field_simp

/-- The saddle grid angle `θ* = ⌊5N/6⌋·π/N`. -/
noncomputable def saddleAngle (N : ℕ) : ℝ := ((5 * N / 6 : ℕ) : ℝ) * π / N

/-- The centre correction `c_N = log(2N sin θ*) + (π/6N)·cot θ*`. -/
noncomputable def bandCentre (N : ℕ) : ℝ :=
  Real.log (2 * N * Real.sin (saddleAngle N))
    + (π / (6 * N)) * (Real.cos (saddleAngle N) / Real.sin (saddleAngle N))

/-- The explicit error `e_N` of `log_kashaevProd_argmax` (the same expression). -/
noncomputable def bandPeakErr (N : ℕ) : ℝ :=
  2 * (1 / (144 * ((5 * N / 6 : ℕ) : ℝ) ^ 2) + 7 / 12 * (π / N) ^ 2
       + (π / N) ^ 2 / (12 * Real.sin (saddleAngle N) ^ 2))
  + (2 * (N : ℝ) / π) * (Real.sqrt 3 * (π / N) ^ 2 / 2 + 4 * (π / N) ^ 3 / 6)

/-- The lower split point `m_N = ⌊√⌊N/6⌋⌋` (inside the Gaussian window). -/
def bandLowerIndex (N : ℕ) : ℕ := Nat.sqrt (N / 6)

/-- The upper split point `w_N = ⌊(2N+5)/3⌋` (inside the secant region). -/
def bandUpperSplit (N : ℕ) : ℕ := (2 * N + 5) / 3

/-- `log g_{k*}` against `N·Vol/2π + c_N`, with error `e_N`. -/
theorem abs_log_peak_sub_vol_le {N : ℕ} (hN : 6 ≤ N) :
    |Real.log (kashaevProd N (5 * N / 6)) - ((N : ℝ) * VOL_4_1 / (2 * π) + bandCentre N)|
      ≤ bandPeakErr N := by
  have h := log_kashaevProd_argmax hN
  rw [← peak_main_eq_vol N]
  unfold bandCentre bandPeakErr saddleAngle
  convert h using 2
  ring

/-- The lower split point satisfies `le_log_kashaev`'s hypotheses for `N ≥ 6`. -/
theorem bandLowerIndex_spec {N : ℕ} (hN : 6 ≤ N) :
    1 ≤ bandLowerIndex N ∧ bandLowerIndex N ≤ 5 * N / 6
      ∧ Real.sqrt 3 * π * (bandLowerIndex N : ℝ) ^ 2 ≤ N := by
  unfold bandLowerIndex
  refine ⟨Nat.sqrt_pos.mpr (by omega), ?_, ?_⟩
  · have := Nat.sqrt_le_self (N / 6); omega
  · have hsq : Nat.sqrt (N / 6) * Nat.sqrt (N / 6) ≤ N / 6 := Nat.sqrt_le (N / 6)
    have h6 : 6 * (N / 6) ≤ N := Nat.mul_div_le N 6
    have hsqR : ((Nat.sqrt (N / 6) : ℕ) : ℝ) ^ 2 * 6 ≤ N := by
      have : Nat.sqrt (N / 6) * Nat.sqrt (N / 6) * 6 ≤ N := by nlinarith
      have h' : ((Nat.sqrt (N / 6) * Nat.sqrt (N / 6) * 6 : ℕ) : ℝ) ≤ N := by
        exact_mod_cast this
      push_cast at h'
      nlinarith
    have hs3 : Real.sqrt 3 < 1.75 := by
      rw [Real.sqrt_lt' (by norm_num)]; norm_num
    have hpi := Real.pi_lt_d2
    have hc : Real.sqrt 3 * π ≤ 6 := by
      have := Real.sqrt_nonneg 3
      nlinarith [Real.pi_pos]
    have hm : (0 : ℝ) ≤ ((Nat.sqrt (N / 6) : ℕ) : ℝ) ^ 2 := by positivity
    nlinarith

/-- **The sharp-order level band.**  For every `N ≥ 36`,
    `c_N − e_N + log m_N − 1 ≤ log ⟨4₁⟩_N − N·Vol(4₁)/2π ≤ c_N + e_N + log C_N`. -/
theorem log_kashaev_sub_vol_band {N : ℕ} (hN : 36 ≤ N) :
    bandCentre N - bandPeakErr N + Real.log (bandLowerIndex N) - 1
        ≤ Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * π)
      ∧ Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * π)
        ≤ bandCentre N + bandPeakErr N
            + Real.log (kashaevUpperConst N (bandUpperSplit N)) := by
  have hN6 : 6 ≤ N := by omega
  have hpk := abs_le.mp (abs_log_peak_sub_vol_le hN6)
  obtain ⟨hm1, hm, hsq⟩ := bandLowerIndex_spec hN6
  have hlo := le_log_kashaev hN6 hm1 hm hsq
  have hup := log_kashaev_le (N := N) (w := bandUpperSplit N) hN6
    (by unfold bandUpperSplit; omega) (by unfold bandUpperSplit; omega)
    (by unfold bandUpperSplit; omega) (by unfold bandUpperSplit; omega)
  constructor <;> linarith [hpk.1, hpk.2]

/-- **The same band on the volume scale.**  Multiplying by `2π/N`:
    `Vol(4₁)` lies within `(2π/N)·(band)` of `(2π/N)·(log ⟨4₁⟩_N − c_N)`. -/
theorem vol41_mem_sharp_level_cut {N : ℕ} (hN : 36 ≤ N) :
    (2 * π / N) * (Real.log (kashaev N) - bandCentre N - bandPeakErr N
        - Real.log (kashaevUpperConst N (bandUpperSplit N))) ≤ VOL_4_1
      ∧ VOL_4_1 ≤ (2 * π / N) * (Real.log (kashaev N) - bandCentre N + bandPeakErr N
          - Real.log (bandLowerIndex N) + 1) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  obtain ⟨hl, hu⟩ := log_kashaev_sub_vol_band hN
  have hk : (2 * π / N) * ((N : ℝ) * VOL_4_1 / (2 * π)) = VOL_4_1 := by
    field_simp
  have h2 : (0 : ℝ) ≤ 2 * π / N := by positivity
  constructor
  · have := mul_le_mul_of_nonneg_left
      (show Real.log (kashaev N) - bandCentre N - bandPeakErr N
          - Real.log (kashaevUpperConst N (bandUpperSplit N))
          ≤ (N : ℝ) * VOL_4_1 / (2 * π) by linarith) h2
    linarith
  · have := mul_le_mul_of_nonneg_left
      (show (N : ℝ) * VOL_4_1 / (2 * π)
          ≤ Real.log (kashaev N) - bandCentre N + bandPeakErr N
            - Real.log (bandLowerIndex N) + 1 by linarith) h2
    linarith

end QOU.Knot.FigureEightVolume
