import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.HasDerivAtTiltOmegaZero
import Mathlib.Analysis.Calculus.Deriv.Inv

/-!
# `YoungDiagramKernelPincerReal`, step 20 of 33: `hasDerivAt_tiltedMean_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 hasDerivAt_tiltedMean_zero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- **The derivative identification (the analytic leg of the scaffold, now closed)**:
`g′(0) = covLnF k` — the tilted mean has derivative exactly the finite-sum covariance
`Cov₂(ln f, ω₃)` at `θ = 0`. Quotient rule on the term-by-term derivatives, with the tilted
partition function nonvanishing by the (proved) dimension positivity. Hence `leg_A2` is
literally the sign of `g′(0)`, and `leg_A3` is literally the first-order Taylor-remainder
bound: the class fields are the pincer's genuine analytic legs. -/
theorem hasDerivAt_tiltedMean_zero (k : ℕ) (hk : 1 ≤ k) :
    HasDerivAt (tiltedMean k) (covLnF k) 0 := by
  have hf := YoungDiagramKernelDimPos.sytDim_pos_of_mem_partsOf k
  have hZ0 : tiltNorm k 0 ≠ 0 := (tiltNorm_pos k 0 hk hf).ne'
  have hquot := (hasDerivAt_tiltOmega_zero k).div (hasDerivAt_tiltNorm_zero k) hZ0
  have hEq : covLnF k
      = ((((partsOf k).map (fun l =>
            tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum) * tiltNorm k 0
          - tiltOmega k 0 *
            (((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (sytDim l))).sum))
        / tiltNorm k 0 ^ 2 := by
    unfold covLnF lnDimOmegaMoment lnDimMoment tiltedMean
    field_simp
  rw [show tiltedMean k = fun θ => tiltOmega k θ / tiltNorm k θ from rfl, hEq]
  exact hquot

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
