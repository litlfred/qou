import QOU.Transcendental.MathlibExt.ParallelogramContour.SegmentMemBall
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `ParallelogramContour`, step 2 of 5: `edge_integral_eq_sub`

Split from `QOU.Transcendental.MathlibExt.ParallelogramContour` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 edge_integral_eq_sub
-/

open Complex
open MeasureTheory
noncomputable section

/-- **One edge integrates to a difference of primitive values.**

`∫₀¹ ω · f(a + tω) dt = F(a + ω) − F(a)` whenever `F` is a primitive of `f` on a ball containing
the segment.  The chain rule supplies `HasDerivAt (fun s : ℝ => F (a + s·ω)) (ω · f (a + tω)) t`;
the fundamental theorem of calculus does the rest. -/
theorem edge_integral_eq_sub {f F : ℂ → ℂ} {a ω : ℂ} {R : ℝ}
    (hF : ∀ z ∈ Metric.ball (0 : ℂ) R, HasDerivAt F (f z) z)
    (hf : Continuous f) (hR : ‖a‖ + ‖ω‖ < R) :
    (∫ t in (0:ℝ)..1, ω * f (a + (t : ℂ) * ω)) = F (a + ω) - F a := by
  have hderiv : ∀ t ∈ Set.uIcc (0:ℝ) 1,
      HasDerivAt (fun s : ℝ => F (a + (s : ℂ) * ω)) (ω * f (a + (t : ℂ) * ω)) t := by
    intro t ht
    have hu : HasDerivAt (fun s : ℝ => a + (s : ℂ) * ω) ω t := by
      simpa using ((Complex.ofRealCLM.hasDerivAt (x := t)).mul_const ω).const_add a
    have := (hF _ (segment_mem_ball hR ht)).scomp t hu
    simpa [mul_comm, Function.comp_def] using this
  have hint : IntervalIntegrable (fun t : ℝ => ω * f (a + (t : ℂ) * ω)) volume 0 1 :=
    (Continuous.intervalIntegrable (by fun_prop) 0 1)
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint
  simpa using this
end
