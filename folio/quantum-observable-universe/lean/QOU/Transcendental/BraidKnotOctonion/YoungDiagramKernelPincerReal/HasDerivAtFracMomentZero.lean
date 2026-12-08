import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.FracMomentZero

/-!
# `YoungDiagramKernelPincerReal`, step 31 of 33: `hasDerivAt_fracMoment_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 hasDerivAt_fracMoment_zero
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- **`M′(0) = Σ ln(v)·ν_v`** — the fractional-moment family's derivative at the boundary is
exactly the [A2] log moment (term-by-term `exp` differentiation). -/
theorem hasDerivAt_fracMoment_zero (k : ℕ) :
    HasDerivAt (fracMoment k)
      (∑ v ∈ Finset.range (2 * k + 1), Real.log v * nuV k v) 0 := by
  have h : ∀ v ∈ Finset.range (2 * k + 1),
      HasDerivAt (fun α : ℝ => Real.exp (α * Real.log v) * nuV k v)
        (Real.log v * nuV k v) 0 := by
    intro v _
    have h1 : HasDerivAt (fun α : ℝ => α * Real.log v) (Real.log v) 0 := by
      simpa using (hasDerivAt_id (0 : ℝ)).mul_const (Real.log v)
    have h2 := (h1.exp).mul_const (nuV k v)
    convert h2 using 1
    simp [Real.exp_zero]
  have h2 := HasDerivAt.sum h
  have hfun : (∑ i ∈ Finset.range (2 * k + 1), fun α : ℝ =>
      Real.exp (α * Real.log i) * nuV k i) = fracMoment k := by
    funext α
    rw [Finset.sum_apply]
    rfl
  rwa [hfun] at h2

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
