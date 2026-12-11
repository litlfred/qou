import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume

/-!
# `two_pi_log_whitehead_le_level`

One link of `QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut`:
WhiteheadLevelCut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 two_pi_log_whitehead_le_level
-/
namespace QOU.Knot.FigureEightVolume

open Real

/-- **Right side of the level cut (upper envelope).**  For `N = 2M + 1`, `M ≥ 2`,
    `(2π/N)·log P_M ≤ 4G + (2π/N)·log N + W(N) + 10·E(N)`. -/
theorem two_pi_log_whitehead_le_level {M : ℕ} (hM2 : 2 ≤ M) :
    (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log (whiteheadKashaev (2 * M + 1) M)
      ≤ (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log ((2 * M + 1 : ℕ) : ℝ)
          + 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + whiteheadSlack (2 * M + 1)
          + 10 * masterErr (2 * M + 1) := by
  set N := 2 * M + 1 with hNdef
  have hNpos : (0:ℝ) < ((N:ℕ):ℝ) := by exact_mod_cast (by omega : 0 < N)
  have h2πN : (0:ℝ) ≤ 2 * π / ((N:ℕ):ℝ) := by positivity
  have hne : (Finset.range (M + 1)).Nonempty :=
    ⟨0, Finset.mem_range.mpr (by omega)⟩
  obtain ⟨k₀, hk₀, hEq⟩ := Finset.exists_mem_eq_sup' hne (whiteheadTerm N M)
  have hk₀M : k₀ ≤ M := by
    have := Finset.mem_range.mp hk₀
    omega
  have hT0 : 0 < whiteheadTerm N M k₀ := whiteheadTerm_pos (by omega)
  have hsum : whiteheadKashaev N M ≤ ((N:ℕ):ℝ) * whiteheadTerm N M k₀ := by
    unfold whiteheadKashaev
    calc ∑ i ∈ Finset.range (M + 1), whiteheadTerm N M i
        ≤ ∑ _i ∈ Finset.range (M + 1), whiteheadTerm N M k₀ := by
          refine Finset.sum_le_sum fun i hi => ?_
          rw [← hEq]
          exact Finset.le_sup' (whiteheadTerm N M) hi
      _ = ((M + 1 : ℕ) : ℝ) * whiteheadTerm N M k₀ := by
          rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
      _ ≤ ((N:ℕ):ℝ) * whiteheadTerm N M k₀ := by
          have hcard : ((M + 1 : ℕ) : ℝ) ≤ ((N:ℕ):ℝ) := by
            exact_mod_cast (by omega : M + 1 ≤ N)
          nlinarith [hT0]
  have hlogle : Real.log (whiteheadKashaev N M)
      ≤ Real.log ((N:ℕ):ℝ) + Real.log (whiteheadTerm N M k₀) := by
    calc Real.log (whiteheadKashaev N M)
        ≤ Real.log (((N:ℕ):ℝ) * whiteheadTerm N M k₀) :=
          Real.log_le_log (whiteheadKashaev_pos (by omega)) hsum
      _ = Real.log ((N:ℕ):ℝ) + Real.log (whiteheadTerm N M k₀) :=
          Real.log_mul (ne_of_gt hNpos) hT0.ne'
  have hceil := whiteheadTerm_ceiling (N := N) (M := M) (k := k₀) rfl hM2 hk₀M
  have hmul := mul_le_mul_of_nonneg_left hlogle h2πN
  calc (2 * π / ((N:ℕ):ℝ)) * Real.log (whiteheadKashaev N M)
      ≤ (2 * π / ((N:ℕ):ℝ)) * (Real.log ((N:ℕ):ℝ)
          + Real.log (whiteheadTerm N M k₀)) := hmul
    _ = (2 * π / ((N:ℕ):ℝ)) * Real.log ((N:ℕ):ℝ)
        + (2 * π / ((N:ℕ):ℝ)) * Real.log (whiteheadTerm N M k₀) := by ring
    _ ≤ (2 * π / ((N:ℕ):ℝ)) * Real.log ((N:ℕ):ℝ)
        + 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + whiteheadSlack N
        + 10 * masterErr N := by linarith [hceil]

end QOU.Knot.FigureEightVolume
