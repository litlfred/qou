import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.KashaevProdPos
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegTwoCl2AtFiveSixths

/-!
# `FigureEightVolumeSqueeze`, step 5 of 7: `F_le_half_vol`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 F_le_half_vol
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **The grid Clausen primitive never exceeds half the volume.** For any
    interior grid point `1 ≤ k ≤ N − 1`,
    `F(kπ/N) = −clausen(2kπ/N)/2 ≤ Cl₂(π/3)/2` — the E3 global-minimum bound
    transported through the series↔integral bridge. -/
theorem F_le_half_vol {N k : ℕ} (hk : 1 ≤ k) (hkN : k ≤ N - 1) :
    -clausen (2 * ((k : ℝ) * (π / N))) / 2
      ≤ ClausenFunctionMathlibFiller.Cl_2 (π / 3) / 2 := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hh : (0:ℝ) < π / N := by positivity
  have hk' : (1:ℝ) ≤ (k:ℝ) := by exact_mod_cast hk
  have hkN' : (k:ℝ) ≤ (N:ℝ) - 1 := by
    have h : ((k:ℕ):ℝ) ≤ ((N-1:ℕ):ℝ) := by exact_mod_cast hkN
    rwa [Nat.cast_sub (by omega), Nat.cast_one] at h
  have hfield : (N:ℝ) * (π / N) = π := by field_simp
  have hmem : 2 * ((k:ℝ) * (π / N)) ∈ Set.Ioo (0:ℝ) (2 * π) := by
    constructor
    · nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ (k:ℝ) - 1) (le_of_lt hh)]
    · nlinarith [mul_le_mul_of_nonneg_right hkN' (le_of_lt hh), hfield, hh]
  have heq : clausen (2 * ((k:ℝ) * (π / N)))
      = ClausenFunctionMathlibFiller.Cl_2 (2 * ((k:ℝ) * (π / N))) := clausen_eq_series hmem
  have hmin := neg_Cl_2_pi_div_three_le (θ := 2 * ((k:ℝ) * (π / N)))
    ⟨le_of_lt hmem.1, le_of_lt hmem.2⟩
  rw [heq]
  linarith


end QOU.Knot.FigureEightVolume
