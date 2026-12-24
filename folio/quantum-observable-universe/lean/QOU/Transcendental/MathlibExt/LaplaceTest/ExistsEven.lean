import QOU.Transcendental.MathlibExt.LaplaceTest.IntegrableMulExp
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-!
# An even transform that is positive on the real axis

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 exists_even
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex ComplexConjugate

/-- An even, nonnegative test function gives a transform with equal positive values at `±a`. -/
theorem exists_even : ∃ F : ℂ → ℂ, IsLaplace F ∧ ∀ a : ℝ, F (-a : ℂ) = F a ∧
    ∃ A : ℝ, 0 < A ∧ F a = A := by
  let f : ContDiffBump (0 : ℝ) := ⟨1, 2, one_pos, one_lt_two⟩
  refine ⟨fun z => ∫ u : ℝ, ((f u : ℝ) : ℂ) * cexp (z * u), ⟨fun u => ((f u : ℝ) : ℂ),
    ofRealCLM.contDiff.comp f.contDiff, ?_, fun _ => rfl⟩, fun a => ⟨?_, ?_⟩⟩
  · exact f.hasCompactSupport.comp_left (g := ((↑) : ℝ → ℂ)) (by simp)
  · beta_reduce
    rw [← integral_neg_eq_self]
    refine integral_congr_ae (Eventually.of_forall fun u => ?_)
    simp only [f.neg]
    push_cast; ring_nf
  · refine ⟨∫ u : ℝ, f u * Real.exp (a * u), ?_, ?_⟩
    · have hc : Continuous fun u : ℝ => f u * Real.exp (a * u) := f.continuous.mul (by fun_prop)
      refine hc.integral_pos_of_hasCompactSupport_nonneg_nonzero f.hasCompactSupport.mul_right
        (fun u => mul_nonneg f.nonneg (Real.exp_pos _).le) (x := 0) ?_
      simp [f.one_of_mem_closedBall (Metric.mem_closedBall_self f.rIn_pos.le)]
    · beta_reduce
      refine Eq.trans ?_ (integral_ofReal (𝕜 := ℂ))
      exact integral_congr_ae (Eventually.of_forall fun u => by simp)

end LaplaceTest
