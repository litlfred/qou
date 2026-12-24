import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut.ClausenLeNearSaddle
import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# `KashaevLevelCut`, step 4 of 6: `level_le_two_pi_log_kashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevLevelCut.lean`, which holds step 1.

Archimedean step: T2 level_le_two_pi_log_kashaev
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Left side of the level cut (lower envelope, now against `Vol(4₁)` itself).**
    For every `N ≥ 6`,
    `Vol(4₁) − 4·E(N) − (10π/3N)·log 2 ≤ (2π/N)·log ⟨4₁⟩_N`. -/
theorem level_le_two_pi_log_kashaev {N : ℕ} (hN6 : 6 ≤ N) :
    2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) - 4 * masterErr N
        - 10 * π / (3 * N) * Real.log 2
      ≤ (2 * π / (N : ℝ)) * Real.log (kashaev N) := by
  have hpi := Real.pi_pos
  set k := 5 * N / 6 with hkdef
  have hk1 : 1 ≤ k := by omega
  have hkN1 : k ≤ N - 1 := by omega
  have hkN : k < N := by omega
  have hN4 : 4 ≤ N := by omega
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have h2πN : (0:ℝ) ≤ 2 * π / N := by positivity
  have hdev := abs_deviation_le_masterErr (N := N) (k := k) hN4 hk1 hkN1
  rw [abs_le] at hdev
  have hlogP := log_kashaevProd (N := N) (k := k) hkN
  have hpos := kashaevProd_pos (N := N) (k := k) hkN
  have hle : kashaevProd N k ≤ kashaev N := by
    have hmem : k ∈ Finset.range N := Finset.mem_range.mpr hkN
    rw [kashaev_eq_sum]
    exact Finset.single_le_sum (f := kashaevProd N)
      (fun i _ => kashaevProd_nonneg N i) hmem
  have hloglog : Real.log (kashaevProd N k) ≤ Real.log (kashaev N) :=
    Real.log_le_log hpos hle
  have hmul := mul_le_mul_of_nonneg_left hloglog h2πN
  rw [hlogP] at hmul
  obtain ⟨hxlo, hxhi⟩ := saddle_grid_mem (N := N) (by omega)
  have hcl := clausen_le_near_saddle hN6 hxlo hxhi
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have hoff : Real.log 2 * (5 * π / 3 - 2 * ((k : ℝ) * (π / N)))
      ≤ Real.log 2 * (5 * π / (3 * N)) :=
    mul_le_mul_of_nonneg_left (by linarith) hlog2
  have hconst : 10 * π / (3 * N) * Real.log 2 = 2 * (Real.log 2 * (5 * π / (3 * N))) := by
    ring
  calc 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) - 4 * masterErr N
          - 10 * π / (3 * N) * Real.log 2
      ≤ 4 * (-clausen (2 * ((k:ℝ) * (π / N))) / 2) - 4 * masterErr N := by
        rw [hconst]; linarith
    _ ≤ 4 * ((π / N) * (∑ j ∈ Finset.Icc 1 k,
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := by
        linarith [hdev.1]
    _ = (2 * π / N) * (2 * (∑ j ∈ Finset.Icc 1 k,
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := by ring
    _ ≤ (2 * π / N) * Real.log (kashaev N) := hmul

end QOU.Knot.FigureEightVolume
