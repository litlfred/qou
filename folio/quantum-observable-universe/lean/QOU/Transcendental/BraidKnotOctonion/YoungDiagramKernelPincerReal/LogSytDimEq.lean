import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.DerivTiltedMeanZero
import MathlibExt.ListSorted

/-!
# `YoungDiagramKernelPincerReal`, step 22 of 33: `log_sytDim_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 log_sytDim_eq
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-! ## The hook form of leg [A2]

The FRT quotient turns the log-dimension into log-factorial-minus-log-hooks,
`ln f = ln k! − ln ∏h`, and covariance kills the constant, so

    `covLnF k = − Cov₂(ln ∏h, ω₃)`.

Hence **[A2] ⇔ the hook–spread positive correlation** `Cov₂(ln ∏h, ω₃) ≥ 0` — two "spread"
functionals of the diagram positively correlated under the Plancherel-squared weight. This is the
first *exact* step of the A2 hook/Frullani reduction
(`wlambda-covariance-epic-A2-hook-reduction.witness.json`). **Status of the further Frullani
step (corrected 2026-07-25):** the integral representation
`Cov₂(ln f, ω₃) = ∫₀^∞ (1/s)·Cov₂(Σ_□ e^{−s·h}, ω₃) ds` itself survives, but the once-conjectured
*pointwise* sign of its integrand is **FALSE for `n ≥ 29`** (first failure `max_s ≈ +0.056` at
`s ≈ 0.52`, growing with `n`) — A2 holds by cancellation in `s`, not pointwise; see
`docs/audits/2026-07-25-covariance-kernel-A2-pointwise-reduction-falsified.md`. The live lead is
the moment-skeleton / even-hook-power route (`a168710a0d`: even hook-power moment positivity
PROVED). -/

/-- **The FRT log identity** on enumerated partitions: `ln f = ln k! − ln ∏h` — the real form of
`numSYTenum · prodHooks = n!` through the (proved) hook-product bridge and dimension
positivity. -/
theorem log_sytDim_eq (l : List ℕ) (hs : l.Sorted (· ≥ ·)) (hpos : ∀ x ∈ l, 0 < x) :
    Real.log (sytDim l) = Real.log (l.sum).factorial - Real.log (hookProd l) := by
  have hph : 0 < hookProd l := by
    rw [YoungDiagramKernelDimPos.hookProd_eq_prodHooks l hs]
    exact QOU.Mathlib.SYTEnum.prodHooks_pos l hs hpos
  have hmul : sytDim l * hookProd l = (l.sum).factorial := by
    rw [YoungDiagramKernelDimPos.sytDim_eq_numSYTenum l hs hpos,
      YoungDiagramKernelDimPos.hookProd_eq_prodHooks l hs]
    exact QOU.Mathlib.SYTEnum.numSYTenum_mul_prodHooks l hs hpos
  have hcast : (sytDim l : ℝ) = ((l.sum).factorial : ℝ) / (hookProd l : ℝ) := by
    have hphR : (hookProd l : ℝ) ≠ 0 := by exact_mod_cast hph.ne'
    field_simp
    exact_mod_cast hmul
  rw [hcast, Real.log_div (by
      exact_mod_cast (Nat.factorial_pos (l.sum)).ne') (by exact_mod_cast hph.ne')]

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
