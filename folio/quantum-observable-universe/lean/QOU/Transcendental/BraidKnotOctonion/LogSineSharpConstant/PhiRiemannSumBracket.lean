import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.HasDerivAtPhiPrime
import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.PhiSubCellBracket
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectSubMidpointLe
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.SmoothDefectSqueeze
import QOU.Core.KashaevLevelProduct

/-!
# `LogSineSharpConstant`, step 7 of 10: `phi_riemann_sum_bracket`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 phi_riemann_sum_bracket
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **`φ(nh) − φ(h)` is trapped between the same two Riemann sums** that
    bracket the cell-defect sum.  This is what converts the Euler–Maclaurin
    envelopes into the identified term `(h/2)(φ(nh) − φ(h))`. -/
theorem phi_riemann_sum_bracket {h : ℝ} (hh : 0 < h) {n : ℕ} (hn : 1 ≤ n)
    (hnπ : (n : ℝ) * h < π) :
    h * (∑ i ∈ Finset.Ico 1 n, phiDeriv (((i : ℝ) + 1) * h))
        ≤ phi ((n : ℝ) * h) - phi h
      ∧ phi ((n : ℝ) * h) - phi h
        ≤ h * (∑ i ∈ Finset.Ico 1 n, phiDeriv ((i : ℝ) * h)) := by
  have hcell : ∀ i ∈ Finset.Ico 1 n,
      h * phiDeriv (((i : ℝ) + 1) * h)
          ≤ phi (((i : ℝ) + 1) * h) - phi ((i : ℝ) * h)
        ∧ phi (((i : ℝ) + 1) * h) - phi ((i : ℝ) * h)
          ≤ h * phiDeriv ((i : ℝ) * h) := by
    intro i hi
    obtain ⟨hi1, hi2⟩ := Finset.mem_Ico.mp hi
    have hipos : (0 : ℝ) < (i : ℝ) * h := by
      have : (1 : ℝ) ≤ (i : ℝ) := by exact_mod_cast hi1
      nlinarith
    have hup : (i : ℝ) * h + h < π := by
      have hin : ((i : ℝ) + 1) ≤ (n : ℝ) := by exact_mod_cast hi2
      nlinarith
    have heq : (i : ℝ) * h + h = ((i : ℝ) + 1) * h := by ring
    have hres := phi_sub_cell_bracket (a := (i : ℝ) * h) hh hipos hup
    rw [heq] at hres
    exact hres
  have htel : (∑ i ∈ Finset.Ico 1 n,
      (phi (((i : ℝ) + 1) * h) - phi ((i : ℝ) * h)))
        = phi ((n : ℝ) * h) - phi h := by
    have hg := sum_Ico_one_telescope (fun k : ℕ => phi ((k : ℝ) * h)) hn
    push_cast at hg
    simpa using hg
  constructor
  · rw [← htel, Finset.mul_sum]
    exact Finset.sum_le_sum fun i hi => (hcell i hi).1
  · rw [← htel, Finset.mul_sum]
    exact Finset.sum_le_sum fun i hi => (hcell i hi).2
end QOU.Knot.FigureEightVolume
