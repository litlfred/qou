import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.LobPiDivTwoPrime

/-!
# `BorromeanSharpBand`, step 24 of 26: `abs_log_borromeanPeak_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 abs_log_borromeanPeak_sub_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The peak angles `θ₀ = l₀π/N` and `θᵢ = i₀π/N`, `i₀ = 2l₀+1−N`. -/
noncomputable def borTheta (N : ℕ) : ℝ := ((borPeak N : ℕ) : ℝ) * π / N
noncomputable def borThetaI (N : ℕ) : ℝ := ((2 * borPeak N + 1 - N : ℕ) : ℝ) * π / N

/-- **The centre** `c_N`: the explicit `O(1/N)` part of `log T_{l₀}` beyond
`4NG/π + log N − log 2`. -/
noncomputable def borCentre (N : ℕ) : ℝ :=
  4 * Real.log (2 * N * Real.sin (borTheta N)) - Real.log (2 * N * Real.sin (borThetaI N))
    + (π / (6 * N)) * (4 * (Real.cos (borTheta N) / Real.sin (borTheta N))
        - Real.cos (borThetaI N) / Real.sin (borThetaI N))
    - 2 * (2 * N / π) * (borTheta N - 3 * π / 4) ^ 2
    - 3 * Real.log N - Real.log 2

/-- **The peak error** `e_N`, `O(1/N²)`. -/
noncomputable def borPeakErr (N : ℕ) : ℝ :=
  4 * kashaevTermErr N (borPeak N) + kashaevTermErr N (2 * borPeak N + 1 - N)
    + (2 * N / π) * (4 * (4 * |borTheta N - 3 * π / 4| ^ 3 / 6)
        + 4 * |borThetaI N - π / 2| ^ 3 / 6)

