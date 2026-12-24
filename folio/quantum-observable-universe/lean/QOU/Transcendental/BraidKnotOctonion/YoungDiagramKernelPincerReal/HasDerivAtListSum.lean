import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal.TiltNormThetaZeroEqFactorial

/-!
# `YoungDiagramKernelPincerReal`, step 16 of 33: `hasDerivAt_list_sum`

Split from `QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `YoungDiagramKernelPincerReal.lean`.

Archimedean step: T3 hasDerivAt_list_sum
-/

namespace QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-! ## The derivative identification: `g′(0) = covLnF`

The remaining analytic content of the scaffold: the [A2] quantity `covLnF` **is** the derivative
of the tilted mean at `θ = 0`, so `leg_A2`/`leg_A3` genuinely are the first-order coefficient and
Taylor remainder of the pincer interpolation — closing the gap flagged in this file's header
("the identification `g′(0) = covLnF k` … is the next analytic tranche"). -/

/-- Derivative of a finite list sum, term by term. -/
theorem hasDerivAt_list_sum {ι : Type*} (L : List ι) (F : ι → ℝ → ℝ) (F' : ι → ℝ) (x : ℝ)
    (h : ∀ i ∈ L, HasDerivAt (F i) (F' i) x) :
    HasDerivAt (fun θ => (L.map (fun i => F i θ)).sum) ((L.map F').sum) x := by
  induction L with
  | nil => simpa using hasDerivAt_const x (0 : ℝ)
  | cons a t ih =>
      simp only [List.map_cons, List.sum_cons]
      exact (h a List.mem_cons_self).add
        (ih fun i hi => h i (List.mem_cons_of_mem a hi))

end QOU.BraidsAndKnots.YoungDiagramKernelPincer
