import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.HasDerivAtPhiPrime
import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.PhiDerivAntitoneOn
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectSubMidpointLe
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.SmoothDefectSqueeze
import QOU.Core.KashaevLevelProduct

/-!
# `LogSineSharpConstant`, step 5 of 10: `phi_interior_bracket`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 phi_interior_bracket
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Step 3 — the Euler–Maclaurin bracket for `φ` on the interior cells.**
    On the grid `x_i = i·h` with `nh < π`, the interior-cell defect sum
    (`i = 1 … n−1`, i.e. the cells covering `[h, nh]`) is bracketed by `h²/2`
    times the two endpoint Riemann sums of `φ′`:

        (h²/2)·Σ φ′(x_{i+1})  ≤  Σ ∫_{cell_i} (φ(x_{i+1}) − φ(u)) du
                              ≤  (h²/2)·Σ φ′(x_i).

    Both envelopes are `(h/2)` times a Riemann sum of `φ′` over `[h, nh]`, so
    both carry the first Euler–Maclaurin term `(h/2)(φ(nh) − φ(h))` — the `½`
    the antitone squeeze could not pin.  The excluded `i = 0` cell needs no
    derivative: `smooth_defect_squeeze` already brackets it between
    `h·(φ(h) − log 2)` and `0`. -/
theorem phi_interior_bracket {h : ℝ} (hh : 0 < h) {n : ℕ}
    (hnπ : (n : ℝ) * h < π) :
    h ^ 2 / 2 * (∑ i ∈ Finset.Ico 1 n, phiDeriv (((i : ℝ) + 1) * h))
        ≤ ∑ i ∈ Finset.Ico 1 n,
            ∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
              (phi (((i : ℝ) + 1) * h) - phi u)
      ∧ (∑ i ∈ Finset.Ico 1 n,
            ∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
              (phi (((i : ℝ) + 1) * h) - phi u))
        ≤ h ^ 2 / 2 * (∑ i ∈ Finset.Ico 1 n, phiDeriv ((i : ℝ) * h)) := by
  have hcell : ∀ i ∈ Finset.Ico 1 n,
      h ^ 2 / 2 * phiDeriv (((i : ℝ) + 1) * h)
          ≤ (∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
              (phi (((i : ℝ) + 1) * h) - phi u))
        ∧ (∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
              (phi (((i : ℝ) + 1) * h) - phi u))
          ≤ h ^ 2 / 2 * phiDeriv ((i : ℝ) * h) := by
    intro i hi
    obtain ⟨hi1, hi2⟩ := Finset.mem_Ico.mp hi
    have hipos : (0 : ℝ) < (i : ℝ) * h := by
      have : (1 : ℝ) ≤ (i : ℝ) := by exact_mod_cast hi1
      nlinarith
    have hup : (i : ℝ) * h + h < π := by
      have hin : ((i : ℝ) + 1) ≤ (n : ℝ) := by exact_mod_cast hi2
      nlinarith
    have heq : (i : ℝ) * h + h = ((i : ℝ) + 1) * h := by ring
    have hres := cell_defect_bracket (f := phi) (f' := phiDeriv)
      (a := (i : ℝ) * h) hh
      (fun x hx => hasDerivAt_phi' (lt_of_lt_of_le hipos hx.1)
        (lt_of_le_of_lt hx.2 hup))
      (phiDeriv_antitoneOn hipos hup)
    rw [heq] at hres
    exact hres
  constructor
  · rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun i hi => (hcell i hi).1
  · rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun i hi => (hcell i hi).2
end QOU.Knot.FigureEightVolume
