import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.AbsBorPhiSubLe

/-!
# `BorromeanSharpBand`, step 15 of 26: `log_borTerm_peak_add_le_global`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 log_borTerm_peak_add_le_global
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 3 — Gaussian bounds around the peak `l₀ = ⌊(3N−1)/4⌋` -/

/-! ### Shorthand facts at the peak -/

/-- `η_N = 1/cos h − 1 ≥ φ(π/2) ≥ 0`. -/
noncomputable def borEta (N : ℕ) : ℝ := 1 / Real.cos (π / N) - 1

/-- **Right side, global curvature 1.** For `l₀ + m ≤ N − 1`:
`log T_{l₀+m} ≤ log T_{l₀} + 2ηm − 2h·m(m−1)`. -/
theorem log_borTerm_peak_add_le_global {N m : ℕ} (hN : 4 ≤ N) (hm : borPeak N + m + 1 ≤ N) :
    Real.log (borromeanTerm N (borPeak N + m))
      ≤ Real.log (borromeanTerm N (borPeak N)) + 2 * borEta N * m
        - 2 * (π / N) * ((m : ℝ) * ((m : ℝ) - 1)) := by
  obtain ⟨hh0, hh4', hh1⟩ := borH_bounds_alg (h := π / N) (p := π) (N := N)
    (by have : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega); field_simp) Real.pi_pos Real.pi_lt_four hN
  have hh4 : π / N ≤ π / 4 := by linarith
  have hpi := Real.pi_pos
  induction m with
  | zero => simp
  | succ m ih =>
    have ih' := ih (by omega)
    have hstep := log_borromeanTerm_succ_sub (N := N) (l := borPeak N + m) (by omega)
      (by have := borPeak_ge hN; omega) (by omega)
    obtain ⟨he0, he1⟩ := borPeak_eps hN
    have hu : borU N (borPeak N + m) = π / 2 + (2 * ((m : ℕ) : ℝ) + (4 * (borPeak N : ℝ) + 4 - 3 * N) / 2) * (π / N) :=
      borU_peak_add_alg (p := π) (h := π / N) (p2 := π / 2) (e := (4 * (borPeak N : ℝ) + 4 - 3 * N) / 2) hN
        (by have : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega); field_simp) (by ring) (by ring)
    have hu1 : π / 2 ≤ borU N (borPeak N + m) := by rw [hu]; nlinarith
    have hu2 : borU N (borPeak N + m) / 2 + π / N ≤ π / 2 := by
      unfold borU
      have hle : ((2 * (borPeak N + m) + 2 - N : ℕ) : ℝ) ≤ (N : ℝ) - 2 := by
        have h' : ((2 * (borPeak N + m) + 2 - N : ℕ) : ℝ) + 2 ≤ (N : ℝ) := by
          exact_mod_cast (by omega : 2 * (borPeak N + m) + 2 - N + 2 ≤ N)
        linarith
      have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
      have := mul_le_mul_of_nonneg_right hle hh0.le
      have e : ((N : ℝ) - 2) * (π / N) = π - 2 * (π / N) := by field_simp
      linarith
    have hφ := borPhi_le_global hh0 hu1 hu2
    obtain ⟨hη0, hη1⟩ := borPhi_pi_div_two_bounds hh0 hh1.le
    have hlin : borU N (borPeak N + m) - π / 2 ≥ 2 * (m : ℝ) * (π / N) := by
      rw [hu]; nlinarith
    rw [show borPeak N + (m + 1) = borPeak N + m + 1 by omega,
      show ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 by push_cast; ring]
    unfold borEta at ih' ⊢
    nlinarith [hstep, hφ, hη1, hlin, ih']

end QOU.Knot.FigureEightVolume
