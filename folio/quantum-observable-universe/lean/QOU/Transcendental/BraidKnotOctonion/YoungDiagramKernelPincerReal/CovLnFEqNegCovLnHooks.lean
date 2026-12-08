import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.LogSytDimEq

/-!
# `YoungDiagramKernelPincerReal`, step 23 of 33: `covLnF_eq_neg_covLnHooks`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T1 covLnF_eq_neg_covLnHooks
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- First log-hook moment `E₂[ln ∏h]`. -/
noncomputable def lnHookMoment (k : ℕ) : ℝ :=
  ((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (hookProd l))).sum / tiltNorm k 0

/-- First mixed log-hook moment `E₂[ln ∏h · ω₃]`. -/
noncomputable def lnHookOmegaMoment (k : ℕ) : ℝ :=
  ((partsOf k).map (fun l =>
    tilt 0 (sytDim l) * Real.log (hookProd l) * (omega3 k l : ℝ))).sum / tiltNorm k 0

/-- **The hook–spread covariance** `Cov₂(ln ∏h, ω₃)` — the [A2] quantity in hook form. -/
noncomputable def covLnHooks (k : ℕ) : ℝ :=
  lnHookOmegaMoment k - lnHookMoment k * tiltedMean k 0

/-- **The exact hook reduction of leg [A2]**: `Cov₂(ln f, ω₃) = −Cov₂(ln ∏h, ω₃)`. The
log-factorial is constant on `partsOf k` (every enumerated partition sums to `k`), and covariance
kills constants. -/
theorem covLnF_eq_neg_covLnHooks (k : ℕ) : covLnF k = -covLnHooks k := by
  have hlog : ∀ l ∈ partsOf k,
      tilt 0 (sytDim l) * Real.log (sytDim l)
        = tilt 0 (sytDim l) * Real.log (k.factorial)
          - tilt 0 (sytDim l) * Real.log (hookProd l) := by
    intro l hl
    obtain ⟨hsum, hpos, hsort⟩ := partsOf_facts k l hl
    rw [log_sytDim_eq l hsort hpos, hsum]
    ring
  have hlogω : ∀ l ∈ partsOf k,
      tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ)
        = Real.log (k.factorial) * (tilt 0 (sytDim l) * (omega3 k l : ℝ))
          - tilt 0 (sytDim l) * Real.log (hookProd l) * (omega3 k l : ℝ) := by
    intro l hl
    obtain ⟨hsum, hpos, hsort⟩ := partsOf_facts k l hl
    rw [log_sytDim_eq l hsort hpos, hsum]
    ring
  have hnum1 : ((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (sytDim l))).sum
      = Real.log (k.factorial) * tiltNorm k 0
        - ((partsOf k).map (fun l => tilt 0 (sytDim l) * Real.log (hookProd l))).sum := by
    rw [List.map_congr_left hlog, list_sum_map_sub]
    congr 1
    unfold tiltNorm
    rw [show (fun l => tilt 0 (sytDim l) * Real.log (k.factorial))
          = (fun l => Real.log (k.factorial) * tilt 0 (sytDim l)) from
        funext fun l => mul_comm _ _, list_sum_map_mul_left]
  have hnum2 : ((partsOf k).map (fun l =>
        tilt 0 (sytDim l) * Real.log (sytDim l) * (omega3 k l : ℝ))).sum
      = Real.log (k.factorial) * tiltOmega k 0
        - ((partsOf k).map (fun l =>
            tilt 0 (sytDim l) * Real.log (hookProd l) * (omega3 k l : ℝ))).sum := by
    rw [List.map_congr_left hlogω, list_sum_map_sub]
    congr 1
    unfold tiltOmega
    rw [list_sum_map_mul_left]
  unfold covLnF lnDimOmegaMoment lnDimMoment covLnHooks lnHookOmegaMoment lnHookMoment
    tiltedMean
  rw [hnum1, hnum2]
  rcases eq_or_ne (tiltNorm k 0) 0 with hZ | hZ
  · simp [hZ]
  · field_simp
    ring

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
