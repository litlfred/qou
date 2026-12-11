import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.AbsKashaevSubModelLeExplicit
import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut
import QOU.Core.KashaevSaddleFloor
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant

/-!
# `KashaevConstantCut`, step 4 of 10: `below_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevConstantCut.lean`, which holds step 1.

Archimedean step: T2 below_le
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

theorem below_le {N : ℕ} (hN : 100 ≤ N) :
      (winSplit N : ℝ) / (N : ℝ) ^ 2
        + (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ))
          / (π * ((5 * N / 6 - winSplit N : ℕ) : ℝ)
             * (((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1)) ≤ 57 := by
  have hNR : (100 : ℝ) ≤ N := by exact_mod_cast hN
  have hw : winSplit N ≤ N := by unfold winSplit; omega
  have hwR : (winSplit N : ℝ) ≤ N := by exact_mod_cast hw
  have hD7 : 7 * (5 * N / 6 - winSplit N) ≥ N := by unfold winSplit; omega
  have hD8 : 8 * (5 * N / 6 - winSplit N - 1) ≥ N := by unfold winSplit; omega
  have hD1 : 1 ≤ 5 * N / 6 - winSplit N := by unfold winSplit; omega
  set D := 5 * N / 6 - winSplit N with hDdef
  have hD7R : (N : ℝ) ≤ 7 * (D : ℝ) := by exact_mod_cast hD7
  have hD8R : (N : ℝ) ≤ 8 * ((D : ℝ) - 1) := by
    have : ((8 * (D - 1) : ℕ) : ℝ) = 8 * ((D : ℝ) - 1) := by
      rw [Nat.cast_mul, Nat.cast_sub hD1]; simp
    rw [← this]; exact_mod_cast hD8
  have hpi := Real.pi_gt_three
  have hs3 : Real.sqrt 3 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hs0 := Real.sqrt_nonneg 3
  have hDpos : (0 : ℝ) < D := by linarith
  have hD1pos : (0 : ℝ) < (D : ℝ) - 1 := by linarith
  have t1 : (winSplit N : ℝ) / (N : ℝ) ^ 2 ≤ 1 := by
    rw [div_le_one (by positivity)]; nlinarith
  have t2 : (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ)) / (π * (D : ℝ) * ((D : ℝ) - 1)) ≤ 56 := by
    rw [div_le_iff₀ (by positivity)]
    have hw0 : (0 : ℝ) ≤ winSplit N := Nat.cast_nonneg _
    have a1 : (winSplit N : ℝ) * (Real.sqrt 3 * N) ≤ N * (2 * N) := by
      apply mul_le_mul hwR (by nlinarith) (by positivity) (by positivity)
    have a2 : (N : ℝ) * N ≤ 56 * ((D : ℝ) * ((D : ℝ) - 1)) := by nlinarith
    nlinarith
  linarith

end QOU.Knot.FigureEightVolume
