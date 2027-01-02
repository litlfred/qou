/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.MeasureTheory.Integral.IntegrableOn

/-!
# The derivative of an integral over a compact set

Archimedean step: T3 `hasDerivAt_setIntegral`
-/

set_option autoImplicit false

open MeasureTheory Set Metric

namespace MathlibExt.ChernSimonsForm

/-- The derivative of the integral of a `C¹` function over a compact set is the integral of the
derivative. -/
theorem hasDerivAt_setIntegral {X E : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [MeasurableSpace X] [BorelSpace X] [SecondCountableTopology X] [NormedAddCommGroup E]
    [NormedSpace ℝ E] {μ : Measure X} [IsFiniteMeasureOnCompacts μ]
    {K : Set X} (hK : IsCompact K) {g : ℝ × X → E} (hg : ContDiff ℝ 1 g) (t : ℝ) :
    HasDerivAt (fun s => ∫ x in K, g (s, x) ∂μ) (∫ x in K, fderiv ℝ g (t, x) (1, 0) ∂μ) t := by
  have hc : Continuous fun p : ℝ × X => fderiv ℝ g p (1, 0) :=
    (hg.continuous_fderiv one_ne_zero).clm_apply continuous_const
  obtain ⟨C, hC⟩ := ((isCompact_closedBall t 1).prod hK).exists_bound_of_continuousOn
      hc.continuousOn
  have hs : ∀ s : ℝ, Continuous fun x : X => (s, x) := fun s =>
      continuous_const.prodMk continuous_id
  have hd : ∀ (x : X) (s : ℝ), HasDerivAt (fun r => g (r, x)) (fderiv ℝ g (s, x) (1, 0)) s :=
    fun x s => by
      have h1 := (hg.differentiable one_ne_zero (s, x)).hasFDerivAt
      have h2 : HasDerivAt (fun r : ℝ => (r, x)) ((1 : ℝ), (0 : X)) s :=
        (hasDerivAt_id s).prodMk (hasDerivAt_const s x)
      exact h1.comp_hasDerivAt s h2
  have m0 : ∀ s : ℝ, IntegrableOn (fun x => g (s, x)) K μ := fun s =>
    (hg.continuous.comp (hs s)).continuousOn.integrableOn_compact hK
  have m1 : IntegrableOn (fun x => fderiv ℝ g (t, x) (1, 0)) K μ :=
    (hc.comp (hs t)).continuousOn.integrableOn_compact hK
  have hb : ∀ᵐ x ∂μ.restrict K, ∀ s ∈ ball t 1, ‖fderiv ℝ g (s, x) (1, 0)‖ ≤ C := by
    filter_upwards [ae_restrict_mem hK.measurableSet] with x hx s hs'
    exact hC (s, x) ⟨ball_subset_closedBall hs', hx⟩
  have hi : IntegrableOn (fun _ : X => C) K μ :=
    continuous_const.continuousOn.integrableOn_compact hK
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (F := fun s x => g (s, x))
    (F' := fun s x => fderiv ℝ g (s, x) (1, 0)) (μ := μ.restrict K) (ball_mem_nhds t one_pos)
    (Filter.Eventually.of_forall fun s => (m0 s).aestronglyMeasurable) (m0 t)
    m1.aestronglyMeasurable hb hi (Filter.Eventually.of_forall fun x s _ => hd x s)).2

end MathlibExt.ChernSimonsForm