set_option maxHeartbeats 1000000 in
/-- **The peak value.**  For `N ≥ 12`,
`|log T_{l₀} − (4NG/π + log N − log 2 + c_N)| ≤ e_N`. -/
theorem abs_log_borromeanPeak_sub_le {N : ℕ} (hN : 12 ≤ N) :
    |Real.log (borromeanTerm N (borPeak N))
        - (4 * N * Cl_2 (π / 2) / π + Real.log N - Real.log 2 + borCentre N)|
      ≤ borPeakErr N := by
  have hN4 : 4 ≤ N := by omega
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hge := borPeak_ge hN4
  have hlt := borPeak_lt hN4
  have hh12 : π / N ≤ π / 12 :=
    div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN)
  have hh : 0 < π / N := by positivity
  obtain ⟨o1, o2, o3⟩ : -(π / N) ≤ borTheta N - 3 * π / 4 ∧ borTheta N - 3 * π / 4 ≤ -(π / N) / 4
      ∧ borThetaI N - π / 2 = 2 * (borTheta N - 3 * π / 4) + π / N := by
    have hNne : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    obtain ⟨c1, c2, c3⟩ := borTheta_offsets_alg (p := π) (h := π / N) (p2 := π / 2)
      (t := 3 * π / 4) hN4 (by field_simp) (by ring) (by ring) hh
    have e1 : borTheta N = (borPeak N : ℝ) * (π / N) := by unfold borTheta; ring
    have e2 : borThetaI N = ((2 * borPeak N + 1 - N : ℕ) : ℝ) * (π / N) := by
      unfold borThetaI; ring
    rw [e1, e2]
    refine ⟨by linarith, by linarith, by linarith⟩
  have heq := log_borromeanTerm_eq_kashaev (N := N) (l := borPeak N) (by omega) (by omega)
    (by omega)
  have hp1 := log_kashaevProd_asymptotic (N := N) (k := borPeak N) (by omega) (by omega) hN4
  have hp2 := log_kashaevProd_asymptotic (N := N) (k := 2 * borPeak N + 1 - N)
    (by omega) (by omega) hN4
  have hθ : ((borPeak N : ℕ) : ℝ) * π / N = borTheta N := rfl
  have hθi : ((2 * borPeak N + 1 - N : ℕ) : ℝ) * π / N = borThetaI N := rfl
  rw [hθ] at hp1
  rw [hθi] at hp2
  set θ := borTheta N with hθdef
  set θi := borThetaI N with hθidef
  have hb1 : 3 * π / 4 - π / N ≤ θ := by linarith
  have hb2 : θ ≤ 3 * π / 4 := by linarith
  have hb3 : π / 2 - π / N ≤ θi := by linarith
  have hb4 : θi ≤ π / 2 + π / N / 2 := by linarith
  -- Taylor of Λ at 3π/4 and π/2
  have hT1 := abs_Lob_taylor_two (θ := θ) (θ₀ := 3 * π / 4) (M := 4)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> constructor <;> linarith)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      apply one_div_sin_sq_le_four <;> rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> linarith)
  have hT2 := abs_Lob_taylor_two (θ := θi) (θ₀ := π / 2) (M := 4)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> constructor <;> linarith)
    (fun x hx => by
      rw [Set.mem_uIcc] at hx
      apply one_div_sin_sq_le_four <;> rcases hx with ⟨a, b⟩ | ⟨a, b⟩ <;> linarith)
  rw [Lob_three_pi_div_four, sin_three_pi_div_four, cos_three_pi_div_four,
    log_two_mul_sqrt_two_div_two] at hT1
  have hs2 : Real.sqrt 2 / 2 ≠ 0 := by positivity
  rw [neg_div (Real.sqrt 2 / 2) (Real.sqrt 2 / 2), div_self hs2] at hT1
  rw [Lob_pi_div_two', Real.sin_pi_div_two, Real.cos_pi_div_two, mul_one, zero_div] at hT2
  set e := θ - 3 * π / 4 with he
  set ei := θi - π / 2 with hei
  set X := 2 * (N : ℝ) / π with hX
  have hX0 : 0 < X := by positivity
  set R1 := Lob θ - (-Cl_2 (π / 2) / 2 - Real.log 2 / 2 * e - -1 * (e ^ 2 / 2)) with hR1
  set R2 := Lob θi - (0 - Real.log 2 * ei - 0 * (ei ^ 2 / 2)) with hR2
  have hXe : X * (Real.log 2 * (2 * e - ei)) = -(2 * Real.log 2) := by
    rw [o3, hX]; field_simp; ring
  set L1 := Real.log (kashaevProd N (borPeak N))
  set L2 := Real.log (kashaevProd N (2 * borPeak N + 1 - N))
  set m1 := -(2 * (N : ℝ) / π) * Lob θ + Real.log (2 * N * Real.sin θ)
      + (π / (6 * N)) * (Real.cos θ / Real.sin θ) with hm1
  set m2 := -(2 * (N : ℝ) / π) * Lob θi + Real.log (2 * N * Real.sin θi)
      + (π / (6 * N)) * (Real.cos θi / Real.sin θi) with hm2
  have key : Real.log (borromeanTerm N (borPeak N))
        - (4 * N * Cl_2 (π / 2) / π + Real.log N - Real.log 2 + borCentre N)
      = 4 * (L1 - m1) - (L2 - m2) - 4 * X * R1 + X * R2 := by
    rw [heq]
    unfold borCentre
    rw [← hθdef, ← hθidef, ← he]
    rw [hm1, hm2, hR1, hR2, ← hX]
    have hXG : 4 * (N : ℝ) * Cl_2 (π / 2) / π = 2 * X * Cl_2 (π / 2) := by rw [hX]; ring
    rw [hXG]
    linear_combination hXe
  have hR : |-4 * X * R1 + X * R2| ≤ X * (4 * (4 * |e| ^ 3 / 6) + 4 * |ei| ^ 3 / 6) := by
    calc |-4 * X * R1 + X * R2| ≤ |-4 * X * R1| + |X * R2| := abs_add_le _ _
      _ = X * (4 * |R1|) + X * |R2| := by
          rw [abs_mul, abs_mul, abs_mul, abs_of_pos hX0]; norm_num; ring
      _ ≤ X * (4 * (4 * |e| ^ 3 / 6)) + X * (4 * |ei| ^ 3 / 6) := by
          gcongr
      _ = _ := by ring
  unfold borPeakErr kashaevTermErr
  rw [← hθdef, ← hθidef, ← he, ← hei, ← hX, hθ, hθi]
  rw [key]
  have hp1' := abs_le.mp hp1
  have hp2' := abs_le.mp hp2
  have hR' := abs_le.mp hR
  rw [abs_le]
  constructor <;> linarith [hp1'.1, hp1'.2, hp2'.1, hp2'.2, hR'.1, hR'.2]

end QOU.Knot.FigureEightVolume
