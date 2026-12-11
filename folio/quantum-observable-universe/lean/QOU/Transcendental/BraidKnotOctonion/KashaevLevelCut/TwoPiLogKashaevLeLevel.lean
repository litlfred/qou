import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze

/-!
# `two_pi_log_kashaev_le_level`

One link of `QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut`:
KashaevLevelCut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 two_pi_log_kashaev_le_level
-/
namespace QOU.Knot.FigureEightVolume

open Real

/-- **Right side of the level cut (upper envelope).**  For every `N ≥ 6`,
    `(2π/N)·log ⟨4₁⟩_N ≤ Vol(4₁) + (2π/N)·log N + 4·E(N)`. -/
theorem two_pi_log_kashaev_le_level {N : ℕ} (hN6 : 6 ≤ N) :
    (2 * π / (N : ℝ)) * Real.log (kashaev N)
      ≤ (2 * π / N) * Real.log N + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)
          + 4 * masterErr N := by
  have hN1 : 1 ≤ N := by omega
  have hN4 : 4 ≤ N := by omega
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have h2πN : (0:ℝ) ≤ 2 * π / N := by positivity
  have hE1 := log_kashaev_le_log_add N hN1
  obtain ⟨k₀, hk₀mem, hEq⟩ := Finset.exists_mem_eq_sup'
    (Finset.nonempty_range_iff.mpr (show N ≠ 0 by omega)) (kashaevProd N)
  rw [hEq] at hE1
  have hk₀N : k₀ < N := Finset.mem_range.mp hk₀mem
  have hmulE1 := mul_le_mul_of_nonneg_left hE1 h2πN
  have hEnn := masterErr_nonneg N
  have hclpos := QOU.Knot.Cl_2_pi_div_three_pos
  rcases Nat.eq_zero_or_pos k₀ with hk₀0 | hk₀1
  · rw [hk₀0, kashaevProd_zero, Real.log_one] at hmulE1
    calc (2 * π / (N:ℝ)) * Real.log (kashaev N)
        ≤ (2 * π / N) * (Real.log N + 0) := hmulE1
      _ = (2 * π / N) * Real.log N := by ring
      _ ≤ (2 * π / N) * Real.log N + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)
            + 4 * masterErr N := by linarith
  · have hk₀N1 : k₀ ≤ N - 1 := by omega
    have hdev := abs_deviation_le_masterErr (N := N) (k := k₀) hN4 hk₀1 hk₀N1
    rw [abs_le] at hdev
    have hlogP := log_kashaevProd (N := N) (k := k₀) hk₀N
    rw [hlogP] at hmulE1
    have hF := F_le_half_vol (N := N) (k := k₀) hk₀1 hk₀N1
    calc (2 * π / (N:ℝ)) * Real.log (kashaev N)
        ≤ (2 * π / N) * (Real.log N + 2 * (∑ j ∈ Finset.Icc 1 k₀,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := hmulE1
      _ = (2 * π / N) * Real.log N + 4 * ((π / N) * (∑ j ∈ Finset.Icc 1 k₀,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := by ring
      _ ≤ (2 * π / N) * Real.log N + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)
            + 4 * masterErr N := by linarith [hdev.2, hF]

end QOU.Knot.FigureEightVolume
