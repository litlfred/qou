import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ExpTime
import QOU.Transcendental.MathlibExt.LatticeGreen.SymbolPos
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegrableGreen
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.ExpDecay

/-!
# `swap_time`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 swap_time
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Tonelli for `g(x) e^{-t s(x)}`, with `|g| ≤ 1` and `s⁻¹` integrable. -/
theorem swap_time {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X]
    [SecondCountableTopology X] {μ : Measure X} [SFinite μ] {g s : X → ℝ} (hg : Continuous g)
    (hg1 : ∀ x, |g x| ≤ 1) (hs : Continuous s) (hpos : ∀ᵐ x ∂μ, 0 < s x)
    (hinv : Integrable (fun x => (s x)⁻¹) μ) :
    IntegrableOn (fun t => ∫ x, g x * exp (-(t * s x)) ∂μ) (Ioi 0) ∧
      ∫ x, g x * (s x)⁻¹ ∂μ = ∫ t in Ioi (0 : ℝ), ∫ x, g x * exp (-(t * s x)) ∂μ := by
  have hf : Continuous (Function.uncurry fun (x : X) (t : ℝ) => g x * exp (-(t * s x))) := by
    simp only [Function.uncurry_def]; fun_prop
  have hprod : Integrable (Function.uncurry fun (x : X) (t : ℝ) => g x * exp (-(t * s x)))
      (μ.prod (volume.restrict (Ioi 0))) := by
    rw [integrable_prod_iff hf.aestronglyMeasurable]
    constructor
    · filter_upwards [hpos] with x hx
      exact (exp_time hx).1.const_mul (g x)
    · refine hinv.mono' (hf.norm.aestronglyMeasurable.integral_prod_right') ?_
      filter_upwards [hpos] with x hx
      have h2 : ∫ t in Ioi (0 : ℝ),
          ‖Function.uncurry (fun (x : X) (t : ℝ) => g x * exp (-(t * s x))) (x, t)‖
            = |g x| * (s x)⁻¹ := by
        rw [← (exp_time hx).2, ← integral_const_mul]
        refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
        simp only [Function.uncurry_def, norm_mul, Real.norm_eq_abs, abs_exp]
      rw [h2, Real.norm_of_nonneg (by positivity)]
      exact mul_le_of_le_one_left (by positivity) (hg1 x)
  refine ⟨hprod.integral_prod_right, ?_⟩
  rw [← integral_integral_swap hprod]
  refine integral_congr_ae ?_
  filter_upwards [hpos] with x hx
  rw [integral_const_mul, (exp_time hx).2]

end LatticeGreenDecay
