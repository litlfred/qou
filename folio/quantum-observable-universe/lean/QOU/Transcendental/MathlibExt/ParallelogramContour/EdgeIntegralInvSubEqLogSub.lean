import QOU.Transcendental.MathlibExt.ParallelogramContour.EdgeIntegralEqSub
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `ParallelogramContour`, step 3 of 5: `edge_integral_inv_sub_eq_log_sub`

Split from `QOU.Transcendental.MathlibExt.ParallelogramContour` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 edge_integral_inv_sub_eq_log_sub
-/

open Complex
open MeasureTheory
noncomputable section

/-! ## The bare pole integral — proved by edge-wise logarithms

No residue theorem or winding number is needed (Mathlib v4.24.0 has neither). Each edge of the
parallelogram, rescaled by its own direction, is a horizontal segment `t ↦ u + t`, `t ∈ [0,1]`, off
the real axis, so the principal logarithm is a primitive of `(z - w)⁻¹` along it. -/

/-- **One edge of the pole integral.** If `u = (s - w)/ω` is off the real axis, the segment
`t ↦ u + t` stays in `slitPlane`, and `∫₀¹ ω (s + tω − w)⁻¹ dt = log (u + 1) − log u` by the
fundamental theorem of calculus. -/
theorem edge_integral_inv_sub_eq_log_sub {s ω w : ℂ} (hω : ω ≠ 0)
    (him : ((s - w) / ω).im ≠ 0) :
    (∫ t in (0:ℝ)..1, ω * (s + (t : ℂ) * ω - w)⁻¹) =
      log ((s - w) / ω + 1) - log ((s - w) / ω) := by
  set u := (s - w) / ω with hu
  have hne : ∀ t : ℝ, u + (t : ℂ) ≠ 0 := by
    intro t h
    have := congrArg Complex.im h
    simp at this
    exact him this
  have hcongr : ∀ t : ℝ, ω * (s + (t : ℂ) * ω - w)⁻¹ = (u + (t : ℂ))⁻¹ := by
    intro t
    have : s + (t : ℂ) * ω - w = (u + t) * ω := by
      rw [hu]; field_simp; ring
    rw [this, mul_inv, ← mul_assoc, mul_comm ω, mul_assoc, mul_inv_cancel₀ hω, mul_one]
  simp_rw [hcongr]
  have hderiv : ∀ t ∈ Set.uIcc (0:ℝ) 1,
      HasDerivAt (fun x : ℝ => log (u + (x : ℂ))) (u + (t : ℂ))⁻¹ t := by
    intro t _
    have h1 : HasDerivAt (fun x : ℝ => u + (x : ℂ)) 1 t := by
      simpa using (Complex.ofRealCLM.hasDerivAt (x := t)).const_add u
    have h2 : u + (t : ℂ) ∈ slitPlane := by
      rw [mem_slitPlane_iff]; right; simpa using him
    simpa [one_div] using HasDerivAt.clog_real h1 h2
  have hcont : Continuous (fun t : ℝ => (u + (t : ℂ))⁻¹) :=
    Continuous.inv₀ (by fun_prop) hne
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv (hcont.intervalIntegrable 0 1)
  simpa using this
end
