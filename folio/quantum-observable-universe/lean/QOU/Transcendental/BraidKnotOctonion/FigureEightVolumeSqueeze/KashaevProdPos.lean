import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.AbsDeviationLeMasterErr
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegTwoCl2AtFiveSixths

/-!
# `FigureEightVolumeSqueeze`, step 4 of 7: `kashaevProd_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaevProd_pos
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- The Kashaev product is strictly positive for `k < N` (each `4 sin²` factor
    is positive on the interior grid). -/
theorem kashaevProd_pos {N k : ℕ} (hkN : k < N) : 0 < kashaevProd N k := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hfield : (N:ℝ) * (π / N) = π := by field_simp
  have hh : (0:ℝ) < π / N := by positivity
  rw [kashaevProd_eq_sin]
  have hprod : 0 < ∏ j ∈ Finset.Icc 1 k, Real.sin (π * j / N) := by
    apply Finset.prod_pos
    intro j hj
    obtain ⟨hj1, hjk⟩ := Finset.mem_Icc.mp hj
    have hj1' : (1:ℝ) ≤ (j:ℝ) := by exact_mod_cast hj1
    have hjN : (j:ℝ) < N := by exact_mod_cast lt_of_le_of_lt hjk hkN
    apply Real.sin_pos_of_pos_of_lt_pi
    · exact div_pos (by nlinarith) hNpos
    · have h1 : π * (j:ℝ) / N = (j:ℝ) * (π / N) := by ring
      rw [h1]
      calc (j:ℝ) * (π / N) < (N:ℝ) * (π / N) := by nlinarith
        _ = π := hfield
  positivity


end QOU.Knot.FigureEightVolume
