import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut.PsiGeSaddle

/-!
# `level_le_two_pi_log_borromean`

One link of `QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut`:
BorromeanLevelCut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 level_le_two_pi_log_borromean
-/
namespace QOU.Knot.FigureEightVolume

open Real

/-- **Left side of the level cut (lower envelope, against `8G` itself).**
    For every `N ≥ 6`,
    `8G − 2·S(N) − 24·E(N) − (12π/N)·log 2 ≤ (2π/N)·log ⟨𝓑₃⟩_N`. -/
theorem level_le_two_pi_log_borromean {N : ℕ} (hN6 : 6 ≤ N) :
    8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - 2 * borromeanSlack N - 24 * masterErr N
        - 12 * π / N * Real.log 2
      ≤ (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N) := by
  have hpsi := psi_ge_saddle hN6
  set l := 3 * N / 4 with hldef
  have hmem : l ∈ Finset.Icc (N / 2) (N - 1) :=
    Finset.mem_Icc.mpr ⟨by omega, by omega⟩
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have h2πN : (0:ℝ) ≤ 2 * π / N := by positivity
  have hT := borromeanTerm_le_borromeanKashaev (by omega) hmem
  have hTpos : 0 < borromeanTerm N l :=
    borromeanTerm_pos (by omega) (by omega) (by omega)
  have hlog := Real.log_le_log hTpos hT
  have hmul := mul_le_mul_of_nonneg_left hlog h2πN
  have hdev := abs_log_borromeanTerm_deviation (N := N) (l := l)
    (by omega) (by omega) (by omega)
  rw [abs_le] at hdev
  have h12 : 12 * π / N * Real.log 2 = 2 * (6 * π / N * Real.log 2) := by ring
  calc 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - 2 * borromeanSlack N - 24 * masterErr N
        - 12 * π / N * Real.log 2
      ≤ 2 * (8 * (-clausen (2 * ((l : ℝ) * (π / N))) / 2)
          - 2 * (-clausen (2 * (((N - 1 : ℕ) : ℝ) * (π / N))) / 2)
          - 2 * (-clausen (2 * (((2 * l + 1 - N : ℕ) : ℝ) * (π / N))) / 2))
        - 24 * masterErr N := by
        rw [h12]; linarith [hpsi]
    _ ≤ 2 * ((π / N) * Real.log (borromeanTerm N l)) := by
        linarith [hdev.1]
    _ = (2 * π / N) * Real.log (borromeanTerm N l) := by ring
    _ ≤ (2 * π / N) * Real.log (borromeanKashaev N) := hmul

end QOU.Knot.FigureEightVolume
