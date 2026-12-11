import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.WhThetaOffsets

/-!
# `WhiteheadSharpBand`, step 22 of 24: `abs_log_whiteheadPeak_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 abs_log_whiteheadPeak_sub_le
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

set_option maxHeartbeats 1000000 in
/-- **The peak value.**  For `M ≥ 7` (`N ≥ 15`),
`|log S_{k₀} − (2NG/π − ½ log 2 − ½ log N + c_N)| ≤ e_N`. -/
theorem abs_log_whiteheadPeak_sub_le {M : ℕ} (hM : 7 ≤ M) :
    |Real.log (whiteheadTerm (2 * M + 1) M (whPeak M))
        - (2 * ((2 * M + 1 : ℕ) : ℝ) * Cl_2 (π / 2) / π - Real.log 2 / 2
            - Real.log ((2 * M + 1 : ℕ) : ℝ) / 2 + whCentre M)|
      ≤ whPeakErr M := by
  set N : ℝ := ((2 * M + 1 : ℕ) : ℝ) with hNdef
  have hpi := Real.pi_pos
  have hN : 0 < N := by positivity
  have hN15 : (15 : ℝ) ≤ N := by rw [hNdef]; exact_mod_cast (by omega : 15 ≤ 2 * M + 1)
  set h := π / N with hhdef
  have hh : 0 < h := by positivity
  have hh15 : h ≤ π / 15 := div_le_div_of_nonneg_left hpi.le (by norm_num) hN15
  have hpin := abs_log_whiteheadTerm_sub_main_le (M := M) (k := whPeak M)
    (by unfold whPeak; omega) (by unfold whPeak; omega) (by omega)
  obtain ⟨o1, o2, o3, o4, o5⟩ := whTheta_offsets M
  rw [← hNdef, ← hhdef] at o1 o3 o5
  -- Taylor of Λ at π/4 and 3π/4
  set θ := whTheta M with hθ
  set θ' := whTheta' M with hθ'
  have hT1 := abs_Lob_taylor_two (θ := θ) (θ₀ := π / 4) (M := 4)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> constructor <;> nlinarith)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      apply one_div_sin_sq_le_four <;> rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> nlinarith)
  have hT2 := abs_Lob_taylor_two (θ := θ') (θ₀ := 3 * π / 4) (M := 4)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> constructor <;> nlinarith)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      apply one_div_sin_sq_le_four <;> rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> nlinarith)
  rw [Lob_pi_div_four, Real.sin_pi_div_four, Real.cos_pi_div_four,
    log_two_mul_sqrt_two_div_two] at hT1
  rw [Lob_three_pi_div_four, sin_three_pi_div_four, cos_three_pi_div_four,
    log_two_mul_sqrt_two_div_two] at hT2
  have hs2 : Real.sqrt 2 / 2 ≠ 0 := by positivity
  rw [div_self hs2] at hT1
  rw [neg_div (Real.sqrt 2 / 2) (Real.sqrt 2 / 2), div_self hs2] at hT2
  -- name the Taylor remainders
  set e := θ - π / 4 with he
  set e' := θ' - 3 * π / 4 with he'
  set R1 := Lob θ - (Cl_2 (π / 2) / 2 - Real.log 2 / 2 * e - 1 * (e ^ 2 / 2)) with hR1
  set R2 := Lob θ' - (-Cl_2 (π / 2) / 2 - Real.log 2 / 2 * e' - -1 * (e' ^ 2 / 2)) with hR2
  have hθe : |θ - π / 4| = |e| := rfl
  rw [hθe] at hT1
  -- the main-part difference
  set X := 2 * N / π with hX
  have hX0 : 0 < X := by positivity
  have hmain : kashaevTermMain (2 * M + 1) (whPeak M + M) - kashaevTermMain (2 * M + 1) (whPeak M)
      = X * Cl_2 (π / 2) - Real.log 2 / 2 + (whCentre M)
        - X * (R2 - R1) := by
    have hXe : X * (Real.log 2 / 2 * (e' - e)) = -(Real.log 2 / 2) := by
      rw [o5, hX, hhdef]; field_simp
    have hXsq : X * ((e ^ 2 + e' ^ 2) / 2) = (N / π) * (e ^ 2 + e' ^ 2) := by
      rw [hX]; field_simp
    unfold kashaevTermMain whCentre
    rw [← hθ, ← hθ', ← hNdef]
    simp only [whTheta, whTheta'] at hθ hθ'
    rw [← hθ, ← hθ']
    have : -X * Lob θ' - -X * Lob θ
        = X * Cl_2 (π / 2) + X * (Real.log 2 / 2 * (e' - e)) - X * ((e ^ 2 + e' ^ 2) / 2)
          - X * (R2 - R1) := by
      rw [hR1, hR2]; ring
    rw [← hX] at *
    rw [← he, ← he']
    linarith [this, hXe, hXsq]
  -- remainder bound
  have hR : |X * (R2 - R1)| ≤ X * (4 * |e| ^ 3 / 6 + 4 * |e'| ^ 3 / 6) := by
    rw [abs_mul, abs_of_pos hX0]
    apply mul_le_mul_of_nonneg_left _ hX0.le
    calc |R2 - R1| ≤ |R2| + |R1| := abs_sub _ _
      _ ≤ 4 * |e'| ^ 3 / 6 + 4 * |e| ^ 3 / 6 := by
          linarith [hT1, hT2]
      _ = 4 * |e| ^ 3 / 6 + 4 * |e'| ^ 3 / 6 := by ring
  have hXG : X * Cl_2 (π / 2) = 2 * N * Cl_2 (π / 2) / π := by rw [hX]; ring
  unfold whPeakErr
  rw [← hNdef, ← hθ, ← hθ', ← hX]
  rw [abs_le] at hpin hR ⊢
  constructor <;> linarith [hpin.1, hpin.2, hR.1, hR.2, hmain, hXG]

end QOU.Knot.FigureEightVolume
