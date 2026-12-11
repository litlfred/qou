import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume

/-!
# `two_pi_log_borromean_le_level`

One link of `QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut`:
BorromeanLevelCut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 two_pi_log_borromean_le_level
-/
namespace QOU.Knot.FigureEightVolume

open Real

/-- **Right side of the level cut (upper envelope).**  For every `N ≥ 6`,
    `(2π/N)·log ⟨𝓑₃⟩_N ≤ 8G + (2π/N)·log N + 2·S(N) + 24·E(N)`. -/
theorem two_pi_log_borromean_le_level {N : ℕ} (hN6 : 6 ≤ N) :
    (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N)
      ≤ (2 * π / N) * Real.log N + 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
          + 2 * borromeanSlack N + 24 * masterErr N := by
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have h2πN : (0:ℝ) ≤ 2 * π / N := by positivity
  have hne : (Finset.Icc (N / 2) (N - 1)).Nonempty :=
    ⟨N / 2, Finset.mem_Icc.mpr ⟨le_refl _, by omega⟩⟩
  obtain ⟨l₀, hl₀, hEq⟩ := Finset.exists_mem_eq_sup' hne (borromeanTerm N)
  obtain ⟨hl₀1, hl₀2⟩ := Finset.mem_Icc.mp hl₀
  have hT0 : 0 < borromeanTerm N l₀ :=
    borromeanTerm_pos (by omega) (by omega) hl₀2
  have hsum : borromeanKashaev N ≤ (N:ℝ) * borromeanTerm N l₀ := by
    unfold borromeanKashaev
    calc ∑ i ∈ Finset.Icc (N / 2) (N - 1), borromeanTerm N i
        ≤ ∑ _i ∈ Finset.Icc (N / 2) (N - 1), borromeanTerm N l₀ := by
          refine Finset.sum_le_sum fun i hi => ?_
          rw [← hEq]
          exact Finset.le_sup' (borromeanTerm N) hi
      _ = ((Finset.Icc (N / 2) (N - 1)).card : ℝ) * borromeanTerm N l₀ := by
          rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ (N:ℝ) * borromeanTerm N l₀ := by
          have hcard : (Finset.Icc (N / 2) (N - 1)).card ≤ N := by
            rw [Nat.card_Icc]
            omega
          have hcard' : ((Finset.Icc (N / 2) (N - 1)).card : ℝ) ≤ (N:ℝ) := by
            exact_mod_cast hcard
          nlinarith [hT0]
  have hlogle : Real.log (borromeanKashaev N)
      ≤ Real.log N + Real.log (borromeanTerm N l₀) := by
    calc Real.log (borromeanKashaev N)
        ≤ Real.log ((N:ℝ) * borromeanTerm N l₀) :=
          Real.log_le_log (borromeanKashaev_pos N (by omega)) hsum
      _ = Real.log N + Real.log (borromeanTerm N l₀) :=
          Real.log_mul (ne_of_gt hNpos) hT0.ne'
  have hdev := abs_log_borromeanTerm_deviation (N := N) (l := l₀)
    (by omega) (by omega) hl₀2
  rw [abs_le] at hdev
  have hpsi := psi_le (N := N) (l := l₀) hN6 hl₀1 hl₀2
  have hmul := mul_le_mul_of_nonneg_left hlogle h2πN
  calc (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N)
      ≤ (2 * π / N) * (Real.log N + Real.log (borromeanTerm N l₀)) := hmul
    _ = (2 * π / N) * Real.log N
        + 2 * ((π / N) * Real.log (borromeanTerm N l₀)) := by ring
    _ ≤ (2 * π / N) * Real.log N
        + 2 * ((8 * (-clausen (2 * ((l₀ : ℝ) * (π / N))) / 2)
            - 2 * (-clausen (2 * (((N - 1 : ℕ) : ℝ) * (π / N))) / 2)
            - 2 * (-clausen (2 * (((2 * l₀ + 1 - N : ℕ) : ℝ) * (π / N))) / 2))
          + 12 * masterErr N) := by
        linarith [hdev.2]
    _ ≤ (2 * π / N) * Real.log N
        + 2 * ((4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + borromeanSlack N)
          + 12 * masterErr N) := by
        linarith [hpsi]
    _ = (2 * π / N) * Real.log N + 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
        + 2 * borromeanSlack N + 24 * masterErr N := by ring

end QOU.Knot.FigureEightVolume
