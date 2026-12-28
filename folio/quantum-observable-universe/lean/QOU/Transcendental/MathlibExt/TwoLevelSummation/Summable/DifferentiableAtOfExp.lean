import QOU.Transcendental.MathlibExt.TwoLevelSummation.Summable.ThetaKernelKernelNorm

/-!
# The square of the `q`-Euler series is summable at two levels: `differentiableAt_of_exp`

A step of `Summable`.

Archimedean step: T2 differentiableAt_of_exp
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory LaplaceKernel
open MathlibExt.QBorel (theta)
open QOU.Core.QPochhammerThetaTerm (tri)

theorem differentiableAt_of_exp {F f : ℂ → ℂ} (h : ∀ w, F (Complex.exp w) = f w) {w : ℂ}
    (hf : DifferentiableAt ℂ f w) : DifferentiableAt ℂ F (Complex.exp w) := by
  have h0 := Complex.exp_ne_zero w
  have h1 : DifferentiableAt ℂ (fun z => w + Complex.log (z / Complex.exp w)) (Complex.exp w) := by
    refine (DifferentiableAt.clog (by fun_prop) ?_).const_add w
    rw [div_self h0]; exact Complex.one_mem_slitPlane
  have h2 : (fun z => w + Complex.log (z / Complex.exp w)) (Complex.exp w) = w := by
    simp only [div_self h0, Complex.log_one, add_zero]
  have hf' : DifferentiableAt ℂ f ((fun z => w + Complex.log (z / Complex.exp w))
      (Complex.exp w)) :=
    Eq.subst (motive := fun v => DifferentiableAt ℂ f v) h2.symm hf
  have h3 := DifferentiableAt.comp (g := f) (f := fun z => w + Complex.log (z / Complex.exp w))
      (Complex.exp w) hf' h1
  refine h3.congr_of_eventuallyEq ?_
  filter_upwards [isOpen_ne.mem_nhds h0] with z hz
  rw [Function.comp, ← h, Complex.exp_add, Complex.exp_log (div_ne_zero hz h0),
      mul_div_cancel₀ _ h0]

end MathlibExt.TwoLevel
